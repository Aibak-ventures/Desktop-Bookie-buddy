import 'package:bookie_buddy_web/features/product/domain/repositories/i_product_repository.dart';

class FindVariantIdByExternalCodeUseCase {
  final IProductRepository _repository;
  FindVariantIdByExternalCodeUseCase(this._repository);

  Future<int?> call(String code) =>
      _repository.findVariantIdByExternalCode(code);
}
