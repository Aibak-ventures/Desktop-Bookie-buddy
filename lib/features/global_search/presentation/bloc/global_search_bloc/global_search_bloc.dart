import 'dart:developer';

import 'package:bloc_concurrency/bloc_concurrency.dart';
import 'package:bookie_buddy_shared/core/core/common/models/pagination_model/pagination_model.dart';
import 'package:bookie_buddy_web/features/booking/domain/booking_changes.dart';
import 'package:bookie_buddy_web/features/booking/presentation/common/bloc/booking_list_mixin.dart';
import 'package:bookie_buddy_web/features/global_search/domain/entities/global_search_entity/global_search_entity.dart';
import 'package:bookie_buddy_web/features/global_search/domain/usecases/get_global_search_usecase.dart';
import 'package:bookie_buddy_web/utils/extensions/list_extensions.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'global_search_bloc.freezed.dart';
part 'global_search_event.dart';
part 'global_search_state.dart';

class GlobalSearchBloc extends Bloc<GlobalSearchEvent, GlobalSearchState>
    with BookingListMixin<GlobalSearchState> {
  final GetGlobalSearchUseCase _getGlobalSearchUseCase;
  GlobalSearchBloc({
    required GetGlobalSearchUseCase getGlobalSearchUseCase,
    required BookingChanges bookingChanges,
  }) : _getGlobalSearchUseCase = getGlobalSearchUseCase,
       super(const _Initial()) {
    on<_Search>(_onSearch, transformer: restartable());
    on<_LoadNextSearchResults>(
      _onLoadNextSearchResult,
      transformer: droppable(),
    );
    on<_Reset>(_onReset);

    on<_BookingChanged>(
      (event, emit) => applyBookingChange(event.change, emit.call),
    );

    listenToBookingChanges(
      bookingChanges,
      (change) => add(GlobalSearchEvent.bookingChanged(change)),
    );
  }

  /// The search on screen; `null` when there is none.
  _Search? _lastSearch;

  @override
  void reloadBookings() {
    final lastSearch = _lastSearch;
    if (lastSearch != null) add(lastSearch.copyWith(isRefresh: true));
  }

  @override
  GlobalSearchState? stateAfter(BookingChange change) => state.mapOrNull(
    loaded: (s) => s.copyWith(
      searchData: s.searchData.afterChange(
        change,
        idOf: (row) => row.booking?.id,
        update: (row, details) =>
            row.copyWith(booking: row.booking?.updatedFrom(details)),
        showsEveryStatus: true,
      ),
    ),
  );

  Future<void> _onSearch(_Search event, Emitter<GlobalSearchState> emit) async {
    _lastSearch = event;
    final isQuiet = event.isRefresh && state is _Loaded;
    if (!isQuiet) emit(const _Loading());
    try {
      final result = await _getGlobalSearchUseCase(
        searchQuery: event.query,
        startDate: event.startDate,
        endDate: event.endDate,
      );

      // Cleared while searching.
      if (_lastSearch == null) return;
      havePagesShifted = false;
      emit(_Loaded(searchData: result.data, nextPageUrl: result.nextPageUrl));
    } catch (e, stack) {
      log(e.toString(), stackTrace: stack);
      if (!isQuiet && _lastSearch != null) emit(_Error(e.toString()));
    }
  }

  Future<void> _onLoadNextSearchResult(
    _LoadNextSearchResults event,
    Emitter<GlobalSearchState> emit,
  ) async {
    if (state is! _Loaded) return;
    final s = state as _Loaded;
    if (s.isPaginating || s.nextPageUrl == null) return;

    emit(s.copyWith(isPaginating: true));
    try {
      final nextPage = PaginationModel.getPageFromUrl(s.nextPageUrl);
      final pages = await loadNextPage(
        (pagesBack) => _getGlobalSearchUseCase(
          page: nextPage - pagesBack,
          searchQuery: event.query,
          startDate: event.startDate,
          endDate: event.endDate,
        ),
      );

      // No longer paginating: searched again meanwhile, so these rows are
      // outdated.
      final latest = state;
      if (latest is! _Loaded || !latest.isPaginating) return;
      emit(
        latest.copyWith(
          searchData: [
            ...latest.searchData,
            for (final page in pages) ...page.data,
          ].uniqueBy((row) => row.booking?.id),
          nextPageUrl: pages.last.nextPageUrl,
          isPaginating: false,
        ),
      );
    } catch (e, stack) {
      log(e.toString(), stackTrace: stack);
      // Keep the rows; scrolling on tries again.
      final latest = state;
      if (latest is _Loaded) emit(latest.copyWith(isPaginating: false));
    }
  }

  _Loaded? get loadedState => state is _Loaded ? state as _Loaded : null;

  Future<void> _onReset(_Reset event, Emitter<GlobalSearchState> emit) async {
    _lastSearch = null;
    emit(const _Initial());
  }
}
