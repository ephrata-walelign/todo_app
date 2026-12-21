import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:todo_app/app.dart';
import 'package:todo_app/state/todo_store.dart';

void main() {
  testWidgets('creates, completes, and edits a todo', (tester) async {
    final store = TodoStore();
    await tester.pumpWidget(MyApp(store: store));

    expect(find.text('Add your first todo'), findsOneWidget);

    await tester.tap(find.text('Add your first todo'));
    await tester.pumpAndSettle();
    expect(find.text('New todo'), findsOneWidget);

    await tester.enterText(find.byType(TextField).first, 'Read Flutter docs');
    await tester.pump();
    final saveButton = tester.widget<FilledButton>(
      find.widgetWithText(FilledButton, 'Save todo'),
    );
    expect(saveButton.onPressed, isNotNull);
    await tester.tap(find.widgetWithText(FilledButton, 'Save todo'));
    await tester.pumpAndSettle();
    expect(store.todos, hasLength(1));
    expect(find.text('Read Flutter docs'), findsOneWidget);

    await tester.tap(find.byType(Checkbox));
    await tester.pumpAndSettle();
    final title = tester.widget<AnimatedDefaultTextStyle>(
      find.byWidgetPredicate(
        (widget) =>
            widget is AnimatedDefaultTextStyle &&
            widget.child is Text &&
            (widget.child as Text).data == 'Read Flutter docs',
      ),
    );
    expect(title.style.decoration, TextDecoration.lineThrough);

    await tester.tap(find.text('Read Flutter docs'));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextField).first, 'Read Dart docs');
    await tester.tap(find.text('Save todo'));
    await tester.pumpAndSettle();

    expect(find.text('Read Dart docs'), findsOneWidget);
    expect(find.text('Read Flutter docs'), findsNothing);
  });

  testWidgets('deletes a todo and restores it with Undo', (tester) async {
    final store = TodoStore()..save(title: 'Temporary task');
    await tester.pumpWidget(MyApp(store: store));

    await tester.tap(find.byTooltip('Delete Temporary task'));
    await tester.pumpAndSettle();

    expect(find.text('Temporary task'), findsNothing);
    expect(find.text('Todo deleted'), findsOneWidget);

    await tester.tap(find.text('Undo'));
    await tester.pumpAndSettle();
    expect(find.text('Temporary task'), findsOneWidget);
  });

  testWidgets('unknown todo routes show a not found message', (tester) async {
    await tester.pumpWidget(MyApp(store: TodoStore()));
    final context = tester.element(find.text('Add your first todo'));

    Navigator.of(context).pushNamed('/todo/missing-id');
    await tester.pumpAndSettle();

    expect(find.text('Todo not found'), findsOneWidget);
  });
}
