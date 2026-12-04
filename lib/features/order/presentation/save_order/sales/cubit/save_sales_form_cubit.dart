import 'package:bookie_buddy_web/core/di/app_dependencies.dart';
import 'package:bookie_buddy_web/features/order/presentation/save_order/shared/cubit/order_save_cubit.dart';
import 'package:bookie_buddy_web/features/sales/domain/entities/sales_request_entity/sales_request_entity.dart';
import 'package:bookie_buddy_web/features/sales/domain/usecases/create_sale_usecase.dart';
import 'package:bookie_buddy_web/features/sales/domain/usecases/update_sale_usecase.dart';

/// Saves a sale built by `SaveSalesFormController`: a request with an `id`
/// updates that sale, one without creates a new sale.
class SaveSalesFormCubit extends OrderSaveCubit {
  SaveSalesFormCubit({
    CreateSaleUseCase? createSale,
    UpdateSaleUseCase? updateSale,
  }) : _createSale = createSale ?? getIt(),
       _updateSale = updateSale ?? getIt();

  final CreateSaleUseCase _createSale;
  final UpdateSaleUseCase _updateSale;

  Future<void> save(SalesRequestEntity request) => send(() async {
    if (request.id == null) return _createSale(request);
    await _updateSale(request);
    return null;
  });

  @override
  String readableError(String raw) {
    final match = RegExp(
      r'Insufficient stock for (.+?)\s*\(.*?\)\.',
      caseSensitive: false,
    ).firstMatch(raw);
    if (match == null) return super.readableError(raw);
    final product = match.group(1)?.trim() ?? 'a product';
    return 'Not enough stock for "$product". Please remove it from the sale or reduce the quantity.';
  }
}
