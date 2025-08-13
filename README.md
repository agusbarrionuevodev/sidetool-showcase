## PinApp — Posts App

A Flutter application showcasing a clean architecture with feature-first modules, Bloc for state management, dependency injection via GetIt, REST networking with Dio, JSON serialization, and native platform integration for comments via MethodChannel.

### Key features
- **Posts**: List and detail screens backed by `jsonplaceholder` API
- **Likes**: Local like toggle and counts handled by `LikeBloc`
- **Comments**: Loaded through native Android/iOS code via a platform channel
- **Theming**: Light/Dark themes and centralized strings/constants

## Architecture
Pragmatic Clean Architecture with feature-first organization.

- **core**: cross-cutting concerns (DI, navigation, theme, constants, base services)
- **features**: each feature contains `data`, `domain`, and `presentation` layers
  - **data**: data sources, repository implementations, mappers
  - **domain**: entities, repository contracts, use cases
  - **presentation**: screens, widgets, Bloc(s)

Data flow:
1. UI dispatches an event to a Bloc
2. Bloc calls a use case
3. Use case calls a repository
4. Repository calls a data source (remote/local/native)
5. Data source returns models, mapped to domain entities
6. Bloc emits states consumed by the UI

```text
lib/
  core/
    constants/
    di/
    navigation/
    services/
    theme/
  features/
    home/
      presentation/
    posts/
      data/
        datasources/
        mappers/
        repositories/
      domain/
        entities/
        repositories/
        usecases/
      screens/
        bloc/
        widgets/
  main.dart
```

## State management
- **flutter_bloc** drives business logic:
  - `PostsBloc` loads and filters posts (`features/posts/screens/bloc/posts/`)
  - `CommentsBloc` loads comments by `postId` (`features/posts/screens/bloc/comments/`)
  - `LikeBloc` manages local like toggles and counts (`features/posts/screens/bloc/likes/`)

Example in `lib/main.dart`:
```dart
return BlocProvider(
  create: (_) => sl<LikeBloc>(),
  child: MaterialApp(
    // ...
  ),
);
```

## Navigation
- **Named routes** in `core/navigation/app_routes.dart`
- **Route factory** in `core/navigation/app_router.dart` using `onGenerateRoute`

## Dependency injection
- **GetIt** service locator (alias: `sl`)
- Registrations in `core/di/injection.config.dart`
- Bootstrap in `core/di/injection.dart`, invoked from `main.dart`:
```dart
void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await initInjection();
  runApp(const MyApp());
}
```

Registered graph (high level):
- Core: `ApiService`, `NativeService`
- Data sources: `PostsRemoteDataSource`, `CommentsNativeDataSource`
- Repositories: `PostsRepository`, `CommentsRepository`
- Use cases: `GetPostsUseCase`, `GetCommentsUseCase`
- Blocs: `PostsBloc`, `CommentsBloc`, `LikeBloc`

## Networking and data
- **Dio** client in `core/services/api_service.dart` with logging interceptor and timeouts
- **Base URL** and endpoints in `core/constants/constants.dart`
- **JSON models** in `core/services/models/` using `json_annotation` with generated `*.g.dart`
- **Mappers** map data models to domain entities

## Native platform integration (Comments)
Comments are fetched via a **MethodChannel** to demonstrate native bridges.
- Channel: `com.example.sidetool/comments`
- Method: `getComments`
- Dart: `core/services/native_service.dart`
- Android: `android/app/src/main/kotlin/com/example/pinapp/CommentsService.kt`
- iOS: `ios/Runner/CommentsService.swift`

`features/posts/data/datasources/comments_native_data_source.dart` calls `NativeService`, repository maps to `CommentEntity`, and `CommentsBloc` exposes them to UI.

## Dependencies
Runtime:
- flutter
- cupertino_icons: ^1.0.8
- flutter_bloc: ^9.1.1
- equatable: ^2.0.7
- dio: ^5.8.0+1
- json_annotation: ^4.9.0
- get_it: ^7.7.0
- injectable: ^2.4.4

Dev:
- flutter_test
- flutter_lints: ^5.0.0
- json_serializable: ^6.10.0
- build_runner: ^2.6.0
- injectable_generator: ^2.6.2
- mockito: ^5.5.0
- bloc_test: ^10.0.0
- integration_test

## Getting started
1. Install Flutter SDK and platform toolchains.
2. Fetch packages:
```bash
flutter pub get
```
3. (Optional) Generate code when models/annotations change:
```bash
dart run build_runner build --delete-conflicting-outputs
```
4. Run the app:
```bash
flutter run
```

## Configuration
- Update API base URL and endpoints in `core/constants/constants.dart`
- Centralized UI strings also live in `AppConstants`
- Themes in `core/theme/`

## Testing, linting, formatting
```bash
flutter test
flutter analyze
flutter format .
```

## Notes and limitations
- Likes are local-only and not persisted across launches
- Native comments rely on platform channel implementations included in the repo
- DI wiring is provided via a handcrafted `injection.config.dart`; you can migrate to annotations and regenerate if desired

## Project commands quick reference
```bash
# Fetch deps
flutter pub get

# Run
flutter run

# Analyze and format
flutter analyze
flutter format .

# Build codegen (JSON/Injectable)
dart run build_runner build --delete-conflicting-outputs
```