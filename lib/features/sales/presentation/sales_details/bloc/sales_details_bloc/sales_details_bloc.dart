import 'dart:developer';

import 'package:bloc_concurrency/bloc_concurrency.dart';
import 'package:bookie_buddy_shared/core/features/sales/domain/entities/sale_details_entity/sale_details_entity.dart';
import 'package:bookie_buddy_web/features/sales/domain/sale_changes.dart';
import 'package:bookie_buddy_web/features/sales/domain/usecases/delete_sale_usecase.dart';
import 'package:bookie_buddy_web/features/sales/domain/usecases/get_sale_details_usecase.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'sales_details_bloc.freezed.dart';

@freezed
abstract class SalesDetailsEvent with _$SalesDetailsEvent {
  const factory SalesDetailsEvent.fetchSaleDetails(int saleId) =
      _FetchSaleDetails;

  const factory SalesDetailsEvent.deleteSale(int saleId) = _DeleteSale;
}

/// The sale the details drawer is on. One state rather than
/// loading/loaded/failed variants, so the sale stays on screen while it is
/// being deleted and if that fails.
@freezed
abstract class SalesDetailsState with _$SalesDetailsState {
  const factory SalesDetailsState({
    /// The sale being shown, set as soon as its load starts.
    int? saleId,

    /// Its details; `null` until loaded.
    SaleDetailsEntity? sale,

    /// Why the details couldn't be loaded.
    String? loadError,
    @Default(false) bool isDeleting,

    /// How the last delete ended. It may belong to a sale that is no longer
    /// the one shown, so check its `saleId`.
    SaleDeleteOutcome? deleteOutcome,
  }) = _SalesDetailsState;
}

/// [error] is `null` when the sale was deleted.
typedef SaleDeleteOutcome = ({int saleId, String? error});

/// Loads the sale shown in the details drawer, and deletes it. A delete is
/// announced through [SaleChanges], so the sales list updates itself.
class SalesDetailsBloc extends Bloc<SalesDetailsEvent, SalesDetailsState> {
  final GetSaleDetailsUseCase _getSaleDetailsUseCase;
  final DeleteSaleUseCase _deleteSaleUseCase;
  final SaleChanges _saleChanges;

  SalesDetailsBloc({
    required GetSaleDetailsUseCase getSaleDetailsUseCase,
    required DeleteSaleUseCase deleteSaleUseCase,
    required SaleChanges saleChanges,
  }) : _getSaleDetailsUseCase = getSaleDetailsUseCase,
       _deleteSaleUseCase = deleteSaleUseCase,
       _saleChanges = saleChanges,
       super(const SalesDetailsState()) {
    // Opening another sale drops the load of the previous one.
    on<_FetchSaleDetails>(_onFetchSaleDetails, transformer: restartable());
    on<_DeleteSale>(_onDeleteSale);
  }

  Future<void> _onFetchSaleDetails(
    _FetchSaleDetails event,
    Emitter<SalesDetailsState> emit,
  ) async {
    emit(SalesDetailsState(saleId: event.saleId));
    try {
      final sale = await _getSaleDetailsUseCase(event.saleId);
      emit(state.copyWith(sale: sale));
    } catch (e, stack) {
      log(e.toString(), stackTrace: stack);
      emit(state.copyWith(loadError: e.toString()));
    }
  }

  Future<void> _onDeleteSale(
    _DeleteSale event,
    Emitter<SalesDetailsState> emit,
  ) async {
    final id = event.saleId;
    emit(state.copyWith(isDeleting: true, deleteOutcome: null));
    String? error;
    try {
      await _deleteSaleUseCase(id);
      _saleChanges.notify(SaleChange.deleted(id));
    } catch (e, stack) {
      log(e.toString(), stackTrace: stack);
      error = e.toString();
    }
    emit(
      state.copyWith(
        // Another sale shown by now may be being deleted itself.
        isDeleting: state.saleId != id && state.isDeleting,
        deleteOutcome: (saleId: id, error: error),
      ),
    );
  }
}
