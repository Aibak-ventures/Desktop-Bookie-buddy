import 'dart:developer';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'order_save_cubit.freezed.dart';

@freezed
sealed class OrderSaveState with _$OrderSaveState {
  const OrderSaveState._();

  const factory OrderSaveState.initial() = _Initial;
  const factory OrderSaveState.saving() = _Saving;

  /// [id] is the new record's id on create; `null` on edit, or when the
  /// backend didn't return one.
  const factory OrderSaveState.saved({int? id}) = _Saved;
  const factory OrderSaveState.failure(String message) = _Failure;

  bool get isSaving => this is _Saving;
  bool get isSaved => this is _Saved;
}

/// Sends an order built by its form controller — validation happens there
/// before this is called. Each order type adds its own create/update calls
/// on top of [send].
///
/// Saves once: further calls are ignored while saving and after a save
/// succeeded (the screen stays open for the "created" dialog, and a second
/// create would duplicate the record).
abstract class OrderSaveCubit extends Cubit<OrderSaveState> {
  OrderSaveCubit() : super(const OrderSaveState.initial());

  /// Runs [request]; its result is the new record's id (or `null`).
  @protected
  Future<void> send(Future<int?> Function() request) async {
    if (state.isSaving || state.isSaved) return;
    emit(const OrderSaveState.saving());
    try {
      emit(OrderSaveState.saved(id: await request()));
    } catch (e, stack) {
      log('Error saving order: $e', stackTrace: stack);
      emit(OrderSaveState.failure(readableError(e.toString())));
    }
  }

  /// The error to show for [raw] (e.g. a stock error reworded).
  @protected
  String readableError(String raw) =>
      raw.replaceFirst(RegExp(r'^Exception:\s*', caseSensitive: false), '');
}
