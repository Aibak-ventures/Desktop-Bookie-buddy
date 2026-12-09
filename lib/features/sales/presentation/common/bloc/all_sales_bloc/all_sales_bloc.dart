import 'dart:developer';

import 'package:bloc_concurrency/bloc_concurrency.dart';
import 'package:bookie_buddy_shared/core/core/common/models/pagination_model/pagination_model.dart';
import 'package:bookie_buddy_web/core/common/changes/list_changes_mixin.dart';
import 'package:bookie_buddy_web/core/common/changes/paging_position.dart';
import 'package:bookie_buddy_web/features/sales/domain/entities/sale_entity/sale_entity.dart';
import 'package:bookie_buddy_web/features/sales/domain/sale_changes.dart';
import 'package:bookie_buddy_web/features/sales/domain/usecases/get_sales_usecase.dart';
import 'package:bookie_buddy_web/utils/bloc_transforms.dart';
import 'package:bookie_buddy_web/utils/extensions/list_extensions.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'all_sales_bloc.freezed.dart';

@freezed
abstract class AllSalesEvent with _$AllSalesEvent {
  /// [isRefresh] reloads quietly: loaded sales stay on screen meanwhile, and
  /// also if the reload fails.
  const factory AllSalesEvent.loadSales({
    String? searchQuery,
    String? fromDate,
    String? toDate,
    @Default(false) bool isRefresh,
  }) = _LoadSales;
  const factory AllSalesEvent.loadMoreSales() = _LoadMoreSales;
  const factory AllSalesEvent.saleChanged(SaleChange change) = _SaleChanged;
}

@freezed
abstract class AllSalesState with _$AllSalesState {
  const factory AllSalesState.loading() = _Loading;
  const factory AllSalesState.loaded({
    required List<SaleEntity> sales,
    String? nextPageUrl,
    String? searchQuery,
    @Default(false) bool isPaginating,
    String? fromDate,
    String? toDate,
  }) = _Loaded;
  const factory AllSalesState.error(String message) = _Error;
}

extension AllSalesStateX on AllSalesState {
  /// `null` unless loaded.
  PagingPosition? get paging => mapOrNull(
    loaded: (s) => (isPaginating: s.isPaginating, nextPage: s.nextPageUrl),
  );
}

class AllSalesBloc extends Bloc<AllSalesEvent, AllSalesState>
    with ListChangesMixin<AllSalesState, SaleChange> {
  final GetSalesUseCase _getSalesUseCase;

  AllSalesBloc({
    required GetSalesUseCase getSalesUseCase,
    required SaleChanges saleChanges,
  }) : _getSalesUseCase = getSalesUseCase,
       super(const AllSalesState.loading()) {
    on<_LoadSales>(_onFetchSales, transformer: restartable());
    on<_LoadMoreSales>(_onLoadMoreSales, transformer: throttleDroppable());
    on<_SaleChanged>((event, emit) => applyChange(event.change, emit.call));

    listenToChanges(
      saleChanges,
      (change) => add(AllSalesEvent.saleChanged(change)),
    );
  }

  /// The latest load asked for; `null` until the list is first opened.
  _LoadSales? _lastLoad;

  @override
  void reloadList() {
    final lastLoad = _lastLoad;
    if (lastLoad != null) add(lastLoad.copyWith(isRefresh: true));
  }

  @override
  AllSalesState? stateAfter(SaleChange change) => state.mapOrNull(
    loaded: (s) => switch (change) {
      SaleDeleted(:final saleId) => s.copyWith(
        sales: s.sales.withoutWhere((sale) => sale.id == saleId),
      ),
      SaleListsOutdated() => s,
    },
  );

  Future<void> _onLoadMoreSales(
    _LoadMoreSales event,
    Emitter<AllSalesState> emit,
  ) async {
    if (state is! _Loaded) return;
    final s = state as _Loaded;
    if (s.isPaginating || s.nextPageUrl == null) return;

    emit(s.copyWith(isPaginating: true));

    try {
      final nextPage = PaginationModel.getPageFromUrl(s.nextPageUrl);
      final pages = await loadNextPage(
        (pagesBack) => _getSalesUseCase(
          page: nextPage - pagesBack,
          search: s.searchQuery,
          fromDate: s.fromDate,
          toDate: s.toDate,
        ),
      );

      // No longer paginating: the list was reloaded meanwhile, so these rows
      // are outdated.
      final latest = state;
      if (latest is! _Loaded || !latest.isPaginating) return;
      emit(
        latest.copyWith(
          sales: [
            ...latest.sales,
            for (final page in pages) ...page.data,
          ].uniqueBy((sale) => sale.id),
          nextPageUrl: pages.last.nextPageUrl,
          isPaginating: false,
        ),
      );
    } catch (e, stack) {
      log('Error loading more sales: $e', stackTrace: stack);
      // Keep the rows; scrolling on tries again.
      final latest = state;
      if (latest is _Loaded) emit(latest.copyWith(isPaginating: false));
    }
  }

  Future<void> _onFetchSales(
    _LoadSales event,
    Emitter<AllSalesState> emit,
  ) async {
    _lastLoad = event;
    final current = state;
    final old = event.isRefresh && current is _Loaded ? current : null;
    // A page loaded during a quiet reload would not fit the new list.
    emit(
      old?.copyWith(nextPageUrl: null, isPaginating: false) ?? const _Loading(),
    );

    try {
      final result = await _getSalesUseCase(
        page: 1,
        search: event.searchQuery,
        fromDate: event.fromDate,
        toDate: event.toDate,
      );

      havePagesShifted = false;
      emit(
        _Loaded(
          sales: result.data,
          nextPageUrl: result.nextPageUrl,
          searchQuery: event.searchQuery,
          fromDate: event.fromDate,
          toDate: event.toDate,
        ),
      );
    } catch (e, stack) {
      log('Error loading sales: $e', stackTrace: stack);
      final latest = state;
      emit(
        latest is _Loaded
            ? latest.copyWith(nextPageUrl: old?.nextPageUrl)
            : _Error(e.toString()),
      );
    }
  }
}
