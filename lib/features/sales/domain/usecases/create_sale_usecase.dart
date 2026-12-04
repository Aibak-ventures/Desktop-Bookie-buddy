import 'package:bookie_buddy_web/features/sales/domain/entities/sales_request_entity/sales_request_entity.dart';
import 'package:bookie_buddy_web/features/sales/domain/repositories/i_sales_repository.dart';

class CreateSaleUseCase {
  final ISalesRepository _repository;

  CreateSaleUseCase(this._repository);

  Future<int?> call(SalesRequestEntity salesRequest) =>
      _repository.createSale(salesRequest);
}
