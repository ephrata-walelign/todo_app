import 'package:material_ui/material_ui.dart';

import '../models/todo.dart';
import '../state/todo_store.dart';
import '../utils/date_formatter.dart';

class TodoDetailScreen extends StatefulWidget {
  const TodoDetailScreen({required this.store, this.todo, super.key});

  final TodoStore store;
  final Todo? todo;

  @override
  State<TodoDetailScreen> createState() => _TodoDetailScreenState();
}

class _TodoDetailScreenState extends State<TodoDetailScreen> {
  late final TextEditingController _titleController;
  late final TextEditingController _noteController;
  DateTime? _dueDate;

  @override
  void initState() {
    super.initState();
    _titleController = TextEditingController(text: widget.todo?.title ?? '');
    _noteController = TextEditingController(text: widget.todo?.note ?? '');
    _dueDate = widget.todo?.dueDate;
  }

  @override
  void dispose() {
    _titleController.dispose();
    _noteController.dispose();
    super.dispose();
  }

  Future<void> _chooseDate() async {
    final selectedDate = await showDatePicker(
      context: context,
      initialDate: _dueDate ?? DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2100),
    );

    if (selectedDate != null && mounted) {
      setState(() => _dueDate = selectedDate);
    }
  }

  void _saveTodo() {
    final title = _titleController.text.trim();
    if (title.isEmpty) return;

    widget.store.save(
      id: widget.todo?.id,
      title: title,
      note: _noteController.text.trim(),
      dueDate: _dueDate,
    );
    Navigator.of(context).pop();
  }

  void _deleteTodo() {
    final todo = widget.todo;
    if (todo == null) return;

    widget.store.remove(todo.id);
    Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    final isEditing = widget.todo != null;

    return Scaffold(
      appBar: AppBar(title: Text(isEditing ? 'Edit todo' : 'New todo')),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [
              Expanded(
                child: ListView(
                  children: [
                    TextField(
                      controller: _titleController,
                      autofocus: !isEditing,
                      textCapitalization: TextCapitalization.sentences,
                      textInputAction: TextInputAction.next,
                      onChanged: (_) => setState(() {}),
                      decoration: const InputDecoration(
                        labelText: 'Title',
                        hintText: 'What needs to get done?',
                      ),
                    ),
                    const SizedBox(height: 16),
                    TextField(
                      controller: _noteController,
                      textCapitalization: TextCapitalization.sentences,
                      minLines: 3,
                      maxLines: 5,
                      decoration: const InputDecoration(
                        labelText: 'Note (optional)',
                        hintText: 'Add a few details',
                        alignLabelWithHint: true,
                      ),
                    ),
                    const SizedBox(height: 16),
                    Card(
                      margin: EdgeInsets.zero,
                      child: ListTile(
                        leading: const Icon(Icons.event_outlined),
                        title: Text(
                          _dueDate == null
                              ? 'No due date'
                              : 'Due ${formatTodoDate(_dueDate!)}',
                        ),
                        subtitle: const Text('Optional'),
                        trailing: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            if (_dueDate != null)
                              IconButton(
                                tooltip: 'Clear due date',
                                onPressed: () =>
                                    setState(() => _dueDate = null),
                                icon: const Icon(Icons.close),
                              ),
                            IconButton(
                              tooltip: 'Choose due date',
                              onPressed: _chooseDate,
                              icon: const Icon(Icons.calendar_month_outlined),
                            ),
                          ],
                        ),
                        onTap: _chooseDate,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 12),
              if (isEditing)
                SizedBox(
                  width: double.infinity,
                  child: TextButton.icon(
                    onPressed: _deleteTodo,
                    icon: const Icon(Icons.delete_outline),
                    label: const Text('Delete todo'),
                    style: TextButton.styleFrom(
                      foregroundColor: Theme.of(context).colorScheme.error,
                    ),
                  ),
                ),
              SizedBox(
                width: double.infinity,
                child: FilledButton(
                  onPressed: _titleController.text.trim().isEmpty
                      ? null
                      : _saveTodo,
                  child: const Text('Save todo'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
