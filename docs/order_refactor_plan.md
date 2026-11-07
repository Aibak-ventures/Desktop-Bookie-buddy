# Order Screens Refactor

Rebuild create/edit for **Booking**, **Sales** and **Old Booking**. Keep the current design and replace the code behind it.

## Problems today

- One create screen handles all types with `if (type == …)` everywhere.
- Booking edit and sales edit are separate copies of the create logic.
- `BookingFormMixin` (1160 lines) mixes everything; `BookingRequestBuilder` takes ~40 params.
- Booking edit sends a raw `Map<String, dynamic>` with JSON keys from presentation.
- Validation and discard logic are scattered and duplicated.

## Decisions

1. **New feature `lib/features/order/`, presentation only.** Data/domain stay in `booking` and `sales`.
2. **One form per type, shared by create + edit:**
   - Booking → create + edit
   - Sales → create + edit
   - Old Booking → create only (it is saved as completed; it can only be deleted)
   - No custom work in web.
3. **`SaveOrderScreen` shell:** shows type tabs on create; opens one form directly on edit.
4. **Composition, not a mixin:** small section controllers (Client, ProductCart, Payment, DateRange, OtherDetails). Each has `values` (freezed), `prefill()`, `validate()` and `dispose()`. Forms combine only the sections they need.
5. **Typed data flow:** form values → entity → model (in repo) → JSON.
   - Create uses the existing request entities.
   - Booking edit uses a new `BookingUpdateEntity` + `BookingUpdateRequestModel` (`includeIfNull: false`). New `updateBookingFields(id, BookingUpdateEntity)` replaces the `Map`-based `updateBookingPartial` (old one stays until cleanup). The model only formats; *which* fields to send is decided by the form diff (Phase 4).
   - Keep today's "send only changed fields" rules (below).
6. **Validation:** section rules in sections, cross-field rules in the form controller. Controllers return errors; the UI shows them.
7. **Discard:** port `DirtySnapshotMixin` + `DiscardOnPopMixin` from mobile into `lib/core/ui/mixins/`. One `isDirty` per form. Move them to the shared package once everything works.
8. **Tab switch on create:** reset the form; if it is dirty, show the discard prompt first.
9. **Build new, don't edit old:**
   - Presentation: all new files under `features/order/`. Never edit the old screens/widgets; copy or rewrite any logic you need.
   - Data/domain: change existing code or add new methods. If a change breaks old screens, comment out that call site (mark it `// TODO(order-refactor)`) rather than fixing the old UI.
   - After everything works: delete the old code, then rename the new files where needed.

## Sales edit payload

`PATCH` with only the changed fields (`SalesRequestModel`, nulls omitted). Reference: mobile `features/sales/presentation/save_sales/` (one screen for add + edit). Rules (from `AddOrEditSalesFormStateController.buildRequest`):

- Nothing changed → no request; close and show "Nothing to change"
- Only if changed: `sale_date`, `staff_id`, `client_phone`, `client_address`, `description`, `discount`
- Always sent: `variants` (full list, if not empty) and `payments` (every entry, with `account_id` falling back to the original account)
- Products count as changed by id + variantId + quantity + price
- Edit never sends `decrease_stock` or `send_invoice`

## Structure

```text
lib/features/order/presentation/save_order/
├── pages/save_order_screen.dart
├── booking/      form, controller, values, cubit
├── sales/        form, controller, values, cubit
├── old_booking/  form, controller, values, cubit
└── shared/       controllers/, models/, widgets/
```

## Booking edit payload rules to keep

- Dates or cooling changed → dates/times + cooling fields
- Client changed → full `client` + `client_address`
- Staff / amounts / charges / delivery status → only if changed
- Always sent: `variants`, `purchase_mode`, `security_account_id` (when paid)
- `description` if not empty; `send_invoice` if WhatsApp ticked
- `details` → only changed keys, sent as a JSON string
- Documents → new files + removed URLs

## Checklist

### Phase 0 — Groundwork

- [x] Create the `order` feature skeleton
- [x] Port discard mixins into `lib/core/ui/mixins/` (+ `confirmLeave()` / `closeScreen()` for the shell tab and `onClose`)
- [x] Mixin tests (`test/core/ui/mixins/`, run with `--platform chrome`)
- [x] Note the exact sales changed-field rules
- [x] Payload tests → moved to Phase 1 (wire format) and Phase 4 (diff rules); the old builders are private `State` extensions and can't be unit-tested

### Phase 1 — Typed edit payload

