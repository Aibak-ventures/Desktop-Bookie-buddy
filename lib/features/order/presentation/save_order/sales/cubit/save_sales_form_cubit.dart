import 'dart:developer';

import 'package:bookie_buddy_web/core/di/app_dependencies.dart';
import 'package:bookie_buddy_web/features/sales/domain/entities/sales_request_entity/sales_request_entity.dart';
import 'package:bookie_buddy_web/features/sales/domain/usecases/create_sale_usecase.dart';
import 'package:bookie_buddy_web/features/sales/domain/usecases/update_sale_usecase.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'save_sales_form_cubit.freezed.dart';

@freezed
sealed class SaveSalesFormState with _$SaveSalesFormState {
  const SaveSalesFormState._();

  const factory SaveSalesFormState.initial() = _Initial;
  const factory SaveSalesFormState.saving() = _Saving;

  /// [saleId] is the new sale's id on create; `null` on edit, or when the
  /// backend didn't return one.
  const factory SaveSalesFormState.saved({int? saleId}) = _Saved;
  const factory SaveSalesFormState.failure(String message) = _Failure;

  bool get isSaving => this is _Saving;
  bool get isSaved => this is _Saved;
}

/// Sends a sale built by `SaveSalesFormController` — validation happens in
/// the form controller before this is called.
class SaveSalesFormCubit extends Cubit<SaveSalesFormState> {
  SaveSalesFormCubit({
    CreateSaleUseCase? createSale,
    UpdateSaleUseCase? updateSale,
  }) : _createSale = createSale ?? getIt(),
       _updateSale = updateSale ?? getIt(),
       super(const SaveSalesFormState.initial());

  final CreateSaleUseCase _createSale;
  final UpdateSaleUseCase _updateSale;

  /// Saves once: further calls are ignored while saving and after a save
  /// succeeded (the screen stays open for the "View Sale" dialog, and a
  /// second create would duplicate the sale).
  Future<void> save(SalesRequestEntity request) async {
    if (state.isSaving || state.isSaved) return;
    emit(const SaveSalesFormState.saving());
    try {
      if (request.id == null) {
        emit(SaveSalesFormState.saved(saleId: await _createSale(request)));
      } else {
        await _updateSale(request);
        emit(const SaveSalesFormState.saved());
      }
    } catch (e, stack) {
      log('Error saving sale: $e', stackTrace: stack);
      emit(SaveSalesFormState.failure(_readableError(e.toString())));
    }
  }

  static String _readableError(String raw) {
    final match = RegExp(
      r'Insufficient stock for (.+?)\s*\(.*?\)\.',
      caseSensitive: false,
    ).firstMatch(raw);
    if (match != null) {
      final product = match.group(1)?.trim() ?? 'a product';
      return 'Not enough stock for "$product". Please remove it from the sale or reduce the quantity.';
    }
    return raw.replaceFirst(RegExp(r'^Exception:\s*'), '');
  }
}
