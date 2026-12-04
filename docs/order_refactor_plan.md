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
| `OrderTaxController` (rules + "apply tax" toggle) | `shared/controllers` | sales, booking |
| `OrderSaveCubit` + `OrderSaveState` (saving / saved(id) / failure, saves once) → `SaveSalesFormCubit`, `SaveBookingFormCubit` | `shared/cubit` | all forms, shell |
| `OrderProductRules`, `OrderType` | `shared/` | product cart |
| `DirtySnapshotMixin` (+ `changedOrNull`), `DiscardOnPopMixin` | `core/ui/mixins` | all forms, shell |
| `OrderFormController<V>` (base of every form: shared sections, totals, `validate`, `DirtySnapshotMixin`, disposes the shared sections) → `SaveSalesFormController`, `SaveBookingFormController` | `shared/controllers` | all forms, shell (one `_form` + one `_save` cubit per form) |
| `OrderPickerField` (→ `OrderDatePickerField`, `SaveBookingTimeField`), `OrderStepButton` (the small − / +, never a focus stop itself) | `shared/widgets` | date/time fields, products table (quantity), schedule (days), cooling field |
| `KeyActions` (Enter, Escape, arrows; one optional callback each; without a node only listens, never a focus stop) | `core/common/widgets` | the order widgets above, client and staff search fields |
| `SuggestionsHighlightMixin` (keyboard highlight of a `TypeAheadField`: ↑ / ↓ / Escape / Enter, kept off the package's own highlight, which made the screen jerk) | `core/ui/mixins` | client and staff search fields |
| `OrderClientNameField` (client search, screen-scoped `ClientCubit`), `OrderStaffField` | `shared/widgets` | booking (sales has no name) |
| `OrderSummaryFooter` (`row` / `discount` / `paid` / `totalRow`), `OrderFormWidgets.sendInvoiceOption` | `shared/widgets` | sales, booking |
| `OrderDiscountField` (amount; with `onPercentageChanged` also % + "≈" equivalent) | `shared/widgets` | sales (amount only), booking |
| `OrderRentalDays` (what the products table multiplies each total by) ← `SaveBookingScheduleController` | `shared/models` | booking |
| `ClockTimeEntity`, `CoolingPeriodDatesX`, `ProductSelectedListX.totalAmount` | `core/common/entities`, `utils/extensions`, product entity | booking, cart |
| `FocusChain` (a panel's focus nodes from one enum in Enter order: `_focus[.field]`, `_focus.next(.field)`, one `dispose()`) | `core/ui` | every order panel, dates card |
| `BookingDateRules` + `BookingDatesEntity` (every booking date rule in one pure-Dart place: rental/extra days, availability window, picker limits per mode — create / edit / old booking — what a change does, time rules as `BookingDateIssue`, booked-date check; injectable `now`) ← `SaveBookingScheduleController` (state only) | `booking/domain/rules`, `booking/domain/entities` | booking, old booking; mobile later — moved to the shared package only when mobile migrates to it, not in Phase 6 |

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
- Amount fields on edit (booking and sales: discount, security deposit, total product count): an empty field reads as 0, so clearing a saved amount is a change sent as `0`, and an empty or 0 field on a record without that amount is no change. Removing every charge sends `additional_charges: []`
- Security deposit: an empty field and 0 both mean "no deposit". Clearing a saved deposit is a change and is sent as `security_amount: 0` (the old edit sent `null`); left empty on a booking without one, nothing is sent. Create sends no security fields without an amount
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

- [x] `BookingUpdateEntity` + `BookingUpdateRequestModel`, `updateBooking` + use case, wire-format tests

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

### Phase 4 — Booking (create + edit) ✅

- [x] Sections (`order/.../booking/controllers`): `SaveBookingScheduleController` (dates, times, cooling, booked date, rental + extra days, picker limits), `SaveBookingAdvancePaymentController`, `SaveBookingSecurityController` (ported from mobile; paid date, refunded minimum), `SaveBookingOtherDetailsController` (locations, product count; `createDetails` / `changesFrom`), running km per cart line (`OrderProductCartController.setRunningKilometers`), `SaveBookingChargesController`, `SaveBookingDocumentsController` (max 4, removed URLs). Time rules (no past time, return after pickup) stay create-only, as in the old screens
- [x] `BookingCreateEntity` + `BookingCreateRequestModel` + `createBooking` / `CreateBookingUseCase`; parity test against the old create JSON. Schedule and variant are shared with update (`BookingScheduleEntity`, `BookingVariantEntity`, `booking_request_parts_model`). Create sends cooling only when days > 0 (update also sends 0) — as the old screens did
- [x] `SaveBookingFormController` (create + edit) and `SaveBookingFormCubit`, with form and diff-rule tests. The snapshot is `SaveBookingFormValues` (booking/models), because neither booking request fits: create needs a staff member, and update has no advance, booked date or tax toggle. It includes the extra days, and the edit diff sends `security_paid_at` only when the deposit became paid or its date was edited. Edit prefill restores unit prices per unit and day, and moves each vehicle line's running km out of its measurements (legacy `details.end` as fallback, `''` when none)
  - Changed from the old screens: a percentage discount is taken from the day-multiplied products + charges, as the summary showed (the old create request used unit prices); a discount above the total is now an error; a cleared note is sent as `''`; the stock-error message matches the repository's actual text
- [x] Booking form UI, in sub-steps:
  - [x] 4a — Booking-aware product search and availability: search the available products for the booking's dates (cooling-adjusted window, past dates clamped to today, this booking excluded on edit); after a date change, refresh the cart lines' stock and list the lines no longer available (`SaveBookingScheduleController.availabilityWindow`, `OrderProductSearchCubit.setWindow` / `availabilityOf`, `OrderProductCartController.applyAvailability`). The UI (calling these on date changes, the unavailable-products dialog) comes with 4b
  - [x] 4b — Left panel: dates section (pickup/return dates and times, cooling, booked date link) and the products table's Days column with the +/- extra days (`SaveBookingLeftPanel`, `SaveBookingScheduleSection`, `SaveBookingTimeField`, `SaveBookingUnavailableProductsDialog`; shared `OrderPickerField` under the date/time fields, `OrderRentalDays` for the table's day-multiplied totals, implemented by the schedule). Shown on screen with 4f
    - Same triggers as the old screens (`BookingProductLoader`): every change to the pickup/return date or time, the cooling days or the cooling mode → `setWindow(schedule.availabilityWindow)` + cart re-check (`availabilityOf` → `applyAvailability`); on edit, also once when the screen opens
    - The unavailable-products dialog shows the real pickup/return dates, not the availability window
    - The booked date link (create only) opens a picker; it has no clear — the ✕ is on the old-booking tab's "Booked date (optional)" field (Phase 5)
    - Days in the schedule card, not the products table (changed from the old screens, which repeated them on every row): "Days" after the cooling period shows the booking's rental days; on create − / + (or ↑ / ↓ while focused) change the days added by hand, − stops at none, "(+N added)" shows them; on edit the count only. Each line's total is still multiplied by the days for services rented by date. Keys: cooling period → Enter → days → Enter → product search (edit: cooling → search)
    - A date change makes no product-list call by itself: the search drops results for the old dates and searches again when it's next opened (the old screens reloaded the list on every change); the cart check skips an empty cart
    - Deliberate changes from the old screens: an empty time shows `--:--` on edit too (the old edit showed nothing); dates show in the app's UI format; the table reads the active row control from focus, so Tab works like the arrows; the cart re-check sends only the dates, the booking id and the cart's variant ids (the old one also sent the service filter, which could flag lines from other services as unavailable) and reads every page; text search on edit also excludes the booking itself (the old edit search did not send `booking_id`)
  - [x] 4c — Right panel, step 1 "Client details": client name search, phones, place, WhatsApp, documents, staff, notes, summary preview, Continue (`SaveBookingForm` with the two steps, `SaveBookingFirstStep`, `SaveBookingDocumentsField`, `SaveBookingSummary` on the shared `OrderSummaryFooter` (+ `paid` row), shared `OrderClientNameField` with a screen-scoped `ClientCubit`; `form.validateFirstStep()`, `paidAmount`, `balance`)
    - Continue checks only the first step's fields: client name and phone, staff. The products are checked on Confirm (changed from the old screens, which also checked them on Continue)
    - Changed from the old screens: no running-km field here (it's per line, in the customization view, 4e); the WhatsApp option is in step 2's "Other details" on create and edit; documents skip the image compression the old section only ran off the web
  - [x] 4d — Right panel, step 2 "Payment": purchase type, locations / product count, advance, security, discount (amount / %), additional charges, tax switch, summary + Confirm (`SaveBookingSecondStep`, `SaveBookingAddChargeDialog`; `OrderSplitPaymentFields` gained `amountSuffix` / `singleAccountLabel` / `showAccounts`, `OrderFormWidgets.label` an `optional` marker)
    - As the old screens: edit has no advance and no tax switch; security's account and paid date show only while it's paid (the date only when there's a choice); "Save Change" on edit, "Confirm Booking" on create
    - From mobile: a deposit that was partly refunded/deducted can't be unticked as paid (`isPaidLocked`)
  - [x] 4e — Customization view: people's measurements and per-line running km (`cart.setRunningKilometers`, replacing the old single field); fit measurements to quantity before saving (old `SelectedMeasurementsFit`) (`SaveBookingCustomizationView` + `SaveBookingCustomizationEditor`, rules in `SaveBookingCustomizationController`, `SaveBookingMeasurementField` copied from `MeasurementFieldFormState`; `cart.fitMeasurementsToQuantity()`)
    - As the old screen: "Add customization (Optional)" / "Edit customization" above Confirm in the second step opens it over the products (slides in); the line list (Add / Edit / Active), Save, Save & Next (back after the last); one-unit lines edit their one set directly, others a people list (one person per unit, unique names); gender filter; custom measurements; leaving or switching lines with unsaved edits asks first
    - Changed: vehicles are in the list too, with their running km (mobile's "More Details"), instead of the old single field for the whole booking; a long status ("1200 Km") shrinks in the 350 px list
  - [x] 4f — Shell: booking tab on create, booking edit entry, save handling through the shared `OrderSaveState`
    - [x] Done early, to see the UI while building it: the Booking tab of New Order (v2) and a temporary "Edit (v2)" button on booking details open `SaveOrderScreen` with the booking form; the product search cubit is created per form (its type and the edited booking's id)
    - [x] The screen holds one `OrderFormController? _form` and one `OrderSaveCubit? _save`, made and closed together in `_startForm` (sales → `SaveSalesFormCubit`, booking → `SaveBookingFormCubit`); `_body()` matches the pair, so each body gets its typed form and cubit
    - [x] Booking Confirm: `validate()` → `buildCreate()` / `buildUpdate()` ("Nothing to change" when `null`) → `create` / `update`; `_onSaveState` (was `_onSalesSaveState`) handles any type: loading overlay, failure snackbar, "<Sale/Booking> updated" + close on edit, `OrderCreatedDialog` + reset on create
    - [x] Fit measurements to quantity before Confirm and when opening the customization (old `SelectedMeasurementsFit`); a snackbar says who was removed
- [x] Open items found while building the UI:
  - [x] Returned (read-only) rows in the products table on edit: `OrderProductRules.isReturned`; the cart refuses quantity/price changes and removal (`returnedError`); the table shows quantity and price as text and a ✓ (tooltip) instead of ✕, as the old table did, and the arrows skip the row
  - [x] Enter-key chain to Continue / Confirm, as the old create screen: step 1 staff → name → phone → phone 2 → place → notes → Continue (picking a client skips to the place, or to the notes when it has one); step 2 opens on the advance (edit: security) → its bank/UPI part while shown → security → discount → Confirm. Each step owns its focus nodes; the shared fields take `focusNode` / `nextFocusNode`, `OrderSummaryFooter` a `confirmFocusNode` (Enter presses it; purple border while focused, as the old buttons)
    - Notes: with a next field, Enter moves on instead of adding a line (as the old notes field)
- [x] QA: create with documents — `details` now goes as `details[key]` multipart fields (the old create sent the model's text); confirm the backend reads them
- [x] Switch entry points: the sidebar's New Order and the Edit buttons on booking and sale details open `SaveOrderScreen`; the temporary "Edit (v2)" buttons are removed (QA done)

### Phase 5 — Old Booking (create only) ✅

- [x] `OldBookingCreateEntity` + `OldBookingCreateRequestModel` + `createOldBooking` / `CreateOldBookingUseCase` (returns the new id, for `OrderCreatedDialog`; the old `createOldBooking` stays for the old screen); parity test against the old old-booking JSON. Reuses `BookingScheduleEntity` (dates only) and `BookingVariantEntity`. Paid in full: `advance_amount` = lines − discount + typed tax, into `account_id`; always `returned` / `completed`
  - Changed from the old screen: a discount or tax of 0 is left out (the old one sent a typed `0`)
- [x] `SaveOldBookingFormController` (`OrderTaxRules.none`; typed `taxAmount`; account; snapshot `SaveOldBookingFormValues`) and `SaveOldBookingFormCubit`, with form tests. Reuses `SaveBookingScheduleController.oldBooking()` (2015 → today, a return may be the pickup day, no times or cooling; extra days and the booked date as on create; `clearBookedDate` for the ✕), and the schedule's `lineTotal` / `variantOf`, now shared with booking
  - As the old screen: client name required, phone and staff optional, an account required; pickup can't be before the booked date
  - Changed: a discount above the products is an error; a typed but unpicked staff name is an error on every form (`OrderStaffSectionController`), as the old screens' "Select a staff from the list"
- [x] Old-booking form UI (`SaveOldBookingForm`) + shell wiring: the Old Booking tab of New Order (v2) opens it; Save → `validate()` → `buildCreate()` → `create`, then the shared `OrderCreatedDialog` + reset
  - Dates: `SaveBookingScheduleSection` in its old-booking layout — "Booked date (optional)" (placeholder, ✕ via `OrderPickerField.onClear`), pickup, return, days; no times or cooling. Products: the shared `OrderProductsPanel` with the days
  - Right panel in the shared four blocks (as sales): staff; client details; payment details (discount, typed tax, account); other details (notes). Enter: staff → name → phone → phone 2 → place → discount → tax → notes → "Save Old Booking"
  - Changed: the total is the shared `OrderSummaryFooter` (expandable to product total / discount / tax) instead of a plain amount; the days moved to the dates card (as for booking); staff's label shows "(Optional)" wherever staff isn't required (also sales edit of a sale without staff)
  - The shell's confirm handlers share one `_isValid` step; every type has a form now, so `_form` / `_save` are no longer nullable
- [x] QA: old booking against the old tab

### Phase 6 — Cleanup (after everything is verified) ✅

- [x] Point every entry point to the new screen; remove the temporary "New Order (v2)" sidebar entry and "Edit (v2)" buttons (done early, before Phase 6)
- [x] Delete old presentation: `booking/presentation/new_booking/`, `booking/presentation/edit_new_booking/`, `sales/presentation/edit_sales/`, and `booking/presentation/common/` parts only the old screens use
  - Also removed with them: `SaveSalesCubit`, `PaymentCalculator`, `SelectProductBloc` and `SelectedProductsCubit` (and their unused providers in `my_app.dart`), `select_product_dialog`, the old split-payment helpers and booking form widgets
- [x] Delete old helpers: `BookingFormMixin`, `BookingFormControllers`, `BookingRequestBuilder`, `booking_form_validator`, `booking_validation_helper`
- [x] Delete old data/domain: `updateBookingPartial` (Map) + use case, `BookingRequestEntity`/`Model`, booking's duplicate `createSale` + `CreateSaleBookingUseCase`, unused `RequestSalesModel`
  - Also: `AddBookingUseCase` / `addBooking`, `UpdateBookingUseCase` / `updateBooking`, `CreateOldBookingUseCase` / `createOldBooking`. `BookingPaymentRequestModel` moved to its own `booking_payment_request_model/` folder
  - The create / old-booking parity tests now compare against the old screens' JSON, captured before `BookingRequestModel` was deleted
- [x] Remove `utils/phone_number_utils.dart`; switch `ClientModel` and the sales datasource to plain E.164
  - `ClientModel` reads `phone_*_e164` as is (raw `phone_*` only as a text fallback); the booking details customer section dials the client's stored E.164 instead of re-deriving it
- [x] Remove `customWork` from `BookingType` / `BookingTabType`
  - Both enums were only used by the old helpers behind the unused `SelectedProductsCubit`, so they were deleted with it (`OrderType` has no `customWork`). The ledger's `customWork` (`tailor_order`) is an API value and stays
- [x] Resolve every `// TODO(order-refactor)`
  - `calculateRentalDays`, `updateBookingPartial`, `AdditionalChargeRequestModel` done; the `OrderTaxRules` and `CoolingPeriodDatesX` moves are now in `docs/future_refactors.md`
- [x] Rename new files/classes where needed
  - `updateBookingFields` / `UpdateBookingFieldsUseCase` → `updateBooking` / `UpdateBookingUseCase`; `recordOldBooking` / `RecordOldBookingUseCase` → `createOldBooking` / `CreateOldBookingUseCase` (the names were taken by the old path). The order feature had no clash names left
- [x] ~~Move to `bookie_buddy_shared`: discard mixins (add `changedOrNull` to mobile's copy), `ClockTimeEntity`, `CoolingPeriodDatesX`, `OrderSplitPaymentController`, `OrderTaxRules`~~ — not needed now (mobile uses none of them); listed in `docs/future_refactors.md` to move when mobile needs them
- [x] Shared package (3.3.0): split `AdditionalChargesEntity` (response) and a new `AdditionalChargeRequestEntity` (non-null name/amount); build `AdditionalChargeRequestModel` from it
- [x] Update `CLAUDE.md` (order feature, form/section/discard pattern; drop the stale "Known Violations" entry)
