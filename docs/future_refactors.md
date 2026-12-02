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
