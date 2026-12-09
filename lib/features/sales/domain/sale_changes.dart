import 'package:bookie_buddy_web/core/common/changes/changes.dart';

/// Tells the sales lists what happened to a sale.
class SaleChanges extends Changes<SaleChange> {}

sealed class SaleChange {
  const SaleChange();

  const factory SaleChange.deleted(int saleId) = SaleDeleted;
  const factory SaleChange.listsOutdated() = SaleListsOutdated;
}

class SaleDeleted extends SaleChange {
  const SaleDeleted(this.saleId);
  final int saleId;
}

/// Created or edited: lists reload.
class SaleListsOutdated extends SaleChange implements ListsOutdated {
  const SaleListsOutdated();
}
