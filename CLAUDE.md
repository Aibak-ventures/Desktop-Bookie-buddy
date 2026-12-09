# CLAUDE.md — Bookie Buddy

> Project context for AI assistants. Keep this up to date as the migration progresses.

---

## What is this project?

**Bookie Buddy** is a Flutter web application for business management — bookings, sales, products, clients, staff, financials, and ledger. Package name: `bookie_buddy_web`.

Flutter version is managed via **fvm** (Flutter Version Manager). The pinned version is in `.fvmrc` / `.fvm/fvm_config.json`. Always use `fvm flutter` instead of `flutter` when running commands.

---

## Current State: Clean Architecture (Complete)

All 9 features are fully migrated to Clean Architecture with entity/model separation. All new features must follow the established pattern.

---

## Material / Cupertino

Import `package:material_ui/material_ui.dart` and `package:cupertino_ui/cupertino_ui.dart`, never `package:flutter/material.dart` or `package:flutter/cupertino.dart` (including in `bookie_buddy_shared`). Mixing them yields incompatible duplicate types (`TimeOfDay`, `InputDecoration`).

## Web interop

Use `package:web` + `dart:js_interop` only — never `dart:html`, `dart:js`, `dart:js_util` or `package:js` (they block Wasm builds). Conditional imports key on `dart.library.js_interop`, not `dart.library.html` (the latter is false under Wasm and silently selects the stub).

---

## Tech Stack

| Concern | Library |
| --- | --- |
| Framework | Flutter (via fvm — see `.fvmrc`) |
| State management | `flutter_bloc` — BLoC and Cubit |
| Dependency injection | `get_it` (lazy singletons) |
| Immutable models | `freezed` + `json_serializable` |
| HTTP | `dio` |
| Routing | Flutter `Navigator` (imperative) — `go_router` planned for future |
| Local storage | `shared_preferences`, `flutter_secure_storage` |

---

## Architecture: Clean Architecture Pattern

Every migrated feature has exactly three layers:

```text
features/<feature>/
├── data/
│   ├── datasources/         # API calls only — no business logic
│   ├── models/              # JSON-aware Freezed classes; live only in data layer
│   └── repositories/        # Implements domain interface; converts models → entities
├── domain/
│   ├── entities/            # Pure Dart, Freezed, no JSON, no Flutter imports
│   ├── repositories/        # Abstract interface (I<Name>Repository)
│   └── usecases/            # One use case per file, single public call()
└── presentation/
    ├── bloc/ or cubit/      # BLoC/Cubit per screen or logical group
    ├── pages/               # Full-screen Scaffold widgets
    ├── widgets/             # Feature-scoped reusable components
    └── common/
        └── models/          # UI-only state/form classes (e.g., MeasurementFieldFormState)
```

---

## Entity / Model Separation

This is the most important architectural rule. Every data type has two representations:

| Aspect | Entity (`domain/entities/`) | Model (`data/models/`) |
| --- | --- | --- |
| Purpose | Business data used across domain + presentation | JSON serialization for API I/O |
| JSON | ❌ No `.fromJson()`, no `@JsonKey` | ✅ `.fromJson()`, `@JsonKey`, custom converters |
| Business logic | ✅ Computed getters, helpers | ❌ API mapping only |
| Freezed | ✅ `@freezed` | ✅ `@freezed` |
| Flutter imports | ❌ Never | ❌ Never |
| Layer usage | Domain, use cases, repository interfaces, presentation | Data layer only (datasources, repository impl) |
| Conversion | — | `extension XModelMapper { XEntity toEntity() }` |

### Conversion pattern

**Model → Entity (GET):** API JSON → `XModel.fromJson()` → `.toEntity()` → domain/presentation
**Entity → Model (POST/PUT):** Build `XEntity` in presentation → `XModel.fromEntity(entity)` → `.toJson()` → API

```dart
// Model with JSON mapping
@freezed
abstract class SaleModel with _$SaleModel {
  const factory SaleModel({
    required int id,
    @JsonKey(name: 'client_phone') String? clientPhone,
  }) = _SaleModel;

  factory SaleModel.fromJson(Map<String, dynamic> json) =>
      _$SaleModelFromJson(json);
}

extension SaleModelMapper on SaleModel {
  SaleEntity toEntity() => SaleEntity(id: id, clientPhone: clientPhone);
}

// Entity — clean, no JSON concerns
@freezed
abstract class SaleEntity with _$SaleEntity {
  const factory SaleEntity({
    required int id,
    String? clientPhone,
  }) = _SaleEntity;
}
```

