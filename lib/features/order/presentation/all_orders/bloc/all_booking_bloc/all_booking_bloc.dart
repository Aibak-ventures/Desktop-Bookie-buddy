import 'dart:developer';

import 'package:bloc_concurrency/bloc_concurrency.dart';
import 'package:bookie_buddy_shared/core/core/common/models/pagination_model/pagination_model.dart';
import 'package:bookie_buddy_shared/core/core/constants/enums/payment_method_enums.dart';
import 'package:bookie_buddy_web/core/common/changes/list_changes_mixin.dart';
import 'package:bookie_buddy_web/core/common/changes/paging_position.dart';
import 'package:bookie_buddy_web/core/constants/enums/booking_list_filter_enum.dart';
import 'package:bookie_buddy_web/features/booking/domain/booking_changes.dart';
import 'package:bookie_buddy_web/features/booking/domain/entities/desktop_booking_item_entity/desktop_booking_item_entity.dart';
import 'package:bookie_buddy_web/features/booking/domain/entities/status_counts_entity/status_counts_entity.dart';
import 'package:bookie_buddy_web/features/booking/domain/usecases/load_desktop_bookings_pagination_usecase.dart';
import 'package:bookie_buddy_web/utils/bloc_transforms.dart';
import 'package:bookie_buddy_web/utils/extensions/list_extensions.dart';
import 'package:bookie_buddy_web/utils/extensions/string_extensions.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'all_booking_bloc.freezed.dart';
part 'all_booking_event.dart';
part 'all_booking_state.dart';

class AllBookingBloc extends Bloc<AllBookingEvent, AllBookingState>
    with ListChangesMixin<AllBookingState, BookingChange> {
  final LoadDesktopBookingsPaginationUseCase _loadDesktopBookings;

  AllBookingBloc({
    required LoadDesktopBookingsPaginationUseCase loadDesktopBookings,
    required BookingChanges bookingChanges,
  }) : _loadDesktopBookings = loadDesktopBookings,
       super(const AllBookingState.loading()) {
    on<_LoadBookings>(_onFetchBookings, transformer: restartable());
    on<_LoadNextPageBookings>(
      _onFetchNextPage,
      transformer: throttleDroppable(),
    );

    on<_BookingChanged>(_onBookingChanged);

    listenToChanges(
      bookingChanges,
      (change) => add(AllBookingEvent.bookingChanged(change)),
    );
  }

  /// The latest load asked for; `null` until the list is first opened.
  _LoadBookings? _lastLoad;

  /// Whether a booking changed since the latest load, so counts, order or
  /// rows may be outdated.
  bool _isOutdated = false;

  /// Reloads the list if a booking changed since it was loaded. Called when
  /// the user comes back to the order list.
  void reloadIfOutdated() {
    if (_isOutdated) reloadList();
  }

  void _onBookingChanged(_BookingChanged event, Emitter<AllBookingState> emit) {
    _isOutdated = true;
    applyChange(event.change, emit.call);
  }

  @override
  void reloadList() {
    final lastLoad = _lastLoad;
    if (lastLoad != null) add(lastLoad);
  }

  @override
  AllBookingState? stateAfter(BookingChange change) => state.mapOrNull(
    loaded: (s) => s.copyWith(
      bookings: s.bookings.afterChange(
        change,
        idOf: (row) => row.id,
        update: (row, details) => row.updatedFrom(details),
        showsEveryStatus: s.status == BookingListFilter.all,
      ),
    ),
  );

  Future<void> _onFetchBookings(
    _LoadBookings event,
    Emitter<AllBookingState> emit,
  ) async {
    _lastLoad = event;
    _isOutdated = false;
    havePagesShifted = false;

    // Only show loading if we don't have data for this status yet
    // This prevents the counts from showing zero during tab switches
    final currentState = state;
    final shouldShowLoading =
        currentState is! _Loaded || (currentState.status != event.status);

    if (shouldShowLoading) {
      emit(const _Loading());
    } else {
      // Drop the previous query's cursor so a scroll while this reload is in
      // flight can't request a page that doesn't exist for the new filters.
      emit(currentState.copyWith(nextPageUrl: null, isPaginating: false));
    }

    try {
      final result = await _loadDesktopBookings(
        status: event.status ?? BookingListFilter.pending,
        startDate: event.startDate,
        endDate: event.endDate,
        searchQuery: event.searchQuery.isNotNullOrEmpty
            ? event.searchQuery
            : null,
        purchaseMode: event.purchaseMode,
      );

      emit(
        _Loaded(
          bookings: result.pagination.data,
          nextPageUrl: result.pagination.nextPageUrl,
          endDate: event.endDate,
          startDate: event.startDate,
          searchQuery: event.searchQuery,
          status: event.status ?? BookingListFilter.pending,
          purchaseMode: event.purchaseMode,
          statusCounts: result.statusCounts,
        ),
      );
    } catch (e, stack) {
      log(e.toString(), stackTrace: stack);
      _isOutdated = true;
      havePagesShifted = true;
      // The rows on screen still match the filters: keep them.
      final latest = state;
      if (latest is _Loaded && _isSameQuery(latest, event)) {
        emit(
          latest.copyWith(
            nextPageUrl: currentState is _Loaded
                ? currentState.nextPageUrl
                : null,
          ),
        );
      } else {
        emit(_Error(e.toString()));
      }
    }
  }

  bool _isSameQuery(_Loaded loaded, _LoadBookings event) =>
      loaded.status == (event.status ?? BookingListFilter.pending) &&
      loaded.startDate == event.startDate &&
      loaded.endDate == event.endDate &&
      loaded.searchQuery == event.searchQuery &&
      loaded.purchaseMode == event.purchaseMode;

  Future<void> _onFetchNextPage(
    _LoadNextPageBookings event,
    Emitter<AllBookingState> emit,
  ) async {
    if (state is! _Loaded) return;
    final s = state as _Loaded;
    if (s.isPaginating || s.nextPageUrl == null) return;

    emit(s.copyWith(isPaginating: true));

    try {
      final nextPage = PaginationModel.getPageFromUrl(s.nextPageUrl);
      final pages = await loadNextPage(
        (pagesBack) => _loadDesktopBookings(
          status: s.status ?? BookingListFilter.pending,
          startDate: s.startDate,
          endDate: s.endDate,
          page: nextPage - pagesBack,
          searchQuery: s.searchQuery,
          purchaseMode: s.purchaseMode,
        ),
      );

      // No longer paginating: the list was reloaded meanwhile, so these rows
      // are outdated.
      final latest = state;
      if (latest is! _Loaded || !latest.isPaginating) return;
      emit(
        latest.copyWith(
          bookings: [
            ...latest.bookings,
            for (final page in pages) ...page.pagination.data,
          ].uniqueBy((row) => row.id),
          nextPageUrl: pages.last.pagination.nextPageUrl,
          isPaginating: false,
          statusCounts: pages.last.statusCounts ?? latest.statusCounts,
        ),
      );
    } catch (e, stack) {
      log(e.toString(), stackTrace: stack);
      // Keep the rows; scrolling on tries again.
      final latest = state;
      if (latest is _Loaded) emit(latest.copyWith(isPaginating: false));
    }
  }
}
