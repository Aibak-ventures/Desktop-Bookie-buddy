# Future Refactors

Code that could be refactored later but doesn't need to be now. Each entry says what to change, why it's worth doing, and what should trigger it.

## Candidates for `bookie_buddy_shared`

Pure or reusable code that lives in the web app today. The mobile app doesn't use any of it yet, so moving it would only add a shared release with no user. Move an item when the mobile app needs it, together with that mobile change.

| What | Where (web) | Notes for the move |
| --- | --- | --- |
| `DirtySnapshotMixin` (+ `changedOrNull`), `DiscardOnPopMixin` | `lib/core/ui/mixins/` | Ported from mobile, which still has its own copy. Moving means one shared copy; add `changedOrNull` to it, and switch mobile to it. |
| `ClockTimeEntity` | `lib/core/common/entities/clock_time_entity/` | Small pure-Dart time of day used by `BookingScheduleEntity`. Moves with whatever booking code needs it on mobile. |
| `OrderSplitPaymentController` | `lib/features/order/presentation/save_order/shared/controllers/` | A UI controller (text controllers for a cash/bank split), so it would go on the shared `ui/` side. Its subclasses (`SaveSalesPaymentController`, `SaveBookingAdvancePaymentController`) stay in the app. |
| `OrderTaxRules` | `lib/features/order/presentation/save_order/shared/helpers/order_tax_rules.dart` | Put it next to the shared tax calculators it uses (`UserShopEntityX.calculateTaxSummary`, `AppliedTaxListCalculator.calculateTaxSummary`). Pure Dart. |
| `CoolingPeriodDatesX` | `lib/utils/extensions/cooling_period_mode_extensions.dart` | Put it next to `CoolingPeriodModeX`. It's booking date logic, so move it with `BookingDateRules` (below). |
| `BookingDateRules` + `BookingDatesEntity` | `lib/features/booking/domain/rules/`, `domain/entities/booking_dates_entity/` | Every booking date rule in one place. Move only when the mobile app migrates to them. |
| `ProductScanCodeEntity` | `lib/features/product/domain/entities/product_scan_code_entity/` | Reads our `S-P-V` product labels. Mobile has its own parser for them (`ProductVariantEntity.uniqueCodeToIndividual`, duplicated in its model); replace both when it's touched. |

## Waiting for the backend

### One call for scanned external barcodes

**Trigger:** `desktop-available-products` accepts `external_qr_code` on the server. It must be live there first: an older backend ignores the query and answers with the normal product list.

**Why:** the first scan of an external barcode makes two calls: `variant-availability` (with `identifier_type=external_qr`) finds the variant, then `desktop-available-products` gets its stock. With the new query the second call is enough, and codes with a `.` or `/` work (the first endpoint's URL can't take them).

**What the backend should do:**

- `GET …/desktop-available-products/?event_date=…&return_date=…&external_qr_code=123456789`, with `event_time`, `return_time` and `booking_id` as today.
- Answer as for `variant_ids`, with only the variant that has this code in the active shop, also when it's out of stock (`remaining_stock: 0`).
- Unknown code or another shop's: 200 with empty `products`. Empty value: a validation error.

**What to change here:**

1. Add `externalQrCode` next to `variantIds` in `fetchAvailableProductsPaginated` (datasource, repository and its interface) and `GetAvailableProductsPaginatedUseCase`.
2. `OrderProductSearchCubit.productOfVariant`: also find by external code, taking the one variant in the answer.
3. `OrderProductScanCubit._lookUp`: use that for external codes instead of `_findVariantId`. Keep `_externalVariantIds`, filled from the answer, so a product already in the cart needs no call.
4. Remove `FindVariantIdByExternalCodeUseCase` (and its registration), `findVariantIdByExternalCode`, `fetchVariantByExternalCode`, `ProductEndpoints.variantAvailability`, and `ProductScanCodeEntity.isSupported` with its "aren't supported" message.
5. Update `order_product_scan_test.dart`, `save_order_screen_scan_test.dart` and `save_booking_left_panel_test.dart`; move the code-parsing tests out of `find_variant_by_external_code_test.dart` before deleting it.
