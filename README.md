# Todo App

A two-screen todo list app built for SE331 Mobile Application Development.

**Demo video (1 min):** [Watch on Loom](https://www.loom.com/share/6fd01577748b444880a7d7b88c86cb01)

## Screens

1. **Todo List** (`/`): Displays all todos with a checkbox, title, and optional due date. Tap the checkbox to mark a todo complete and apply a strike-through to the title. Tap a todo to edit it. The delete icon removes a todo and shows an **Undo** option. The + button opens the add-todo screen. When the list is empty, the app displays an empty-state message and an "Add your first todo" button.

2. **Todo Detail** (`/todo/new` and `/todo/:id`): Allows users to enter a required title, an optional note, and an optional due date using `showDatePicker`. The Save button is disabled until the title is not empty. Existing todos can be edited or deleted. An invalid todo ID displays "Todo not found".

## Course concepts used

- **Theme:** Material 3 theming with `ColorScheme.fromSeed`, separate light and dark themes, and a theme toggle.
- **Routing and navigation:** Named routes through `MaterialApp` and `Navigator`: `/`, `/todo/new`, and `/todo/:id`.
- **State management:** `ChangeNotifier` and `AnimatedBuilder` keep the todo list synchronized with the app state.
- **Animations:** `AnimatedSwitcher` transitions between the empty state and todo list, and `AnimatedContainer` and `AnimatedDefaultTextStyle` animate list tile and completion changes.
- **Widgets and layout:** Cards, list tiles, text fields, buttons, dialogs, snack bars, and responsive `SafeArea` layouts.
- **Data model:** Immutable-style todo objects with `copyWith` for editing and completion updates.

The app keeps todos in memory only. Todos are removed when the app closes or restarts.

## Project structure

```text
lib/
  main.dart                  App entry point
  app.dart                   App setup and named routes
  app_theme.dart             Light and dark theme definitions
  models/
    todo.dart                Todo data model
  state/
    todo_store.dart          In-memory todo state and operations
  screens/
    todo_list_screen.dart    Main todo list and empty state
    todo_detail_screen.dart  Add and edit todo screen
    todo_not_found_screen.dart
  utils/
    date_formatter.dart      Due-date formatting
test/
  widget_test.dart           Widget and navigation tests
```

## Run

```shell
flutter pub get
flutter run
```

Run the tests with:

```shell
flutter test
```

## AI usage

I used Claude, an AI assistant from Anthropic, as a tutor and coding aid for this project. It helped me understand the project structure and concepts used in the app, including navigation, state management, themes, animations, and testing. It also helped me troubleshoot setup issues, review parts of the implementation, and test the app in the available development environment.


