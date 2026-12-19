# Products App

A Flutter app built for the Product Listing, Local Storage, and Deep Linking assessment. It fetches paginated products from the DummyJSON API, caches them locally with Hive, and supports shareable `myapp://product/<id>` deep links that read strictly from local storage.

## Getting Started

Make sure you have Flutter installed, then run:

```bash
flutter pub get
dart run build_runner build
flutter run
```

## How the Project Is Structured

I organized the codebase following Clean Architecture so the business rules stay independent of Hive, Dio, and Flutter widgets:

- **`lib/core/`** — Shared setup across the app: `DioClient` for API calls, typed `Failures` for error handling, `GetIt` dependency injection (`injection.dart`), and `GoRouter` (`app_router.dart`).
- **`lib/features/products/domain/`** — Pure Dart `Product` entity, `ProductRepository` contract, and single-purpose use cases (`WatchProducts`, `FetchProducts`, `GetLocalProductById`).
- **`lib/features/products/data/`** — Freezed/JSON models (`ProductModel`, `ProductResponseModel`), entity mapper, `ProductRemoteDataSource` (Dio), `ProductLocalDataSource` (Hive), and `ProductRepositoryImpl`.
- **`lib/features/products/presentation/`** — `ProductListBloc`, `ProductDetailCubit`, and the listing and detail screens (`ProductListPage`, `ProductDetailPage`).

## Key Implementation Notes

- **Local Storage as Single Source of Truth:** When `ProductListBloc` fetches a page (`limit=10`, `skip=0, 10, ...`), it saves the results into a Hive box (`products_box`). The UI listens to `watchProducts()`, which emits existing cached items immediately and re-emits whenever `box.watch()` detects a write.
- **State Management & Models:** `ProductListBloc` handles initial load, infinite-scroll pagination, pull-to-refresh, and empty/error states. All DTOs and BLoC states/events use `@freezed` for value equality and immutability.
- **UI & Media:** Clean card-based listing and a detail screen with a swipeable image gallery, circular loading indicators (for screens, pagination, and network images), and a share button (`share_plus`) that shares `myapp://product/<id>`.
- **Deep Linking (`myapp://product/<id>`):**
  - Configured in `android/app/src/main/AndroidManifest.xml` and `ios/Runner/Info.plist`, and routed through `GoRouter` so cold starts, background resumes, and foreground links all work.
  - Opening a deep link queries Hive only—no network call is made. If the product hasn't been cached yet, the screen shows `"Product not found in local storage."`.

## Testing Deep Links

With an emulator or USB-connected device running:

- **Android:**
  ```bash
  adb shell am start -a android.intent.action.VIEW -d "myapp://product/1"
  ```
- **iOS Simulator:**
  ```bash
  xcrun simctl openurl booted "myapp://product/1"
  ```
