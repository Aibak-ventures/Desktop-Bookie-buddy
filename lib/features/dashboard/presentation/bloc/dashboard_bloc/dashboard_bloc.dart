import 'dart:developer';
import 'dart:math' show max;

import 'package:bloc_concurrency/bloc_concurrency.dart';
import 'package:bookie_buddy_web/features/booking/domain/booking_changes.dart';
import 'package:bookie_buddy_web/features/booking/domain/entities/booking_entity/booking_entity.dart';
import 'package:bookie_buddy_web/features/booking/presentation/common/bloc/booking_list_mixin.dart';
import 'package:bookie_buddy_web/features/dashboard/domain/entities/desktop_dashboard_carousel_entity/desktop_dashboard_carousel_entity.dart';
import 'package:bookie_buddy_web/features/dashboard/domain/entities/desktop_dashboard_entity/desktop_dashboard_entity.dart';
import 'package:bookie_buddy_web/features/dashboard/domain/usecases/get_dashboard_desktop_data_usecase.dart';
import 'package:bookie_buddy_web/utils/bloc_transforms.dart';
import 'package:bookie_buddy_web/utils/extensions/list_extensions.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'dashboard_bloc.freezed.dart';
part 'dashboard_event.dart';
part 'dashboard_state.dart';

class DashboardBloc extends Bloc<DashboardEvent, DashboardState>
    with BookingListMixin<DashboardState> {
  final GetDashboardDesktopDataUseCase _getDashboardDesktopDataUseCase;

  DashboardBloc({
    required GetDashboardDesktopDataUseCase getDashboardDesktopDataUseCase,
    required BookingChanges bookingChanges,
  }) : _getDashboardDesktopDataUseCase = getDashboardDesktopDataUseCase,
       super(const _Loading()) {
    on<_LoadDashboardData>(_onLoadDashboardData, transformer: restartable());
    on<_LoadDashboardNextPageData>(
      _onLoadDashboardNextPageData,
      transformer: throttleDroppable(),
    );
    on<_LoadIfNot>(_loadIfNot);
    on<_BookingChanged>(
      (event, emit) => applyBookingChange(event.change, emit.call),
    );

    listenToBookingChanges(
      bookingChanges,
      (change) => add(DashboardEvent.bookingChanged(change)),
    );
  }

  @override
  void reloadBookings() =>
      add(const DashboardEvent.loadDashboardData(useOldState: true));

  @override
  DashboardState? stateAfter(BookingChange change) => state.mapOrNull(
    loaded: (s) => s.copyWith(
      upcomingGrouped: s.upcomingGrouped.map(
        (day, rows) => MapEntry(day, rows.afterBookingChange(change)),
      ),
      returnsGrouped: s.returnsGrouped.map(
        (day, rows) => MapEntry(day, rows.afterBookingChange(change)),
      ),
    ),
  );

  /// [loaded] with the [added] rows; a row in both takes its added version.
  Map<String, List<BookingEntity>> _mergeGroups(
    Map<String, List<BookingEntity>> loaded,
    Map<String, List<BookingEntity>> added,
  ) {
    final addedIds = {
      for (final rows in added.values)
        for (final row in rows) row.id,
    };
    return loaded.map(
      (day, rows) => MapEntry(day, [
        ...rows.withoutWhere((row) => addedIds.contains(row.id)),
        ...?added[day],
      ]),
    );
  }

  DesktopDashboardCarouselEntity? previousCarousel;
  DesktopDashboardCarouselEntity carouselResponse =
      DesktopDashboardCarouselEntity.empty();

  // Groups bookings into 'today', 'tomorrow', and 'upcoming' based on their pickup or return dates.
  Map<String, List<BookingEntity>> _groupData(
    List<BookingEntity> bookings, {
    required bool useReturnDate,
  }) {
    final todayList = <BookingEntity>[];
    final tomorrowList = <BookingEntity>[];
    final upcomingList = <BookingEntity>[];

    final today = DateTime.now();
    final tomorrow = today.add(const Duration(days: 1));

    for (final booking in bookings) {
      final dateString = useReturnDate
          ? booking.returnDate
          : booking.pickupDate;

      if (dateString == null || dateString.isEmpty) {
        upcomingList.add(booking);
        continue;
      }

      try {
        DateTime date;

        if (dateString.contains('-') && dateString.split('-').length == 3) {
          final parts = dateString.split(' ');
          final datePart = parts[0];
          final dateComponents = datePart.split('-');

          if (dateComponents.length == 3) {
            final day = int.parse(dateComponents[0]);
            final month = int.parse(dateComponents[1]);
            final year = int.parse(dateComponents[2]);
            date = DateTime(year, month, day);
          } else {
            continue;
          }
        } else {
          date = DateTime.parse(dateString);
        }

        final bookingDate = DateTime(date.year, date.month, date.day);
        final todayDate = DateTime(today.year, today.month, today.day);
        final tomorrowDate = DateTime(
          tomorrow.year,
          tomorrow.month,
          tomorrow.day,
        );

        if (bookingDate == todayDate) {
          todayList.add(booking);
        } else if (bookingDate == tomorrowDate) {
          tomorrowList.add(booking);
        } else {
          upcomingList.add(booking);
        }
      } catch (e) {
        log('Error parsing date: $dateString - $e');
        continue;
      }
    }

    return {
      'today': todayList,
      'tomorrow': tomorrowList,
      'upcoming': upcomingList,
    };
  }

  Future<void> _onLoadDashboardData(
    _LoadDashboardData event,
    Emitter<DashboardState> emit,
  ) async {
    final isQuiet = event.useOldState && state is _Loaded;
    if (!isQuiet) emit(const _Loading());
    previousCarousel = carouselResponse;

    try {
      final entity = await _getDashboardDesktopDataUseCase();

      final upcomingGrouped = _groupData(entity.upcoming, useReturnDate: false);
      final returnsGrouped = _groupData(
        entity.ongoingBookings,
        useReturnDate: true,
      );

      carouselResponse = entity.carouselData;

      havePagesShifted = false;
      emit(
        _Loaded(
          upcomingGrouped: upcomingGrouped,
          returnsGrouped: returnsGrouped,
          nextPage: entity.nextPage,
          carouselData: carouselResponse,
          isPaginating: false,
        ),
      );
    } catch (e, stack) {
      log(e.toString(), stackTrace: stack);
      if (!isQuiet) emit(_Error(e.toString()));
    }
  }

  Future<void> _onLoadDashboardNextPageData(
    _LoadDashboardNextPageData event,
    Emitter<DashboardState> emit,
  ) async {
    if (state is! _Loaded) return;
    final s = state as _Loaded;

    if (s.nextPage == null || s.isPaginating) return;

    final nextPage = s.nextPage!;
    emit(s.copyWith(isPaginating: true));

    try {
      final pages = await loadNextPage(
        (pagesBack) => _getDashboardDesktopDataUseCase(
          nextPage: nextPage.copyWith(
            upcomingPage: max(1, nextPage.upcomingPage - pagesBack),
            ongoingPage: max(1, nextPage.ongoingPage - pagesBack),
          ),
        ),
      );

      // No longer paginating: the dashboard was reloaded meanwhile. Load the
      // new data's next page instead.
      final latest = state;
      if (latest is! _Loaded || !latest.isPaginating) {
        return await _onLoadDashboardNextPageData(event, emit);
      }

      final newUpcomingGrouped = _groupData(
        [for (final page in pages) ...page.upcoming].uniqueBy((row) => row.id),
        useReturnDate: false,
      );
      final newReturnsGrouped = _groupData(
        [for (final page in pages) ...page.ongoingBookings]
            .uniqueBy((row) => row.id),
        useReturnDate: true,
      );

      emit(
        latest.copyWith(
          upcomingGrouped: _mergeGroups(
            latest.upcomingGrouped,
            newUpcomingGrouped,
          ),
          returnsGrouped: _mergeGroups(
            latest.returnsGrouped,
            newReturnsGrouped,
          ),
          nextPage: pages.last.nextPage,
          carouselData: pages.last.carouselData,
          isPaginating: false,
        ),
      );
    } catch (e) {
      final latest = state;
      if (latest is! _Loaded || !latest.isPaginating) {
        return _onLoadDashboardNextPageData(event, emit);
      }
      emit(_Error(e.toString()));
    }
  }

  void _loadIfNot(_LoadIfNot event, Emitter<DashboardState> emit) {
    if (state is! _Loaded) {
      add(const DashboardEvent.loadDashboardData());
    }
  }

  void reset() {
    previousCarousel = null;
    carouselResponse = DesktopDashboardCarouselEntity.empty();
  }
}
