# Base MVVM + Riverpod (Compass App Architecture)

Base project Flutter yang mengikuti rekomendasi arsitektur resmi Flutter ([Compass App](https://github.com/flutter/samples/tree/main/compass_app)), dengan **Riverpod 3** dan **Riverpod Generator** (`@riverpod`) untuk state management & dependency injection.

## Struktur Folder

```text
lib/
├── config/                  # Provider overrides per flavor (development & staging)
├── data/                    # Data layer (dikelompokkan berdasarkan tipe)
│   ├── model/               # API DTO models (JSON serialization)
│   ├── repositories/        # Single source of truth (interface + local/remote impl)
│   └── services/            # Local data service, API client, preferences
├── domain/                  # Domain layer
│   ├── models/              # Immutable domain entities (User, Item)
│   └── use_cases/           # Opsional: business logic lintas repository/viewmodel
├── routing/                 # GoRouter + auth redirect guard (@Riverpod)
├── ui/                      # UI layer (dikelompokkan berdasarkan fitur)
│   ├── core/                # Shared themes (colors, dimens, theme) & reusable widgets
│   ├── auth/                # Login feature (view_models + widgets)
│   ├── home/                # Home feature (view_models + widgets)
│   └── detail/              # Detail feature (family ViewModel + widgets)
├── utils/                   # Sealed Result<T> & logging setup
├── app.dart                 # Root MaterialApp.router
├── main.dart                # Default entrypoint (delegates to development)
├── main_development.dart    # Local/offline flavor
└── main_staging.dart        # Remote/staging flavor
```

## Menjalankan Code Generation (Riverpod Generator)

Setiap kali menambah atau mengubah anotasi `@riverpod` / `@Riverpod`, jalankan:

```bash
dart run build_runner build --delete-conflicting-outputs
```

Untuk mode watch saat development:

```bash
dart run build_runner watch --delete-conflicting-outputs
```

## Menjalankan Aplikasi

```bash
# Development (local data, offline)
flutter run -t lib/main_development.dart

# Staging (remote ApiClient)
flutter run -t lib/main_staging.dart
```

## Verifikasi

```bash
dart run build_runner build --delete-conflicting-outputs
flutter analyze
flutter test
```