### Request model pattern

For write operations, models include a `fromEntity()` factory:

```dart
@freezed
abstract class SalesRequestModel with _$SalesRequestModel {
  @JsonSerializable(includeIfNull: false)
  const factory SalesRequestModel({
    @JsonKey(name: 'staff_id') int? staffId,
    @JsonKey(name: 'client_phone') String? clientPhone,
  }) = _SalesRequestModel;

  factory SalesRequestModel.fromJson(Map<String, dynamic> json) =>
      _$SalesRequestModelFromJson(json);

  factory SalesRequestModel.fromEntity(SalesRequestEntity entity) =>
      SalesRequestModel(staffId: entity.staffId, clientPhone: entity.clientPhone);
}
```

Presentation constructs the **entity**; the repository impl calls `fromEntity()` to build the model before sending to the API.

---

## Layer Rules

- **Datasource** — only Dio calls; no business logic; returns raw models
- **Repository impl** — calls datasource, maps models → entities via `toEntity()`, wraps errors via `safeApiCall`; throws on failure
- **Domain interface** — abstract class; uses entities only; no model types
- **Use case** — `class XUseCase { Future<T> call(...) }`, no state
- **BLoC/Cubit** — calls use cases via `getIt.get()`; works with entities; never touches repository or datasource directly
- **Entities** — `@freezed`, pure Dart; may have computed getters (e.g., `String get fullName`); never contain Flutter imports or UI concerns
- **Presentation models** — classes that hold UI/form state (e.g., `MeasurementFieldFormState`) belong in `presentation/common/models/`, not in `domain/entities/`; they may import Flutter and have `TextEditingController` or similar fields
- **Models** — `@freezed` with `json_serializable`; generated files (`*.freezed.dart`, `*.g.dart`) never edited manually

---

## Naming Conventions

| Thing | Convention | Example |
| --- | --- | --- |
| Files | `snake_case.dart` | `add_booking_bloc.dart` |
| Entity | `PascalCaseEntity` | `BookingEntity` |
| Model | `PascalCaseModel` | `BookingModel` |
| BLoC | `PascalCaseBloc` | `AddBookingBloc` |
| Cubit | `PascalCaseCubit` | `AllShopSummaryCubit` |
| Use case | `PascalCaseUseCase` | `GetBookingUseCase` |
| Datasource | `PascalCaseRemoteDatasource` | `BookingRemoteDatasource` |
| Repo interface | `IPascalCaseRepository` | `IBookingRepository` |
| Repo impl | `PascalCaseRepositoryImpl` | `BookingRepositoryImpl` |
| Screen | `PascalCaseScreen` | `BookingDetailsScreen` |
| Freezed state variants | private prefixed | `_Initial`, `_Loading`, `_Loaded`, `_Error` |

---

## Core Directory

Shared infrastructure in `lib/core/`:

- `di/` — centralized GetIt registration
- `app/` — app-level widgets (e.g., bottom bar, shop switcher)
- `config/` — logger configuration
- `common/entities/` — shared entities: `UserEntity`, `UserShopEntity`, `ShopSettingsEntity`
- `common/models/` — shared models: `UserModel`, `PaginationModel`, API response wrappers
- `common/usecases/` — shared use cases (e.g., `LaunchEmailSupportUseCase`)
- `common/widgets/` — shared UI components
- `constants/enums/` — shared enums (`BookingStatus`, `PaymentMethod`, etc.)
- `constants/endpoints/` — API endpoint constants
- `session/` — token refresh manager, secure action auth, session storage
- `theme/` — colors, typography, app theme (includes `theme/widgets/`)

---

## Utils Directory

Shared utilities in `lib/utils/`:

- `network/dio_client/` — Dio setup (`DioConfig`) and auth interceptor; this is where `DioClient.dio` comes from
- `error/` — `AppException` (product) and `PrinterException`; HTTP errors are turned into messages by `safeApiCall`, so datasources don't check status codes themselves
- `extensions/` — Dart/Flutter extensions (string, date, list, context, widget, etc.)
- `safe_api_call.dart` — wraps datasource calls; used in every repository impl. Non-2xx JSON responses come back as normal responses (see `AuthInterceptor.validateStatus`), so the repository checks `response.status.isSuccess`
- `shared_preference_helper.dart` — SharedPreferences wrapper
- `responsive_*.dart` — responsive layout helpers and mixins
- `app_date_utils.dart`, `app_input_validators.dart`, `debouncer.dart` — general-purpose utilities
- `download_file*.dart`, `open_pdf_in_new_tab*.dart`, `share_file.dart` — platform-specific file/PDF helpers (web + stub implementations)