- [x] `BookingUpdateEntity` + `BookingUpdateRequestModel` (+ pure `ClockTimeEntity` instead of `TimeOfDay`)
- [x] `updateBookingFields` in repo + `UpdateBookingFieldsUseCase` + DI (old `updateBookingPartial` untouched)
- [x] Wire-format tests (`test/features/booking/booking_update_request_model_test.dart`)
- [x] `SalesRequestModel` in presentation → already fixed; legacy `RequestSalesModel` is unused (delete in Phase 6)

### Phase 2 — Shared sections

Only the sections every order type shares. Type-specific sections are built in the phase whose form needs them (payment differs too much per type to design ahead).

- [x] `FormSection` contract, `FieldError` + `OrderField`, `OrderType` (no `customWork`)
- [x] `OrderProductRules` (price, stock, line identity; replaces `BookingProductHelpers` / `ProductStockValidator`)
- [x] `ProductCartController` (replaces mixin product logic + `SelectedProductsManager`; returns errors instead of snackbars)
- [x] `ClientSectionController`: values = shared `ClientRequestEntity`, address read separately; holds `PhoneController`s for `CustomPhoneNumberField`, so there is no digits field or E.164 cache; validates with `AppInputValidators.basicText` + `PhoneNumber.isValid(type: mobile)`; unlinks the picked client when name or phone is edited
- [x] `StaffSectionController`
- [x] Tests (`test/features/order/shared_sections_test.dart`, run with `--platform chrome`)
- Reusable helpers added: `ProductSelectedListX.totalAmount`, `CoolingPeriodDatesX` (`boundaryDate` / `daysFromBoundary`, in `utils/extensions`)
- Section values reuse existing entities (`ClientRequestEntity`, `List<ProductSelectedEntity>`); no per-section wrapper classes
- Section widgets are built with the first form that uses them (Phase 3)

### Phase 3 — Sales (create + edit)

- [ ] `SalesPaymentSectionController` (discount, single/split payment, auto-balance, original-payment fallbacks)
- [ ] Shared section widgets: client, staff, product table (move existing UI, bind to the new controllers)
- [ ] Values, controller, cubit, form
- [ ] `SaveOrderScreen` shell with discard
- [ ] Switch entry points + QA

### Phase 4 — Booking (create + edit)

- [ ] Booking sections: dates + cooling (use `CoolingPeriodDatesX`), advance/split payment + security, other details, additional charges, documents
- [ ] `BookingCreateEntity` + model (typed dates, `ClockTimeEntity`; reuse schedule/client/variant parts of `BookingUpdateEntity`; same wire format as `BookingRequestModel`) + new create method/use case
- [ ] Values, controller (with update diff → `BookingUpdateEntity`), cubit, form
- [ ] Diff-rule tests (every rule in "Booking edit payload rules to keep")
- [ ] Switch entry points + QA

### Phase 5 — Old Booking (create only)

- [ ] `OldBookingCreateEntity` + model (only old-booking fields) + new create method/use case
- [ ] Values, controller, cubit, form + QA

### Phase 6 — Cleanup (after everything is verified)

- [ ] Point every entry point (create buttons, booking details edit, sales details edit) to the new screen
- [ ] Delete old presentation: `booking/presentation/new_booking/`, `booking/presentation/edit_new_booking/`, `sales/presentation/edit_sales/`
- [ ] Delete old helpers: `BookingFormMixin`, `BookingFormControllers`, `BookingRequestBuilder`, `booking_form_validator`, `booking_validation_helper`, and anything left in `booking/presentation/common/` used only by the old screens
- [ ] Resolve every `// TODO(order-refactor)` (commented-out call sites)
- [ ] Remove old data/domain methods that nothing uses anymore (e.g. the `Map`-based `updateBookingPartial`)
- [ ] Remove `customWork` from `BookingType`
- [ ] Delete `updateBookingPartial` (Map API) + `UpdateBookingPartialUseCase`; inline its sending into `updateBookingFields`
- [ ] Delete `BookingRequestEntity` / `BookingRequestModel` / `BookingRequestBuilder` and the old create/old-booking methods
- [ ] Remove `utils/phone_number_utils.dart` (digits/E.164 cache flow); switch `ClientModel` and the sales datasource to plain E.164
- [ ] Delete unused `RequestSalesModel`; drop the stale "Known Violations" entry in `CLAUDE.md` / `BookingTabType`
- [ ] Rename new files/classes where needed
- [ ] Move discard mixins, `ClockTimeEntity` and `CoolingPeriodDatesX` to `bookie_buddy_shared`; switch mobile + desktop imports
- [ ] Update `CLAUDE.md` with the `order` feature and the form/section/discard pattern
