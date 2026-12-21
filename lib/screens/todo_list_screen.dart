import 'package:material_ui/material_ui.dart';

import '../models/todo.dart';
import '../state/todo_store.dart';
import '../utils/date_formatter.dart';

class TodoListScreen extends StatelessWidget {
  const TodoListScreen({
    required this.store,
    required this.onToggleTheme,
    super.key,
  });

  final TodoStore store;
  final VoidCallback onToggleTheme;

  Future<void> _openDetail(BuildContext context, {String? id}) async {
    await Navigator.of(context)
        .pushNamed(id == null ? '/todo/new' : '/todo/$id');
  }

  void _deleteTodo(BuildContext context, Todo todo, int index) {
    final removedTodo = store.remove(todo.id);
    if (removedTodo == null) return;

    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: const Text('Todo deleted'),
          action: SnackBarAction(
            label: 'Undo',
            onPressed: () => store.restore(removedTodo, index: index),
          ),
        ),
      );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Todo App',
          style: TextStyle(fontWeight: FontWeight.w700),
        ),
        actions: [
          IconButton(
            tooltip: 'Toggle light and dark theme',
            onPressed: onToggleTheme,
            icon: const Icon(Icons.contrast_outlined),
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: AnimatedBuilder(
        animation: store,
        builder: (context, _) {
          final todos = store.todos;
          return AnimatedSwitcher(
            duration: const Duration(milliseconds: 250),
            switchInCurve: Curves.easeOut,
            switchOutCurve: Curves.easeIn,
            child: todos.isEmpty
                ? _EmptyState(
                    key: const ValueKey('empty-state'),
                    onAddTodo: () => _openDetail(context),
                  )
                : _TodoList(
                    key: const ValueKey('todo-list'),
                    todos: todos,
                    onOpenTodo: (id) => _openDetail(context, id: id),
                    onToggleTodo: store.toggleCompleted,
                    onDeleteTodo: (todo, index) =>
                        _deleteTodo(context, todo, index),
                  ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        tooltip: 'Add todo',
        onPressed: () => _openDetail(context),
        child: const Icon(Icons.add),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.endFloat,
      bottomNavigationBar: SafeArea(
        minimum: const EdgeInsets.fromLTRB(20, 0, 20, 12),
        child: AnimatedBuilder(
          animation: store,
          builder: (context, _) {
            final count = store.todos.length;
            return Text(
              count == 1 ? '1 task on your list' : '$count tasks on your list',
              textAlign: TextAlign.center,
              style: theme.textTheme.labelMedium?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
              ),
            );
          },
        ),
      ),
    );
  }
}

class _EmptyState extends StatelessWidget {
  const _EmptyState({required this.onAddTodo, super.key});

  final VoidCallback onAddTodo;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              'Your list is empty. Add a task to get started.',
              textAlign: TextAlign.center,
              style: theme.textTheme.bodyMedium?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
              ),
            ),
            const SizedBox(height: 24),
            FilledButton.icon(
              onPressed: onAddTodo,
              icon: const Icon(Icons.add),
              label: const Text('Add your first todo'),
            ),
          ],
        ),
      ),
    );
  }
}

class _TodoList extends StatelessWidget {
  const _TodoList({
    required this.todos,
    required this.onOpenTodo,
    required this.onToggleTodo,
    required this.onDeleteTodo,
    super.key,
  });

  final List<Todo> todos;
  final ValueChanged<String> onOpenTodo;
  final ValueChanged<String> onToggleTodo;
  final void Function(Todo todo, int index) onDeleteTodo;

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 96),
      itemCount: todos.length,
      separatorBuilder: (context, index) => const SizedBox(height: 8),
      itemBuilder: (context, index) {
        final todo = todos[index];
        final theme = Theme.of(context);

        return AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          decoration: BoxDecoration(
            color: todo.isCompleted
                ? theme.colorScheme.surfaceContainerHighest
                : theme.colorScheme.surfaceContainerLow,
            borderRadius: BorderRadius.circular(16),
          ),
          child: Material(
            color: Colors.transparent,
            borderRadius: BorderRadius.circular(16),
            child: ListTile(
              contentPadding: const EdgeInsets.only(left: 8, right: 4),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              leading: Checkbox(
                value: todo.isCompleted,
                onChanged: (_) => onToggleTodo(todo.id),
              ),
              title: AnimatedDefaultTextStyle(
                duration: const Duration(milliseconds: 200),
                style: theme.textTheme.titleMedium!.copyWith(
                  decoration: todo.isCompleted
                      ? TextDecoration.lineThrough
                      : null,
                  color: todo.isCompleted
                      ? theme.colorScheme.onSurfaceVariant
                      : theme.colorScheme.onSurface,
                ),
                child: Text(todo.title),
              ),
              subtitle: todo.dueDate == null
                  ? null
                  : Padding(
                      padding: const EdgeInsets.only(top: 4),
                      child: Row(
                        children: [
                          Icon(
                            Icons.event_outlined,
                            size: 15,
                            color: theme.colorScheme.onSurfaceVariant,
                          ),
                          const SizedBox(width: 4),
                          Text('Due ${formatTodoDate(todo.dueDate!)}'),
                        ],
                      ),
                    ),
              onTap: () => onOpenTodo(todo.id),
              trailing: IconButton(
                tooltip: 'Delete ${todo.title}',
                onPressed: () => onDeleteTodo(todo, index),
                icon: const Icon(Icons.delete_outline),
              ),
            ),
          ),
        );
      },
    );
  }
}