---

## Dependency Injection

**Entry point:** `lib/core/di/app_dependencies.dart`
**Feature files:** `lib/core/di/features/<feature>_dependencies.dart`
**Container:** `GetIt.instance` (global `getIt`, declared in `app_dependencies.dart`)
**Pattern:** lazy singletons, interface-bound where applicable

Each feature has a dedicated class with a static `register()` method. All classes reference the global `getIt` directly — no helpers are passed around.

```dart
// lib/core/di/features/booking_dependencies.dart
class BookingDependencies {
  static void register() {
    getIt.registerLazySingleton(() => BookingRemoteDatasource(dio: DioClient.dio));
    getIt.registerLazySingleton<IBookingRepository>(() => BookingRepositoryImpl(getIt()));
    getIt.registerLazySingleton(() => GetBookingUseCase(getIt<IBookingRepository>()));
    // ...
  }
}
```

`app_dependencies.dart` owns `getIt`, `_registerCommon`, and orchestrates all features:

```dart
static void _registerFeatures(SharedPreferences prefs) {
  _registerCommon(prefs);
  BookingDependencies.register();
  ShopDependencies.register();
  // ...
}
```

When adding a new feature, create `lib/core/di/features/<feature>_dependencies.dart` with a `XDependencies` class and call `XDependencies.register()` from `_registerFeatures()`.

---

## Order Forms (`features/order/`)

Create/edit for bookings, sales and old bookings is one screen, `SaveOrderScreen`. It shows type tabs on create and one form directly on edit. Booking and sales use one form for both create and edit; old booking is create only. Build any new large form the same way:

- **Sections, not a mixin** — each part of the form (client, staff, products, schedule, payment…) is a small controller implementing `OrderFormSection<V>`. It exposes `values` (an existing entity or a list of them, not a new wrapper), `validate()` (its own rules only), `prefill(...)` (edit) and `dispose()`.
- **Form controller** — extends `OrderFormController<V>`. It composes only the sections it needs, holds cross-section rules in its own `validate()`, and snapshots everything into one freezed `…FormValues`. It then builds the domain entity: a full create entity, or an update entity with only what changed (`changedOrNull`).
- **Saving** — a per-form cubit extending `OrderSaveCubit` (saving / saved(id) / failure, saves once) calls the `booking` / `sales` use cases. Presentation never builds a model.
- **Discard** — the form controller mixes in `DirtySnapshotMixin` (compares the current `…FormValues` to the snapshot taken after prefill/reset), and the screen uses `DiscardOnPopMixin`. Switching tabs while dirty asks before resetting.
- **Naming** — `Save…` for a piece of one form (`SaveBookingScheduleController`), `Order…` for one shared by several (`OrderClientSectionController`).
- **Owns its presentation** — UI pieces from other features are copied into `order/` rather than imported.

Details and per-type payload rules: `docs/order_refactor_plan.md`.

---

## Routing

Navigation uses Flutter's built-in `Navigator` (imperative push/pop). There is no `go_router` in active use — a few remnants exist in older files but should not be followed.

`go_router` is planned as a future migration; do not introduce it in new code until that migration is underway.

---

## Migration Status

### ✅ Migrated (Clean Architecture + Entity/Model Separation)

`auth`, `booking`, `client`, `dashboard`, `product`, `sales`, `shop`, `splash`, `staff`

### Presentation-only features

- **`order`** — the shared add/edit form for bookings and sales (`presentation/save_order/`) and the All Orders list screen with its bookings and sales tables (`presentation/all_orders/`). It has no data or domain layer of its own; it calls the `booking` and `sales` use cases.

When working on a feature, see `booking` or `shop` as the reference implementation.

---

## Code Generation

Run after modifying any `@freezed` or `@JsonSerializable` class:

```bash
dart run build_runner build --delete-conflicting-outputs
```

Never manually edit `*.freezed.dart` or `*.g.dart` files.

---

## Branch Strategy

- `main` — production
- Feature branches: `<name>/feature/<description>` or `<name>/fix/<description>`
- Commit format: `type(scope): message` (conventional commits)
  - e.g. `refactor(booking): migrate to clean architecture`
  - e.g. `feat(ledger): add export PDF use case`
