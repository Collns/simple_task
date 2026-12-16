import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:simple_task/app.dart';

import 'fake_task_store.dart';

/// Opens New Task, types [title] and taps Done.
Future<void> addTask(WidgetTester tester, String title) async {
  await tester.tap(find.byType(FloatingActionButton));
  await tester.pumpAndSettle();
  await tester.enterText(find.byType(TextFormField).first, title);
  await tester.ensureVisible(find.text('Done'));
  await tester.tap(find.text('Done'));
  await tester.pumpAndSettle();
}

void main() {
  testWidgets('Home shows the app name and the empty message', (tester) async {
    await tester.pumpWidget(SimpleTaskApp(store: FakeTaskStore()));
    await tester.pumpAndSettle();

    expect(find.text('SimpleTask'), findsOneWidget);
    expect(find.text('No tasks here.'), findsOneWidget);
  });

  testWidgets('Done with an empty title stays and saves nothing', (
    tester,
  ) async {
    final store = FakeTaskStore();
    await tester.pumpWidget(SimpleTaskApp(store: store));
    await tester.pumpAndSettle();
    await tester.tap(find.byType(FloatingActionButton));
    await tester.pumpAndSettle();

    await tester.ensureVisible(find.text('Done'));
    await tester.tap(find.text('Done'));
    await tester.pumpAndSettle();
    expect(find.text('Please enter a title'), findsOneWidget);
    expect(store.tasks, isEmpty);
  });

  testWidgets('A new task is saved and shows on Home', (tester) async {
    final store = FakeTaskStore();
    await tester.pumpWidget(SimpleTaskApp(store: store));
    await tester.pumpAndSettle();
    await addTask(tester, 'Buy milk');

    expect(find.text('Buy milk'), findsOneWidget);
    expect(store.tasks.single.title, 'Buy milk');
    expect(store.tasks.single.id, isNotNull);
  });

  testWidgets('Saved tasks show when the app opens', (tester) async {
    final store = FakeTaskStore();
    await tester.pumpWidget(SimpleTaskApp(store: store));
    await tester.pumpAndSettle();
    await addTask(tester, 'Buy milk');

    // Start the app again with the same store, like reopening it.
    await tester.pumpWidget(const SizedBox());
    await tester.pumpWidget(SimpleTaskApp(store: store));
    await tester.pumpAndSettle();
    expect(find.text('Buy milk'), findsOneWidget);
  });

  testWidgets('Long-press delete removes the task from the store', (
    tester,
  ) async {
    final store = FakeTaskStore();
    await tester.pumpWidget(SimpleTaskApp(store: store));
    await tester.pumpAndSettle();
    await addTask(tester, 'Buy milk');

    await tester.longPress(find.text('Buy milk'));
    await tester.pumpAndSettle();
    expect(find.byType(AlertDialog), findsOneWidget);
    await tester.tap(find.text('Cancel'));
    await tester.pumpAndSettle();
    expect(store.tasks, hasLength(1));

    await tester.longPress(find.text('Buy milk'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Delete'));
    await tester.pumpAndSettle();
    expect(store.tasks, isEmpty);
    expect(find.text('No tasks here.'), findsOneWidget);
  });
}
