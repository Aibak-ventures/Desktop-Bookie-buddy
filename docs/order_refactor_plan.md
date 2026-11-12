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
   - Old Booking → create only (saved as completed; can only be deleted)
   - No custom work in web.
3. **`SaveOrderScreen` shell:** type tabs on create; one form directly on edit.
4. **Composition, not a mixin:** small section controllers with `values`, `validate()`, `prefill()`, `dispose()` (the `OrderFormSection` contract). Forms combine only what they need. Values reuse existing entities — no extra wrapper classes.
5. **Typed data flow:** form values → entity → model (in repo) → JSON. Edit sends only changed fields (rules below).
6. **Validation:** section rules in sections, cross-field rules in the form controller. Controllers return errors; the UI shows them.
7. **Discard:** `DirtySnapshotMixin` + `DiscardOnPopMixin` (ported from mobile). One `isDirty` per form.
8. **Tab switch on create:** reset the form; if dirty, show the discard prompt first.
9. **Build new, don't edit old:**
   - Presentation: new files under `features/order/`. Presentation code from other features is copied into `features/order/` instead of imported, so old and new can be compared (in progress; `OrderTextField` is done).
   - Data/domain: change existing code or add new methods. If that breaks an old screen, comment out the call site with `// TODO(order-refactor)`.
   - When everything works: delete the old code, then rename where needed.

## Reusable pieces

| Piece | Where | Used by |
| --- | --- | --- |
| `OrderClientSectionController`, `OrderStaffSectionController`, `OrderProductCartController` | `order/.../shared/controllers` | all forms |
| `OrderSplitPaymentController` → `SaveSalesPaymentController`, `SaveBookingAdvancePaymentController` | `shared/`, `sales/`, `booking/` controllers | sales payment, booking advance |
| `OrderTaxRules` (`.shop` / `.snapshot` / `.none`) | `shared/helpers` | all forms |
| `OrderProductRules`, `OrderType` | `shared/` | product cart |
| `DirtySnapshotMixin` (+ `changedOrNull`), `DiscardOnPopMixin` | `core/ui/mixins` | all forms, shell |
| `ClockTimeEntity`, `CoolingPeriodDatesX`, `ProductSelectedListX.totalAmount` | `core/common/entities`, `utils/extensions`, product entity | booking, cart |

## Sales edit payload

`PATCH`, nulls omitted (`SalesRequestModel`). Reference: mobile `features/sales/presentation/save_sales/`.

