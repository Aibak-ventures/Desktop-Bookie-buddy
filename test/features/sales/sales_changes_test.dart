import 'dart:async';

import 'package:bookie_buddy_shared/core/core/common/models/pagination_model/pagination_model.dart';
import 'package:bookie_buddy_shared/core/features/sales/domain/entities/sale_details_entity/sale_details_entity.dart';
import 'package:bookie_buddy_web/features/sales/domain/entities/sale_entity/sale_entity.dart';
import 'package:bookie_buddy_web/features/sales/domain/sale_changes.dart';
import 'package:bookie_buddy_web/features/sales/domain/usecases/delete_sale_usecase.dart';
import 'package:bookie_buddy_web/features/sales/domain/usecases/get_sale_details_usecase.dart';
import 'package:bookie_buddy_web/features/sales/domain/usecases/get_sales_usecase.dart';
import 'package:bookie_buddy_web/features/sales/presentation/common/bloc/all_sales_bloc/all_sales_bloc.dart';
import 'package:bookie_buddy_web/features/sales/presentation/sales_details/bloc/sales_details_bloc/sales_details_bloc.dart';
import 'package:flutter_test/flutter_test.dart';

/// The backend's sales, two to a page.
class _GetSales extends Fake implements GetSalesUseCase {
  List<int> ids = [1, 2, 3, 4, 5];
  final calls = <(int, String?, String?, String?)>[];
  bool isOffline = false;

  @override
  Future<PaginationModel<SaleEntity>> call({
    required int page,
    String? search,
    String? fromDate,
    String? toDate,
  }) async {
    calls.add((page, search, fromDate, toDate));
    if (isOffline) throw 'offline';
    return PaginationModel(
      data: [
        for (final id in ids.skip((page - 1) * 2).take(2))
          SaleEntity(
            id: id,
            totalAmount: 1,
            paidAmount: 1,
            discountAmount: 0,
            saleDate: '',
            createdAt: '',
            products: '',
          ),
      ],
      nextPageUrl: ids.length > page * 2
          ? 'https://x/sales?page=${page + 1}'
          : null,
    );
  }
}

class _Sale extends Fake implements SaleDetailsEntity {}

class _GetDetails extends Fake implements GetSaleDetailsUseCase {
  final pending = <int, Completer<SaleDetailsEntity>>{};

  @override
  Future<SaleDetailsEntity> call(int saleId) =>
      (pending[saleId] = Completer()).future;
}

class _Delete extends Fake implements DeleteSaleUseCase {
  Completer<void> pending = Completer();

  @override
  Future<void> call(int saleId) => pending.future;
}

void main() {
  late SaleChanges changes;
  setUp(() => changes = SaleChanges());

  group('sales list', () {
    late _GetSales getSales;
    late AllSalesBloc bloc;
    setUp(() {
      getSales = _GetSales();
      bloc = AllSalesBloc(getSalesUseCase: getSales, saleChanges: changes);
    });
    tearDown(() => bloc.close());

    List<int>? ids() => bloc.state.mapOrNull(
      loaded: (s) => [for (final sale in s.sales) sale.id],
    );
    Future<void> send(AllSalesEvent event) {
      bloc.add(event);
      return pumpEventQueue();
    }

    Future<void> change(SaleChange change) {
      changes.notify(change);
      return pumpEventQueue();
    }

    test('an unopened list makes no call', () async {
      await change(const SaleChange.listsOutdated());
      expect(getSales.calls, isEmpty);
    });

    test('a delete removes the row, and the next page skips no sale', () async {
      await send(const AllSalesEvent.loadSales());
      getSales.ids.remove(1);
      await change(const SaleChange.deleted(1));
      expect(ids(), [2]);
      expect(getSales.calls, hasLength(1));
      await send(const AllSalesEvent.loadMoreSales());
      expect(ids(), [2, 3, 4, 5]);
    });

    test('an edit reloads with the same filters, without a loader', () async {
      await send(
        const AllSalesEvent.loadSales(
          searchQuery: 'abc',
          fromDate: 'from',
          toDate: 'to',
        ),
      );
      final states = <AllSalesState>[];
      final subscription = bloc.stream.listen(states.add);
      addTearDown(subscription.cancel);
      await change(const SaleChange.listsOutdated());
      expect(getSales.calls, List.filled(2, (1, 'abc', 'from', 'to')));
      expect(states, isNot(contains(const AllSalesState.loading())));
    });

    test('a failed reload or next page keeps the rows', () async {
      await send(const AllSalesEvent.loadSales());
      final loaded = bloc.state;
      getSales.isOffline = true;
      await change(const SaleChange.listsOutdated());
      expect(bloc.state, loaded);
      await send(const AllSalesEvent.loadMoreSales());
      expect(bloc.state, loaded);
    });
  });

  group('sale details', () {
    late _GetDetails getDetails;
    late _Delete delete;
    late SalesDetailsBloc bloc;
    setUp(() {
      getDetails = _GetDetails();
      delete = _Delete();
      bloc = SalesDetailsBloc(
        getSaleDetailsUseCase: getDetails,
        deleteSaleUseCase: delete,
        saleChanges: changes,
      );
    });
    tearDown(() => bloc.close());

    Future<SaleDetailsEntity> open(int id) async {
      bloc.add(SalesDetailsEvent.fetchSaleDetails(id));
      await pumpEventQueue();
      final sale = _Sale();
      getDetails.pending[id]!.complete(sale);
      await pumpEventQueue();
      return sale;
    }

    test('a slow load does not replace the sale opened after it', () async {
      bloc.add(const SalesDetailsEvent.fetchSaleDetails(1));
      await pumpEventQueue();
      final second = await open(2);
      getDetails.pending[1]!.complete(_Sale());
      await pumpEventQueue();
      expect(bloc.state.sale, second);
    });

    test('a failed delete keeps the sale on screen', () async {
      final sale = await open(1);
      bloc.add(const SalesDetailsEvent.deleteSale(1));
      await pumpEventQueue();
      expect(bloc.state.isDeleting, isTrue);
      delete.pending.completeError('offline');
      await pumpEventQueue();
      expect(bloc.state.sale, sale);
      expect(bloc.state.isDeleting, isFalse);
      expect(bloc.state.deleteOutcome, (saleId: 1, error: 'offline'));
    });

    test('a delete is announced, and leaves a newly opened sale', () async {
      final announced = expectLater(
        changes.stream,
        emits(isA<SaleDeleted>().having((c) => c.saleId, 'saleId', 1)),
      );
      await open(1);
      bloc.add(const SalesDetailsEvent.deleteSale(1));
      final second = await open(2);
      delete.pending.complete();
      await announced;
      await pumpEventQueue();
      expect(bloc.state.sale, second);
      expect(bloc.state.deleteOutcome, (saleId: 1, error: null));
    });
  });
}
