import 'package:material_ui/material_ui.dart';

import 'app_theme.dart';
import 'screens/todo_detail_screen.dart';
import 'screens/todo_list_screen.dart';
import 'screens/todo_not_found_screen.dart';
import 'state/todo_store.dart';

class MyApp extends StatefulWidget {
  MyApp({super.key, TodoStore? store}) : store = store ?? TodoStore();

  final TodoStore store;

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  ThemeMode _themeMode = ThemeMode.light;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Todo App',
      debugShowCheckedModeBanner: false,
      theme: buildAppTheme(Brightness.light),
      darkTheme: buildAppTheme(Brightness.dark),
      themeMode: _themeMode,
      initialRoute: '/',
      onGenerateRoute: _generateRoute,
    );
  }

  Route<void> _generateRoute(RouteSettings settings) {
    final segments = Uri.parse(settings.name ?? '/').pathSegments;

    if (segments.isEmpty) {
      return MaterialPageRoute<void>(
        builder: (_) =>
            TodoListScreen(store: widget.store, onToggleTheme: _toggleTheme),
      );
    }

    if (segments.length == 2 && segments[0] == 'todo') {
      if (segments[1] == 'new') {
        return MaterialPageRoute<void>(
          builder: (_) => TodoDetailScreen(store: widget.store),
        );
      }

      final todo = widget.store.findById(segments[1]);
      if (todo != null) {
        return MaterialPageRoute<void>(
          builder: (_) => TodoDetailScreen(store: widget.store, todo: todo),
        );
      }
    }

    return MaterialPageRoute<void>(builder: (_) => const TodoNotFoundScreen());
  }

  void _toggleTheme() {
    setState(() {
      _themeMode = _themeMode == ThemeMode.light
          ? ThemeMode.dark
          : ThemeMode.light;
    });
  }
}
