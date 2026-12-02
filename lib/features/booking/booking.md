# Booking Feature

The largest feature in the app. Manages the full lifecycle of bookings — status tracking, payments, refunds, invoices, and the data/domain layers for creating and editing them. The create/edit **screens** live in the `order` feature (`lib/features/order/presentation/save_order/`), which calls this feature's use cases.

---

## Responsibilities

- Create, edit, delete, and cancel bookings and sales
- Track delivery status (pending, returned, cancelled) and payment status (paid, unpaid)
- Accept partial or full payments and issue refunds
- Support document uploads (e.g., vehicle docs) and product customizations (measurements)
- Generate and send PDF invoices via WhatsApp
- Provide a paginated desktop booking list with status-based filtering
- Support "old booking" creation for historical entries

---

## Directory Structure

```text
booking/
├── data/
│   ├── datasources/
│   │   └── booking_remote_datasource.dart       # All booking API calls
│   ├── models/
│   │   ├── booking_model/                       # List-view booking (mobile-oriented)
│   │   ├── booking_details_model/               # Full single booking details
│   │   ├── booking_create_request_model/        # Create payload (order form)
│   │   ├── booking_update_request_model/        # Partial update payload (order form)
│   │   ├── old_booking_create_request_model/    # Historical booking payload
│   │   ├── additional_charge_request_model/     # A charge inside create/update payloads
│   │   ├── booking_request_model/               # Legacy request payload (old create path)
│   │   ├── desktop_booking_model/               # Desktop list item + status counts
│   │   ├── booking_details_payment_history_model/
│   │   ├── additional_charges_model/
│   │   ├── booking_other_details_model/         # Vehicle fields (location, etc.)
│   │   ├── security_summary_model/
│   │   └── document_file_model.dart
│   └── repositories/
│       └── booking_repository_impl.dart
├── domain/
│   ├── entities/
│   │   ├── booking_entity/                      # Summary/list view
│   │   ├── booking_details_entity/              # Full details with computed getters
│   │   ├── booking_create_entity/               # Create request (built by the order form)
│   │   ├── booking_update_entity/               # Partial update (only the fields that changed)
│   │   ├── old_booking_create_entity/
│   │   ├── booking_schedule_entity/             # Dates, times, cooling period
│   │   ├── booking_variant_entity/              # A product line sent in a request
│   │   ├── booking_request_entity/              # Legacy write request (old create path)
│   │   ├── desktop_booking_item_entity/
│   │   ├── booking_other_details_entity/
│   │   ├── additional_charges_entity/
│   │   ├── booking_payment_history_entity/
│   │   ├── status_counts_entity/
│   │   ├── security_summary_entity/
│   │   ├── measurement_value_entity/
│   │   └── document_file_entity/
│   ├── repositories/
│   │   └── i_booking_repository.dart
│   └── usecases/                                # One use case per operation
└── presentation/
    ├── all_booking/
    │   ├── bloc/
    │   │   ├── all_booking_bloc/                # List with pagination + status filters
    │   │   └── booking_details_drawer_cubit/    # Drawer open/close state
    │   ├── pages/
    │   │   └── all_bookings_desktop_screen.dart
    │   └── widgets/                             # Table rows, drawer sections, status dropdowns
    ├── booking_details/
    │   ├── bloc/
    │   │   ├── booking_details_bloc/            # Single booking + all status/payment ops
    │   │   └── booking_details_payment_history_cubit/
    │   └── widgets/                             # Dialogs, buttons, history tiles
    └── common/
        ├── bloc/
        │   └── booking_selection_cubit/         # Multi-select for batch ops
        ├── booking_form/
        │   └── booking_type_enum.dart           # booking / sales / oldBooking / customWork
        ├── extensions/                          # Web-only BookingDetailsEntity getters, delivery status
        ├── helpers/                             # Payment calculator, product helpers (legacy callers)
        └── widgets/                             # Booking card, filters, layout helpers
```

---

## Key Flows

All three come from `SaveOrderScreen` in the `order` feature; each form has its own cubit (`SaveBookingFormCubit`, `SaveOldBookingFormCubit`, `SaveSalesFormCubit`). The form builds the **entity**; the repository builds the model.

### Create Booking

```text
SaveBookingFormCubit (order feature)
  → CreateBookingUseCase.call(BookingCreateEntity)
    → BookingCreateRequestModel.fromEntity(entity)
    → POST /api/v5/bookings/bookings/      # JSON, or multipart when documents are attached
```

### Edit Booking

```text
SaveBookingFormCubit (order feature, edit mode)
  → UpdateBookingFieldsUseCase.call(bookingId, BookingUpdateEntity)   # only changed fields
    → BookingUpdateRequestModel.fromEntity(update).toJson()
    → PATCH /api/v5/bookings/update-details/{id}/     # FormData, with new/removed documents
```

### Record Old Booking

```text
SaveOldBookingFormCubit (order feature)
  → RecordOldBookingUseCase.call(OldBookingCreateEntity)
    → POST /api/v5/bookings/bookings/old-bookings/
```

Sales are created and edited through the `sales` feature's `CreateSaleUseCase` / `UpdateSaleUseCase`.

### Payment / Status Update

