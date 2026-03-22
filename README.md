# Assignment task for azodha

<p align="center">
  <img src="media/output.gif" alt="Watch the demonstration" />
</p>

## Requirements
Features:
- A main screen displaying a list of tasks (todos).
- A floating action button to add new tasks.
- Ability to mark tasks as complete.
- Ability to delete tasks.

BLoC Pattern Implementation:
- Create a TaskBloc to manage the state of tasks.
- Implement events for loading tasks, adding tasks, completing tasks, and deleting tasks.
- Use StreamBuilder or BlocBuilder to rebuild the UI based on state changes.

API Integration:
- Integrate with the JSONPlaceholder API (https://jsonplaceholder.typicode.com) using the following endpoints:
    - GET /todos: Retrieve all todos.
    - POST /todos: Create a new todo.
    - PATCH /todos/: Update a todo (e.g., mark as complete).
    - DELETE /todos/: Delete a todo.
    - Handle error scenarios and display appropriate messages to the user.

Offline Support:
- Cache todos locally for offline access.
- Implement optimistic updates for a better user experience.
- Sync local changes with the server when the connection is restored.

Additional Features:
- Add a simple search functionality to filter todos.
- Implement pull-to-refresh for the todo list.
- Bonus: Add user authentication using a mock login screen (hardcoded credentials are fine).


## Setup instructions for this app


To get the application running on your local machine, follow these steps:

1. **Use Below Flutter SDK. You can use fvm or sidekick to manage it**:
    ```dart
    Doctor summary (to see all details, run flutter doctor -v):
    [✓] Flutter (Channel stable, 3.41.2, on macOS 26.1 25B78 darwin-arm64, locale en-IN)
    [✓] Android toolchain - develop for Android devices (Android SDK version 36.1.0)
    [✓] Xcode - develop for iOS and macOS (Xcode 26.3)
    [✓] Chrome - develop for the web
    [✓] Connected device (3 available)
    [✓] Network resources
    ```

2.  **Clone the Repository**:
    ```bash
    git clone git@github.com:ashishpipaliya/azodha.git
    or
    git clone https://github.com/ashishpipaliya/azodha.git

    cd azodha
    ```
3.  **Install Dependencies**:
    ```bash
    flutter pub get
    ```
4.  **Generate DI, Models & Retrofit API class**:
    This project uses `injectable` for Dependency Injection, `freezed` for data models and `retrofit` for API integration.
    ```bash
    dart run build_runner build -d
    ```
5.  **Run the App**:
    Ensure an emulator or physical device is connected.
    ```bash
    flutter run
    ```
---

# Design Decisions & Assumptions
-   **Architecture**: The app follows a Clean Architecture pattern, separating the UI, Business Logic, and Data layers.
-   **SQLite as Source of Truth**: The app uses a Local-First strategy. All changes (Create, Update, Delete) are applied to the local SQLite database immediately. The UI reflects the local state to ensure zero-latency for the user.
-   **Local ID**: For newly created tasks, I used a `millisecondsSinceEpoch` timestamp as the ID. This distinguishes local-only tasks from server-side tasks (which typically have IDs 1–200 in typicode-tasks API).
-   **Item Sorting**: To maintain a better UX after fetching from the API, I ensured that user-added tasks (with large timestamp IDs) remain "pinned" at the top of the list, while remote tasks preserve their original API order below.
-   **Code Generation**: This project uses `injectable` for Dependency Injection, `freezed` for data models and `retrofit` for API class generation.
### Key Packages Used

| Package | Purpose |
| :--- | :--- |
| **`flutter_bloc`** | Implements the BLoC state management pattern to decouple UI from logic. |
| **`sqflite`** | Provides SQLite local persistence for offline-first support. |
| **`dio` & `retrofit`** | Handles robust HTTP networking and automated API client generation. |
| **`get_it` & `injectable`** | Manages Dependency Injection (DI) through compile-time code generation. |
| **`freezed`** | Generates type-safe, immutable data models and union types for state. |
| **`go_router`** | Declarative routing system for managing app navigation. |
| **`fpdart`** | Brings functional programming patterns (like `Either` for error handling) to Dart. |
| **`internet_connection_checker_plus`** | Monitors real internet access (not just radio connectivity) for sync triggers. |

---

## BLoC Implementation
The application strictly follows the **BLoC (Business Logic Component)** pattern for state management:
-   **TaskBloc**: Orchestrates all operations. It emits distinct states (`initial`, `loading`, `success`, `failure`).
-   **Events**: We use typed events (e.g., `getTasks`, `addTask`, `deleteTask`) to handle all user actions.
-   **Decoupling**: The BLoC does not know about the database or API directly; it communicates through UseCases which then interact with the `TasksRepository`. This ensures the code is highly testable and modular.
-   **Optistimic Updates**: Change data status immediately and and sync with API in background for better user experience. If API call fails, revert the changes.
---

## Challenges & Solutions
### API limitations
**Problem** : Although API does support POST/PATCH/DELETE requests allowing full CRUD operations, it does not reflect changes when we use GET to fetch all tasks. For example, if we delete a task using DELETE request, it will not be deleted when we use GET to fetch all tasks. Once I also decided to build my own API but skipped it due to time constraints.
 
**Solution** : So I had to maintain local database as a source of truth and sync with the API and compared with API result and considered any local changes made or not against remote data.

### Unwanted sorting order on refresh
**Problem** : When creating a task offline and later refreshing, newly created task went to bottom of the list bacause it has very large id(as long as millisecondsSinceEpoch).
**Solution** : Modified merged list to have local data on top, that too by sorted by millisecondsSinceEpoch so latest task stay on top.

### Database
**Problem**: Hive is no longer maintained and last update is about 3 years ago. Still I considered hive_ce as a community replacement for hive. But later I faced some box related issues and hard to migrate. So I decided to migrate the entire database layer to **SQLite (sqflite)**. This allowed for better schema management and easier debugging through standard SQL queries.

### Connectivity
`connectivity_plus` provides a way to check if connection is there or not but it does not check if there is internet connection or not. So I used `internet_connection_checker_plus` to check if there is internet connection or not.

---
## Offline Support Strategy
The app features a robust offline-capable architecture:
1.  **Connectivity Monitoring**: We use `internet_connection_checker_plus` to listen for network state changes in real-time.
2.  **Immediate Persistence**: When a user creates or modifies a task while offline, the change is written to SQLite immediately, and the task is marked with `isSynced = false`.
3.  **Background Sync**: Once the device regains internet access, the `SyncTasksUseCase` is triggered. It identifies all `!isSynced` items and batches them for the remote API.
4.  **Conflict Resolution**: Local data is always treated as the source of truth for status (`completed` or `isDeleted`) to ensure the user's manual changes are never overridden by stale server responses.