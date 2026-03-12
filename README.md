# Flutter Premium Template

A professional, scalable, and modern starter template for Flutter applications built with industry-standard patterns.

---

## Architecture

This project follows a **Layer-first** architecture combined with the **MVVM** pattern within each feature. The **Repository Pattern** is utilized to manage data flow and source selection.

### Data and Control Flow

Data flow in the project happens in a layered structure. The View only communicates with the ViewModel, and the ViewModel accesses data through the Repository.

![Architecture Diagram](assets/images/architecture_diagram.png)

### Layer Relationships

| Layer | Responsibility | Accesses |
| :--- | :--- | :--- |
| **ViewModel (Cubit)** | Manages business logic, updates UI state. | Repository |
| **Repository** | Decides data source (Remote vs Local). | Data Sources |
| **Data Source** | Provides access to raw data (API, DB, Firebase). | - |

### Folder Structure

| Folder | Responsibility | Key Content |
| :--- | :--- | :--- |
| **`lib/app`** | Application Configuration | Theme, Router, Global Widgets |
| **`lib/core`** | Core Infrastructure | DI (GetIt), Network (Dio), Cache, Error Handling |
| **`lib/data`** | Data Layer | Models (DTO), Repositories, Data Sources |
| **`lib/feature`** | Feature Layer | Views and ViewModels (Cubit/Bloc) |

---

## Technical Stack

| Area | Technology |
| :--- | :--- |
| Status Management | BLoC / Cubit |
| Dependency Injection | GetIt + Injectable |
| Navigation | GoRouter |
| Networking | Dio (with Interceptors) |
| Database / Auth | Supabase |
| Localization | easy_localization |
| Serialization | json_serializable + Equatable |

---

## Design and Theme Management

All styles and color management are handled centrally under `lib/app/config/`.

*   **Colors:** Always accessed via `Theme.of(context).colorScheme`.
*   **Typography:** Always accessed via `Theme.of(context).textTheme`.
*   **Constants:** Hardcoded colors or text styles are strictly prohibited. All strings are managed through the `StringConstants` class.

---

## Code Standards and Rules

### Model Configuration
*   Every model must use `json_serializable` and `Equatable`.
*   Fields from external sources should always be `nullable`.
*   Every model must include `copyWith`, `fromJson`, `toJson`, and `props`.

### Development Guidelines
*   **Widget Refactoring:** Files exceeding 300 lines should be split; large UI blocks must be moved to separate `Widget` classes.
*   **Error Handling:** Auth operations should return `Either<Failure, T>`, and general errors should be wrapped in `ServerFailure`.
*   **Async Safety:** Always check `mounted` before using `BuildContext` after an async gap.
*   **Business Logic:** The View layer should only handle UI rendering; all business logic must reside within the Cubit/Bloc.

---

## Getting Started

1. Install dependencies: `flutter pub get`
2. Run code generator: `dart run build_runner build --delete-conflicting-outputs`
3. Run the application: `flutter run`

---

A few resources to get you started if this is your first Flutter project:

- [Lab: Write your first Flutter app](https://docs.flutter.dev/get-started/codelab)
- [Cookbook: Useful Flutter samples](https://docs.flutter.dev/cookbook)
- [Online Documentation](https://docs.flutter.dev/)