```text
BookingDetailsBloc
  → UpdatePaymentUseCase     → POST /api/v5/bookings/bookings/add-payment/{id}/
  → UpdateDeliveryStatusUseCase → PATCH /api/v5/bookings/update-delivery-status/{id}/
  → UpdateBookingStatusUseCase  → PATCH /api/v5/bookings/update-booking-status/{id}/
  → CancelBookingUseCase     → sets status to cancelled + optional refund
  → AddRefundUseCase         → POST /api/v5/bookings/refund/{id}/
```

### Product Search in the Order Form

```text
OrderProductSearchCubit (order feature)
  → booking:     GetAvailableProductsPaginatedUseCase    # free for the booking's dates
    → GET /api/v3/bookings/bookings/desktop-available-products/
  → sales / old: SearchAndFilterProductsUseCase
    → GET /api/v3/service/product-search/
```

---

## State Management

### `AllBookingBloc`

| Event | Description | Resulting State |
| --- | --- | --- |
| `LoadBookings` | Initial/filtered list load | `loading` → `loaded` or `error` |
| `LoadNextPageBookings` | Scroll to paginate (throttled) | `loaded` with `isPaginating: true` → merged `loaded` |
| `UpdateBooking` | Sync list item after edit | `loaded` (optimistic update) |
| `UpdateDeliveryStatus` | Change delivery status in list | `loaded` (optimistic update) |
| `DeleteBooking` | Remove from list + reload | `loaded` |
| `MarkAsCompleted` | Set returned + paid statuses | `loaded` |

### `BookingDetailsBloc`

| Event | Description | Resulting State |
| --- | --- | --- |
| `FetchBookingDetails` | Load single booking | `loading` → `loaded` or `error` |
| `UpdateDeliveryStatus` | Change delivery status | `loaded` (updated entity) → `success` |
| `UpdateBookingStatus` | Change payment status | `loaded` (updated entity) → `success` |
| `UpdatePayment` | Add payment entry | `success` |
| `CancelBooking` | Cancel + optional refund | `success(didPop: true)` |
| `DeleteBooking` | Permanently delete | `success(didPop: true, needRefresh: true)` |

---

## Entities

| Entity | Key computed getters |
| --- | --- |
| `BookingDetailsEntity` | Now from `bookie_buddy_shared` (core/) (shared with mobile — see `docs/shared-packages-plan.md` in the mobile repo). `actualPaidAmount`, `remainingSecurityBalance`, `netBalance`, `hasPartialSecurityRefund` live in `booking_details_entity_web_extensions.dart` (web-local, no mobile equivalent) |
| `StatusCountsEntity` | `Map<BookingListFilter, int>` of tab counts, keyed by the enum |

---

## API Endpoints

| Method | Endpoint | Operation |
| --- | --- | --- |
| GET | `/api/v5/bookings/bookings/` | Paginated booking list |
| POST | `/api/v5/bookings/bookings/` | Create booking |
| GET | `/api/v5/bookings/bookings/{id}/` | Get single booking |
| PATCH | `/api/v5/bookings/update-details/{id}/` | Update booking (partial or full) |
| DELETE | `/api/v3/bookings/bookings/{id}/` | Delete booking |
| GET | `/api/v5/bookings/bookings/desktop-list/` | Desktop list with status counts |
| PATCH | `/api/v5/bookings/update-booking-status/{id}/` | Update payment status |
| PATCH | `/api/v5/bookings/update-delivery-status/{id}/` | Update delivery status |
| POST | `/api/v5/bookings/bookings/add-payment/{id}/` | Add payment |
| POST | `/api/v5/bookings/refund/{id}/` | Add refund |
| GET | `/api/v3/bookings/bookings/payment-details/{id}/` | Payment history |
| POST | `/api/v5/bookings/bookings/old-bookings/` | Create historical booking |
| GET | `/api/v5/bookings/send-invoice/{id}/` | Download/send invoice PDF |
| GET | `/api/v3/bookings/bookings/desktop-available-products/` | Available products for booking form |

---

## Dependencies

| Dependency | Source |
| --- | --- |
| `order` feature | Create/edit screens for bookings, old bookings and sales |
| `ServiceBloc` | `shop` feature — service category filter |
| `StaffSearchCubit` | `staff` feature — staff assignment |
| `ClientCubit` | `client` feature — client search/selection |
| `UserCubit` | `auth` feature — premium feature checks |
| `DioClient.dio` | `lib/utils/network/` |
| `safeApiCall` | `lib/utils/safe_api_call.dart` |

---

## Gotchas

- **File uploads use FormData** — `updateBookingFields` sends multipart/form-data; nested objects use bracket notation (`other_details[end]`), but `details` goes as a JSON string (the backend only expands brackets for `client`).
- **Partial updates** — `BookingUpdateEntity` carries only the fields that changed; a `null` field is left untouched on the server. An empty `additionalCharges` list means "remove all charges".
- **Additional charges** — responses use `AdditionalChargesEntity` (nullable name/amount); requests use `AdditionalChargeRequestEntity` (from `bookie_buddy_shared`), where both are required.
- **Cooling period** — extends the `returnDate` by N days; affects available product API call dates.
