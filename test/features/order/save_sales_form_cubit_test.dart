import 'dart:async';

import 'package:bookie_buddy_web/features/order/presentation/save_order/sales/cubit/save_sales_form_cubit.dart';
import 'package:bookie_buddy_web/features/order/presentation/save_order/shared/cubit/order_save_cubit.dart';
import 'package:bookie_buddy_web/features/sales/domain/entities/sales_request_entity/sales_request_entity.dart';
import 'package:bookie_buddy_web/features/sales/domain/sale_changes.dart';
import 'package:bookie_buddy_web/features/sales/domain/usecases/create_sale_usecase.dart';
import 'package:bookie_buddy_web/features/sales/domain/usecases/update_sale_usecase.dart';
import 'package:flutter_test/flutter_test.dart';

class _FakeCreate implements CreateSaleUseCase {
  _FakeCreate(this.result);
  final Future<int?> Function() result;
  int calls = 0;

  @override
  Future<int?> call(SalesRequestEntity salesRequest) {
    calls++;
    return result();
  }
}

class _FakeUpdate implements UpdateSaleUseCase {
  int calls = 0;

  @override
  Future<void> call(SalesRequestEntity salesRequest) async => calls++;
}

void main() {
  test('create emits saving then saved with the new id', () async {
    final cubit = SaveSalesFormCubit(
      saleChanges: SaleChanges(),
      createSale: _FakeCreate(() async => 55),
      updateSale: _FakeUpdate(),
    );
    final states = expectLater(
      cubit.stream,
      emitsInOrder(const [
        OrderSaveState.saving(),
        OrderSaveState.saved(id: 55),
      ]),
    );
    await cubit.save(const SalesRequestEntity());
    await states;
  });

  test(
    'edit (request has an id) updates and emits saved without an id',
    () async {
      final update = _FakeUpdate();
      final saleChanges = SaleChanges();
      final changed = expectLater(
        saleChanges.stream,
        emits(isA<SaleListsOutdated>()),
      );
      final cubit = SaveSalesFormCubit(
        saleChanges: saleChanges,
        createSale: _FakeCreate(() async => 1),
        updateSale: update,
      );
      await cubit.save(const SalesRequestEntity(id: 7));
      expect(update.calls, 1);
      await changed;
      expect(cubit.state, const OrderSaveState.saved());
    },
  );

  test('ignores save while saving and after a successful save', () async {
    final pending = Completer<int?>();
    final create = _FakeCreate(() => pending.future);
    final cubit = SaveSalesFormCubit(
      saleChanges: SaleChanges(),
      createSale: create,
      updateSale: _FakeUpdate(),
    );
    final first = cubit.save(const SalesRequestEntity());
    await cubit.save(const SalesRequestEntity()); // while saving
    pending.complete(55);
    await first;
    await cubit.save(const SalesRequestEntity()); // after saved
    expect(create.calls, 1);
  });

  test('failure maps stock errors to a readable message', () async {
    final cubit = SaveSalesFormCubit(
      saleChanges: SaleChanges(),
      createSale: _FakeCreate(
        () => Future.error('Insufficient stock for Shirt (M).'),
      ),
      updateSale: _FakeUpdate(),
    );
    await cubit.save(const SalesRequestEntity());
    expect(
      cubit.state,
      const OrderSaveState.failure(
        'Not enough stock for "Shirt". Please remove it from the sale or reduce the quantity.',
      ),
    );
    // A failed save can be retried.
    expect(cubit.state.isSaved, isFalse);
  });
}
