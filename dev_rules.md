# Flutter Project Rules

## 🌍 General Behavior

- Write explanations in Turkish, but keep all code comments in English
- Generate code first, then add a brief explanation
- Do not add unnecessary boilerplate — use existing base classes
- Follow the existing naming conventions and structure of the project, do not reinvent

## 🏛️ Architecture

- Architecture: **Layer-first + MVVM (inside each feature)**
- State management: **Bloc / Cubit**
- Dependency injection: **GetIt + Injectable** (under `core/di/`)
- Navigation: **GoRouter** (under `app/config/`)
- HTTP client: **Dio** (with interceptors, under `core/`)
- Localization: **easy_localization** (JSON files under `assets/translations/`)
- Theme: **ThemeData + TextTheme + ColorScheme** (under `app/config/`)

## 📁 Layer Responsibilities

- `app/` → Theme, router, shared widgets, constants
- `core/` → DI, cache, error handling, network, utils, notifications, premium
- `data/` → Models/DTOs, data sources (remote/local), repository implementations
- `feature/` → View + ViewModel (Cubit/Bloc) — pure UI layer, no business logic here

## ✅ Code Standards

- Always use `const` constructors where possible
- Large UI blocks inside views must be extracted as **separate Widget classes**, never as methods
- Stateful views that contain forms must use the **MVVM + Mixin** pattern
- Never use `BuildContext` after an async gap — always check `mounted`
- Never forget `dispose()` calls
- Never use hardcoded strings — always use `StringConstants` class; never call `.tr()` directly in widgets
- Parameterized strings are static methods in `StringConstants`, not getters
- Never use hardcoded colors — always use `Theme.of(context).colorScheme`
- Never use hardcoded text styles — always use `Theme.of(context).textTheme`

## 🧱 Model Convention

- Use `json_serializable` + `Equatable` — NOT Freezed
- All fields nullable unless local-only (e.g. `isSaved = false`)
- Snake_case JSON fields mapped with `@JsonKey(name: '...')`
- Local-only fields use `@JsonKey(includeFromJson: false, includeToJson: false)`
- Always include `copyWith`, `fromJson`, `toJson`, `props`

## 🗄️ Supabase Convention

- Auth operations return `Either<Failure, T>` (dartz)
- Catch `AuthException` separately → delegate to `AuthErrorHandler`
- Catch general exceptions as `ServerFailure` with `StringConstants.errorOccurred`
- Supabase Edge Functions called via `_supabase.functions.invoke(...)`
- Do not use `GetX` under any circumstances
- Do not manage business logic with `setState`
- Do not access repositories directly from views — always go through Cubit/Bloc
- Do not use `print()` — use `logger` or `debugPrint`
- Do not write more than 300 lines in a single file — split it up
