# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Project Overview

Harpy Registry is a Flutter application for auto repair shops to manage and track services performed on each client's vehicle. The app handles client registration, vehicle records, and service history. It supports multiple deployment environments (development, stage, production) with flavor-based configuration.

## Common Development Commands

### Code Generation
```bash
# Generate serializable objects (DTOs/entities)
dart run build_runner build --delete-conflicting-outputs
```

### Building
```bash
# Build APK (release)
flutter build apk --release

# Build APK with specific flavor
flutter build apk --release --flavor development -t lib/main_development.dart
flutter build appbundle --release --flavor development -t lib/main_development.dart

# Available flavors: development, stage, production
```

### Code Quality
```bash
# Analyze code for lints/warnings
flutter analyze

# Fix dart code issues
dart fix --dry-run
dart fix --apply
```

### Testing
```bash
# Run widget tests
flutter test
```

## Architecture

### Project Structure
- **lib/app/**: Routing, pages, and shared widgets
- **lib/core/**: Cross-cutting concerns shared across all layers
  - `constants/` — App-wide constants
  - `di/` — Dependency injection (global Riverpod providers wiring)
  - `errors/` — Error/failure classes
  - `logging/` — App logger setup
  - `network/` — HTTP client setup, interceptors, connectivity
  - `storage/` — Local storage abstractions (secure storage, preferences)
  - `themes/` — App themes and design tokens
  - `utils/` — Shared general utilities
- **lib/data/**: Data layer
  - `datasources/remote/` — API data sources
  - `datasources/local/` — SQLite, device info, local data sources
  - `entities/` — Raw API response models (DTOs)
  - `mappers/` — Conversion between entities and domain models
  - `repositories/` — Repository implementations

#### DTO standard (`data/entities/`)
Every DTO must follow this exact format — no exceptions:

```dart
import 'package:json_annotation/json_annotation.dart';

part '<file_name>.g.dart';

@JsonSerializable(explicitToJson: true)
class <Name>DTO {
  @JsonKey(name: 'json_field')
  Type? field;
  // ... all fields nullable with explicit @JsonKey

  <Name>DTO({this.field, ...});

  factory <Name>DTO.fromJson(Map<String, dynamic> json) =>
      _$<Name>DTOFromJson(json);

  Map<String, dynamic> toJson() => _$<Name>DTOToJson(this);
}
```

Rules:
1. All fields are **nullable** (`Type?`) — DTOs mirror raw API responses which may have missing keys
2. Every field has an explicit `@JsonKey(name: '...')` mapping the exact JSON key name
3. `@JsonSerializable(explicitToJson: true)` — required for nested DTOs to serialize correctly
4. Run `dart run build_runner build` after creating or modifying any DTO
- **lib/domain/**: Business logic layer
  - `interfaces/` — Repository and service contracts
  - `logics/` — Stateless business logic classes, grouped by feature (e.g. `Auth` with login/logout/register/getProfile)
  - `states/` — State models per feature (e.g. `AuthState`, `AuthStatus`)
  - `usecases/` — Riverpod UC providers, one file per feature (`<Name>UC`)
  - `validators/` — Business rule validation
- **lib/generated/**: Auto-generated internationalization files

### State Management
- Uses **Riverpod** with code generation (`riverpod_annotation` + `riverpod_generator`)
- **Providers live exclusively in `lib/domain/usecases/`** — exception: `AppRouter` lives in `lib/app/pages/app_router.dart` because it belongs to the app layer

#### UseCase (UC) pattern
Each feature gets one UC file:

```dart
// domain/usecases/auth/rest_auth_uc.dart
part 'rest_auth_uc.g.dart';

@Riverpod(keepAlive: true)
class RestAuthUC extends _$RestAuthUC {
  late final Auth _auth;

  @override
  Future<AuthState> build() async {
    _auth = Auth(AuthAdapter(http.Client(), _baseUrl));
    return AuthState.initial();
  }

  Future<void> login({required String email, required String password}) async {
    state = AsyncData(AuthState.loading());
    try {
      final token = await _auth.login(email: email, password: password);
      state = AsyncData(AuthState(status: AuthStatus.authenticated, authToken: token));
    } on HttpException catch (e) {
      state = AsyncData(AuthState.error('...'));
    } catch (_) {
      state = AsyncData(AuthState.error('Sin conexión.'));
    }
  }
}
```

Rules:
1. Class name: `<Feature>UC` — file: `rest_<feature>_uc.dart` + `part 'rest_<feature>_uc.g.dart'`
2. `@Riverpod(keepAlive: true)` for session-scoped state; `@riverpod` for screen-scoped
3. `build()` returns only the initial state — no side effects
4. Errors stay as `AsyncData(FeatureState.error(...))` — never `AsyncError`
5. Run `dart run build_runner build` after creating or modifying a UC

#### Logic classes (`domain/logics/`)
Stateless classes that perform business operations. Call adapters, return data or throw `HttpException`. No state management.

```dart
class Auth {
  Future<String> login({required String email, required String password}) async { ... }
  Future<void> logout(String token) async { ... }
  Future<UserProfileDTO> register({...}) async { ... }
  Future<UserProfileDTO> getProfile(String token) async { ... }
}
```

#### State models (`domain/states/`)
Each state file contains an enum `<Feature>Status` (with at minimum `initial, loading, error`) and a state class with `copyWith`, factory constructors, and boolean getters. UC state is always `AsyncValue<FeatureState>`.

### Database
- **SQLite** via `sqflite` for local data storage
- Database schema definitions in `lib/data/datasources/local/`
- Database helper class lives in `lib/data/datasources/local/`

### Routing
- **GoRouter** for navigation with nested routes
- Main router configuration in `lib/app/pages/app_router.dart`
- Authentication-aware routing with redirect logic

#### AppRouter pattern (`app/pages/app_router.dart`)
The router is an `@Riverpod(keepAlive: true)` class — same annotation as UCs — that extends its generated base and returns `GoRouter` from `build()`. This is the **only provider that lives outside `domain/usecases/`** because it belongs to the app layer.

```dart
// app/pages/app_router.dart
part 'app_router.g.dart';

@Riverpod(keepAlive: true)
class AppRouter extends _$AppRouter {
  late final ValueNotifier<AsyncValue<AuthState>> _authNotifier;

  @override
  GoRouter build() {
    _authNotifier =
        ValueNotifier<AsyncValue<AuthState>>(const AsyncValue.loading());
    // Bridge Riverpod state into GoRouter's Listenable system
    ref.listen(restAuthUCProvider, (_, next) {
      _authNotifier.value = next;
    });
    return _buildRouter();
  }

  GoRouter _buildRouter() => GoRouter(
        navigatorKey: _rootNavigatorKey,
        initialLocation: LoginPage.routeLocation,
        refreshListenable: _authNotifier,
        routes: _routes,
        redirect: _redirect,
      );
}
```

Rules:
1. `build()` returns `GoRouter` (sync) → generates a `NotifierProvider`; `ref.watch(appRouterProvider)` returns `GoRouter` directly, no `AsyncValue` wrapper
2. Auth state is bridged via `ValueNotifier` so GoRouter's `refreshListenable` reacts to Riverpod changes
3. Every page must declare `static const String routeName` and `static const String routeLocation` — router references these constants, never raw strings
4. `redirect` handles all `AuthStatus` cases explicitly; `loading` always returns `null` (stay put)
5. Run `dart run build_runner build` after modifying the class

### Data Flow
1. **Datasources** (`lib/data/datasources/`) — raw access to API or local DB
2. **Entities** (`lib/data/entities/`) — raw API response models
3. **Mappers** (`lib/data/mappers/`) — convert entities → domain models
4. **Repositories** (`lib/data/repositories/`) — implement interfaces from domain
5. **Models** (`lib/domain/models/`) — pure business objects
6. **Logics** (`lib/domain/logics/`) — business logic implementations
7. **Providers** (`lib/domain/providers/`) — expose state to UI via Riverpod

### API Integration
- HTTP-based API communication
- Base response/entity patterns for consistent data handling
- Environment-specific API endpoints configured via flavors

### Internationalization
- Uses `flutter_localization` with generated files
- ARB files in `lib/l10n/` (Spanish as main locale)
- Generated classes in `lib/generated/`

### Key Dependencies
- **flutter_riverpod**: State management
- **go_router**: Navigation
- **json_annotation/json_serializable**: JSON serialization
- **sqflite**: Local database
- **flutter_secure_storage**: Secure token storage
- **connectivity_plus**: Network connectivity checking

### Flavor Configuration
- Three environments: development, stage, production
- Flavor-specific configuration in `flavorizr.yaml`
- Different API endpoints per environment
- Environment-specific app icons and bundle IDs

### Form Management
- Custom form widgets in `lib/app/widgets/forms/`
- Input validation utilities in `lib/domain/validators/`
- Reusable input components for consistent UX

### Widget Layout Rules
- **Never use `Column` or `Row` with `SizedBox` as spacers.** Use `Wrap` instead and control spacing with its built-in properties:
  - Vertical spacing between stacked widgets → `Wrap(runSpacing: X)`
  - Horizontal spacing between side-by-side widgets → `Wrap(spacing: X)`
- When a child inside a `Wrap` must fill the full width (e.g. buttons, centered text), wrap it in `SizedBox(width: double.infinity, child: ...)`.
- Exception: keep `Row` when children use `Expanded` or `Flexible`, since those only work inside `Flex` widgets.

## Code Documentation Standards

### Comment Guidelines
Always include comments and documentation when:
1. **Implementing complex logic** - Explain the "why" and algorithm approach
2. **Making architectural decisions** - Document why this pattern was chosen
3. **Creating public APIs** - Use doc comments (///) for all public classes, methods, and functions
4. **Adding workarounds or hacks** - Mark with FIXME, WORKAROUND, or NOTE comments
5. **Making changes affecting multiple components** - Note dependencies and affected areas

### Documentation Format
- **Doc Comments**: Use `///` for public APIs with descriptions, parameters, return values, and examples
- **Line Comments**: Use `//` for explaining complex logic or non-obvious decisions
- **Block Comments**: Use for large sections or explaining architectural patterns
- **Special Tags**: TODO, FIXME, NOTE, DEPRECATED for maintenance markers

For detailed guidelines, see: `CODE_COMMENTS_GUIDE.md`

### Example
```dart
/// Processes items in batches to manage memory efficiently
///
/// Divides the list into chunks of [batchSize] and processes
/// sequentially to prevent memory overload with large datasets.
///
/// Returns: Number of items successfully processed
Future<int> processBatch(List<Item> items, {int batchSize = 50}) async {
  int processedCount = 0;

  // Process items in chunks to manage memory
  for (int i = 0; i < items.length; i += batchSize) {
    final batch = items.sublist(i, min(i + batchSize, items.length));

    try {
      for (final item in batch) {
        await _processItem(item);
        processedCount++;
      }
      // Free resources between batches
      await Future.delayed(Duration.zero);
    } catch (e) {
      logger.e('Error processing batch: $e');
    }
  }

  return processedCount;
}
```

## Development Workflow

When working with this codebase:
1. Always run code generation after modifying DTOs or entities
2. Use existing repository patterns for new data sources
3. Follow the established provider naming conventions
4. Test with different flavors when making environment-specific changes
5. Ensure proper error handling with the base response entity pattern
6. **Add meaningful comments explaining complex logic and decisions**
7. Document public APIs with doc comments (///)