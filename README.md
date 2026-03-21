# azodha

Assignment task for azodha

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


## Technical details

SDK : Flutter
```dart
Doctor summary (to see all details, run flutter doctor -v):
[✓] Flutter (Channel stable, 3.41.2, on macOS 26.1 25B78 darwin-arm64, locale en-IN)
[✓] Android toolchain - develop for Android devices (Android SDK version 36.1.0)
[✓] Xcode - develop for iOS and macOS (Xcode 26.3)
[✓] Chrome - develop for the web
[✓] Connected device (3 available)
[✓] Network resources
```

