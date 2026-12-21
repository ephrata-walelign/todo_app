import 'package:material_ui/material_ui.dart';

class TodoNotFoundScreen extends StatelessWidget {
  const TodoNotFoundScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Not found')),
      body: const Center(child: Text('Todo not found')),
    );
  }
}