- Nothing changed → no request ("Nothing to change")
- Only if changed: `sale_date`, `staff_id`, `client_phone`, `client_address`, `description`, `discount`
- Always sent: `variants` and `payments` (each with its `account_id`)
- Never sent on edit: `decrease_stock`; `send_invoice` is always sent as `false` (the model field isn't nullable — harmless)
- Phone goes in `client_phone_e164` (E.164 only); `''` clears it on edit. `SaleDetailsModel` converts a legacy `client_phone` to E.164 when the e164 field is empty
- Every phone input is `PhoneController` + `CustomPhoneNumberField` (the old edit screen's plain field can't change the phone correctly until it's replaced)
- Only cash + bank payments are edited; a sale with more payments (backend allows up to 3) would lose the extras
- Fix: `sale_date` is `dd-MM-yyyy` (old desktop edit sent the UI format)

## Booking edit payload rules to keep

- Dates or cooling changed → dates/times + cooling fields
- Client changed → full `client` + `client_address`
- Staff / amounts / charges / delivery status → only if changed
- Always sent: `variants`, `purchase_mode`, `security_account_id` (when paid)
- `description` if not empty; `send_invoice` if WhatsApp ticked
- `details` → only changed keys, sent as a JSON string
- Documents → new files + removed URLs
- The advance is never resent on edit

## Checklist

Tests under `test/features/order/`, `test/features/booking/`, `test/features/sales/` and `test/core/` run with `--platform chrome`.

### Phase 0 — Groundwork ✅

- [x] `order` skeleton, discard mixins (+ `confirmLeave()` / `closeScreen()` for the shell tab), sales edit rules

### Phase 1 — Typed edit payload ✅

- [x] `BookingUpdateEntity` + `BookingUpdateRequestModel`, `updateBookingFields` + use case, wire-format tests

### Phase 2 — Shared sections ✅

- [x] `OrderFormSection`, `OrderFieldError`, `OrderType`, `OrderProductRules`
- [x] Client, staff and product cart controllers + tests

### Phase 3 — Sales (create + edit) ✅

- [x] Payment controllers, `OrderTaxRules`, `SaveSalesFormController`, `SaveSalesFormCubit` + tests
- [x] `ISalesRepository.createSale` returns the new sale id
- [x] Product search (`OrderProductSearchCubit` + reused search bar/overlay); `OrderProductsPanel` + `OrderProductTable` (old table design, variant/specs under the name, min-width columns) bound to `OrderProductCartController`
- [x] Quick entry: adding a product closes the popup and focuses its quantity → Enter → price → Enter
- [x] Sales form widget (order copies of shared UI; dates use `showKeyboardDatePicker`), `OrderCreatedDialog` for every order type: View Invoice (PDF) and View details (opens the details drawer)
- [x] `SaveOrderScreen` shell: tabs on create, scoped staff/search cubits, discard guard, save/success/failure handling
- [x] Temporary sidebar entry "New Order (v2)" (`ShellTabId.newOrderV2`) to compare with the old screen
- [x] Search filters (service, search by, price) via `OrderProductFilter`
- [x] Temporary "Edit (v2)" button on sale details (opens `SaveOrderScreen(editSale:)` with `OrderEditAppBar`), to test edit side by side
- [x] Manual QA of sales create (New Order (v2)) and edit (Edit (v2)) against the old screens — entry points switch in Phase 6, once booking is in the same screen

### Phase 4 — Booking (create + edit)

- [ ] Sections: dates + cooling, advance (`SaveBookingAdvancePaymentController`), security deposit (port mobile's `SecurityAmountController`), other details, additional charges, documents
- [x] `BookingCreateEntity` + `BookingCreateRequestModel` + `createBooking` / `CreateBookingUseCase`; parity test against the old create JSON. Schedule and variant are shared with update (`BookingScheduleEntity`, `BookingVariantEntity`, `booking_request_parts_model`). Create sends cooling only when days > 0 (update also sends 0) — as the old screens did
- [ ] Form controller (edit diff → `BookingUpdateEntity`), cubit, form + diff-rule tests
- [ ] QA: create with documents — `details` now goes as `details[key]` multipart fields (the old create sent the model's text); confirm the backend reads them
- [ ] Switch entry points + QA

### Phase 5 — Old Booking (create only)

- [ ] `OldBookingCreateEntity` + model + create method/use case
- [ ] Form controller (`OrderTaxRules.none`), cubit, form + QA

### Phase 6 — Cleanup (after everything is verified)

- [ ] Point every entry point to the new screen; remove the temporary "New Order (v2)" sidebar entry (`ShellTabId.newOrderV2`) and "Edit (v2)" buttons
- [ ] Delete old presentation: `booking/presentation/new_booking/`, `booking/presentation/edit_new_booking/`, `sales/presentation/edit_sales/`, and `booking/presentation/common/` parts only the old screens use
- [ ] Delete old helpers: `BookingFormMixin`, `BookingFormControllers`, `BookingRequestBuilder`, `booking_form_validator`, `booking_validation_helper`
- [ ] Delete old data/domain: `updateBookingPartial` (Map) + use case, `BookingRequestEntity`/`Model`, booking's duplicate `createSale` + `CreateSaleBookingUseCase`, unused `RequestSalesModel`
- [ ] Remove `utils/phone_number_utils.dart`; switch `ClientModel` and the sales datasource to plain E.164
- [ ] Remove `customWork` from `BookingType` / `BookingTabType`
- [ ] Resolve every `// TODO(order-refactor)`
- [ ] Rename new files/classes where needed
- [ ] Move to `bookie_buddy_shared`: discard mixins (add `changedOrNull` to mobile's copy), `ClockTimeEntity`, `CoolingPeriodDatesX`, `OrderSplitPaymentController`, `OrderTaxRules`
- [ ] Shared package: split `AdditionalChargesEntity` (response) and a new `AdditionalChargeRequestEntity` (non-null name/amount); build `AdditionalChargeRequestModel` from it
- [ ] Update `CLAUDE.md` (order feature, form/section/discard pattern; drop the stale "Known Violations" entry)
