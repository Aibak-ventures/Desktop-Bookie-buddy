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
   - Booking edit uses a new `BookingUpdateEntity` + `BookingUpdateRequestModel` (`includeIfNull: false`). `updateBookingPartial` takes the entity, not a `Map`.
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
- [ ] Payload tests for the rules above → written in Phase 1 against the new entities/models (the old builders are private `State` extensions and can't be unit-tested)

### Phase 1 — Typed edit payload

- [ ] `BookingUpdateEntity` + `BookingUpdateRequestModel`
- [ ] `updateBookingPartial` takes the entity
- [ ] Fix `SalesRequestModel` built in presentation

### Phase 2 — Shared sections

- [ ] Client, ProductCart, Payment, DateRange, OtherDetails controllers + widgets
- [ ] Unit tests for each

### Phase 3 — Sales (create + edit)

- [ ] Values, controller, cubit, form
- [ ] `SaveOrderScreen` shell with discard
- [ ] Switch entry points + QA

### Phase 4 — Booking (create + edit)

- [ ] Values, controller (with update diff), cubit, form
- [ ] Switch entry points + QA

### Phase 5 — Old Booking (create only)

- [ ] Values, controller, cubit, form + QA

### Phase 6 — Cleanup (after everything is verified)

- [ ] Point every entry point (create buttons, booking details edit, sales details edit) to the new screen
- [ ] Delete old presentation: `booking/presentation/new_booking/`, `booking/presentation/edit_new_booking/`, `sales/presentation/edit_sales/`
- [ ] Delete old helpers: `BookingFormMixin`, `BookingFormControllers`, `BookingRequestBuilder`, `booking_form_validator`, `booking_validation_helper`, and anything left in `booking/presentation/common/` used only by the old screens
- [ ] Resolve every `// TODO(order-refactor)` (commented-out call sites)
- [ ] Remove old data/domain methods that nothing uses anymore (e.g. the `Map`-based `updateBookingPartial`)
- [ ] Remove `customWork` from `BookingType` / `BookingTabType`
- [ ] Rename new files/classes where needed
- [ ] Move discard mixins (+ anything else ported) to `bookie_buddy_shared`; switch mobile + desktop imports
- [ ] Update `CLAUDE.md` with the `order` feature and the form/section/discard pattern
