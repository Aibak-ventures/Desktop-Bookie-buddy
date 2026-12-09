import 'dart:developer';
import 'dart:math' show max;

import 'package:bloc_concurrency/bloc_concurrency.dart';
import 'package:bookie_buddy_web/core/common/changes/list_changes_mixin.dart';
import 'package:bookie_buddy_web/core/common/changes/paging_position.dart';
import 'package:bookie_buddy_web/features/booking/domain/booking_changes.dart';
import 'package:bookie_buddy_web/features/booking/domain/entities/booking_entity/booking_entity.dart';
import 'package:bookie_buddy_web/features/dashboard/domain/entities/desktop_dashboard_carousel_entity/desktop_dashboard_carousel_entity.dart';
import 'package:bookie_buddy_web/features/dashboard/domain/entities/desktop_dashboard_entity/desktop_dashboard_entity.dart';
import 'package:bookie_buddy_web/features/dashboard/domain/usecases/get_dashboard_desktop_data_usecase.dart';
import 'package:bookie_buddy_web/utils/bloc_transforms.dart';
import 'package:bookie_buddy_web/utils/extensions/list_extensions.dart';
import 'package:bookie_buddy_web/utils/extensions/string_extensions.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'dashboard_bloc.freezed.dart';
part 'dashboard_event.dart';
part 'dashboard_state.dart';

class DashboardBloc extends Bloc<DashboardEvent, DashboardState>
    with ListChangesMixin<DashboardState, BookingChange> {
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
    on<_BookingChanged>((event, emit) => applyChange(event.change, emit.call));

    listenToChanges(
      bookingChanges,
      (change) => add(DashboardEvent.bookingChanged(change)),
    );
  }

  @override
  void reloadList() =>
      add(const DashboardEvent.loadDashboardData(useOldState: true));

  @override
  DashboardState? stateAfter(BookingChange change) => state.mapOrNull(
    loaded: (s) => s.copyWith(
      upcomingGrouped: _groupData(
        _rowsOf(s.upcomingGrouped).afterBookingChange(change),
        useReturnDate: false,
      ),
      returnsGrouped: _groupData(
        _rowsOf(s.returnsGrouped).afterBookingChange(change),
        useReturnDate: true,
      ),
    ),
  );

  List<BookingEntity> _rowsOf(Map<String, List<BookingEntity>> groups) => [
    for (final rows in groups.values) ...rows,
  ];

  /// Groups bookings into 'today', 'tomorrow' and 'upcoming' by their pickup
  /// or return date.
  Map<String, List<BookingEntity>> _groupData(
    List<BookingEntity> bookings, {
    required bool useReturnDate,
  }) {
    final groups = <String, List<BookingEntity>>{
      'today': [],
      'tomorrow': [],
      'upcoming': [],
    };
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final tomorrow = DateTime(now.year, now.month, now.day + 1);

    for (final booking in bookings) {
      final text = useReturnDate ? booking.returnDate : booking.pickupDate;
      final date = text?.tryParseToDateTime();
      if (date == null && text.isNotNullOrEmpty) {
        log('Skipped booking ${booking.id}: unreadable date $text');
        continue;
      }
      final day = date == null
          ? null
          : DateTime(date.year, date.month, date.day);
      final group = day == today
          ? 'today'
          : day == tomorrow
          ? 'tomorrow'
          : 'upcoming';
      groups[group]!.add(booking);
    }
    return groups;
  }

  Future<void> _onLoadDashboardData(
    _LoadDashboardData event,
    Emitter<DashboardState> emit,
  ) async {
    final isQuiet = event.useOldState && state is _Loaded;
    if (!isQuiet) emit(const _Loading());

    try {
      final entity = await _getDashboardDesktopDataUseCase();

      final upcomingGrouped = _groupData(entity.upcoming, useReturnDate: false);
      final returnsGrouped = _groupData(
        entity.ongoingBookings,
        useReturnDate: true,
      );

      havePagesShifted = false;
      emit(
        _Loaded(
          upcomingGrouped: upcomingGrouped,
          returnsGrouped: returnsGrouped,
          nextPage: entity.nextPage,
          carouselData: entity.carouselData,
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

      emit(
        latest.copyWith(
          upcomingGrouped: _groupData(
            [
              ..._rowsOf(latest.upcomingGrouped),
              for (final page in pages) ...page.upcoming,
            ].uniqueBy((row) => row.id),
            useReturnDate: false,
          ),
          returnsGrouped: _groupData(
            [
              ..._rowsOf(latest.returnsGrouped),
              for (final page in pages) ...page.ongoingBookings,
            ].uniqueBy((row) => row.id),
            useReturnDate: true,
          ),
          nextPage: pages.last.nextPage,
          carouselData: pages.last.carouselData,
          isPaginating: false,
        ),
      );
    } catch (e, stack) {
      log(e.toString(), stackTrace: stack);
      final latest = state;
      if (latest is! _Loaded || !latest.isPaginating) {
        return _onLoadDashboardNextPageData(event, emit);
      }
      // Keep the rows; scrolling on tries again.
      emit(latest.copyWith(isPaginating: false));
    }
  }
}
