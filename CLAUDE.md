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
  - `entities/` — Raw API response models
  - `mappers/` — Conversion between entities and domain models
  - `repositories/` — Repository implementations
- **lib/domain/**: Business logic layer
  - `interfaces/` — Repository and service contracts
  - `logics/` — Business logic implementations
  - `models/` — Domain models (business objects)
  - `providers/` — Feature-scoped Riverpod providers
  - `validators/` — Business rule validation
- **lib/generated/**: Auto-generated internationalization files

### State Management
- Uses **Riverpod** as the primary state management solution
- Providers are defined in `lib/domain/providers/` and follow the pattern `[feature]_provider.dart`
- Code generation with `riverpod_annotation` and `riverpod_generator`

#### ChangeNotifier Integration with Riverpod
For business logic classes that extend `ChangeNotifier` (e.g., `ItemsLogicImpl`, `InboundLogicImpl`), use `NotifierProvider` with an explicit listener pattern:

```dart
final itemsLogicProvider = NotifierProvider<_ItemsLogicNotifier, ItemsLogicImpl>(_ItemsLogicNotifier.new);

class _ItemsLogicNotifier extends Notifier<ItemsLogicImpl> {
  static ItemsLogicImpl? _instance;

  @override
  ItemsLogicImpl build() {
    _instance ??= ItemsLogicImpl();

    // Listen to ChangeNotifier changes and update Riverpod state
    _instance?.addListener(() {
      state = _instance!; // Force Riverpod to notify listeners
    });

    return _instance!;
  }
}
```

This pattern ensures:
1. Singleton instance persists across widget rebuilds
2. When `ItemsLogicImpl.notifyListeners()` is called, the listener updates Riverpod state
3. Widgets using `ref.watch(itemsLogicProvider)` rebuild automatically
4. Real-time UI updates during async operations (e.g., `fetchCount`/`totalItems` progress)

### Database
- **SQLite** via `sqflite` for local data storage
- Database schema definitions in `lib/data/datasources/local/`
- Database helper class lives in `lib/data/datasources/local/`

### Routing
- **GoRouter** for navigation with nested routes
- Main router configuration in `lib/app/pages/app_router.dart`
- Authentication-aware routing with redirect logic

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