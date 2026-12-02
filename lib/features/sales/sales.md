# Sales Feature

Manages direct (non-booking) sales transactions — viewing, deletion, invoice generation, and the data/domain layers for creating and editing them. The create/edit **screen** lives in the `order` feature (`SaveSalesFormCubit` in `lib/features/order/presentation/save_order/sales/`).

---

## Responsibilities

- List sales with search and date-range filtering
- View full sale details (products, payment, client, staff)
- Create and edit sales (use cases; the form is in the `order` feature)
- Delete sales
- Download sale invoices as PDF or send via WhatsApp

---

## Directory Structure

```text
sales/
├── data/
│   ├── datasources/
│   │   └── sales_remote_datasource.dart         # All sales API calls
│   ├── models/
│   │   ├── sale_model/                           # List-view sale (handles staff_color typo in API)
│   │   ├── sale_details_model/                   # Full sale; nested ProductSaleInfoModel
│   │   └── sales_request_model/                  # Write model; fromEntity() factory
│   └── repositories/
│       └── sales_repository_impl.dart
├── domain/
│   ├── entities/
│   │   ├── sale_entity/                          # List-view sale
│   │   ├── sale_details_entity/                  # Full sale; nested ProductSaleInfoEntity
│   │   └── sales_request_entity/                 # Write entity (built by the order form)
│   ├── repositories/
│   │   └── i_sales_repository.dart
│   └── usecases/
│       ├── get_sales_usecase.dart
│       ├── get_sale_details_usecase.dart
│       ├── create_sale_usecase.dart
│       ├── update_sale_usecase.dart
│       ├── delete_sale_usecase.dart
│       ├── get_sale_invoice_pdf_usecase.dart
│       └── send_sale_invoice_usecase.dart
└── presentation/
    ├── common/bloc/
    │   └── all_sales_bloc/                       # Paginated sales list
    └── sales_details/
        ├── bloc/
        │   └── sales_details_bloc/               # Single sale + delete
        └── widgets/                              # Drawer, sections, invoice actions
```

---

## Key Flows

### View Sales List

```text
AllSalesScreen
  → AllSalesBloc.loadSales(page, search?, fromDate?, toDate?)
    → GetSalesUseCase → GET /api/v4/sales/sales/
  → Emits loaded(sales[], nextPageUrl, ...)
```

### Create / Edit Sale

```text
SaveSalesFormCubit (order feature)
  → the form validates and builds a SalesRequestEntity (edit: only changed fields)
  → CreateSaleUseCase  → POST /api/v4/sales/sales/
  → UpdateSaleUseCase  → PATCH /api/v4/sales/sales/update-sale/{id}/
```

### Download / Send Invoice

```text
GetSaleInvoicePdfUseCase.call(saleId)   → GET /api/v3/sales/sales/send-invoice/{id}/    # returns bytes
SendSaleInvoiceUseCase.call(saleId, sendWhatsApp: true)
  → GET /api/v3/sales/sales/send-invoice/{id}/?send_whatsapp=true
```

---

## State Management

### `AllSalesBloc`

| Event | Description | Resulting State |
| --- | --- | --- |
| `loadSales` | Initial or filtered load | `loading` → `loaded` or `error` |
| `loadMoreSales` | Scroll pagination (throttled) | `loaded` with `isPaginating: true` → merged `loaded` |

### `SalesDetailsBloc`

| Event | Description | Resulting State |
| --- | --- | --- |
| `fetchSaleDetails` | Load single sale | `loading` → `loaded` or `error` |
| `deleteSale` | Delete sale | `success(didPop: true)` |

---|---|
| `openDrawer(saleId)` | Opens drawer for given sale ID |
| `closeDrawer()` | Closes drawer |
| `toggleDrawer(saleId?)` | Toggle open/closed |

---

## Entities

| Entity | Key notes |
| --- | --- |
| `SaleEntity` | List view; `clientPhone` is `dynamic` — can be int or string from API |
| `SaleDetailsEntity` | Full details; nested `ProductSaleInfoEntity` list |
| `SalesRequestEntity` | Holds `List<ProductSelectedEntity>` from product feature |

---

## API Endpoints

| Method | Endpoint | Operation |
| --- | --- | --- |
| GET | `/api/v4/sales/sales/` | Paginated sales list; query: `page`, `search`, `from`, `to` |
| GET | `/api/v4/sales/sales/{id}/` | Get sale details |
| POST | `/api/v4/sales/sales/` | Create sale |
| PATCH | `/api/v4/sales/sales/update-sale/{id}/` | Update sale |
| DELETE | `/api/v4/sales/sales/{id}/` | Delete sale |
| GET | `/api/v3/sales/sales/send-invoice/{id}/` | Download PDF (bytes) |
| GET | `/api/v3/sales/sales/send-invoice/{id}/?send_whatsapp=true` | Send to WhatsApp |

---

## Dependencies

| Dependency | Source |
| --- | --- |
| `order` feature | Create/edit screen for sales |
| `StaffSearchCubit` | `staff` feature — staff assignment |
| `ClientCubit` | `client` feature — client lookup |
| `DioClient.dio` | `lib/utils/network/` |
| `safeApiCall` | `lib/utils/safe_api_call.dart` |

---

## Gotchas

- **`clientPhone` is `dynamic`** — the API returns it as an integer in some versions and a string in others. `SaleModel` accepts `dynamic` and `SaleEntity` stores it as `dynamic`. Guard against this when displaying.
- **`staff_col lor` typo in API** — `SaleModel.fromJson()` has a custom override to handle a literal typo in the API response key (`staff_col lor` → `staff_color`).
- **Invoice endpoint is v3** — unlike most sales endpoints which are v4, the invoice download/send endpoint is still on v3.
