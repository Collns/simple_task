import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:simple_task/app.dart';

void main() {
  testWidgets('Home shows the app name and the empty message', (tester) async {
    await tester.pumpWidget(const SimpleTaskApp());

    expect(find.text('SimpleTask'), findsOneWidget);
    expect(find.text('No tasks here.'), findsOneWidget);
  });

  testWidgets('Done with an empty title stays and adds nothing', (
    tester,
  ) async {
    await tester.pumpWidget(const SimpleTaskApp());
    await tester.tap(find.byType(FloatingActionButton));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Done'));
    await tester.pumpAndSettle();
    expect(find.text('Please enter a title'), findsOneWidget);
    expect(find.text('New Task'), findsWidgets);
  });

  testWidgets('Done with a title returns Home and shows the task', (
    tester,
  ) async {
    await tester.pumpWidget(const SimpleTaskApp());
    await tester.tap(find.byType(FloatingActionButton));
    await tester.pumpAndSettle();

    await tester.enterText(find.byType(TextFormField).first, 'Buy milk');
    await tester.ensureVisible(find.text('Done'));
    await tester.tap(find.text('Done'));
    await tester.pumpAndSettle();

    expect(find.text('Buy milk'), findsOneWidget);
    expect(find.text('No tasks here.'), findsNothing);
  });

  testWidgets('Long-press asks to confirm; Cancel keeps, Delete removes', (
    tester,
  ) async {
    await tester.pumpWidget(const SimpleTaskApp());
    await tester.tap(find.byType(FloatingActionButton));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextFormField).first, 'Buy milk');
    await tester.ensureVisible(find.text('Done'));
    await tester.tap(find.text('Done'));
    await tester.pumpAndSettle();

    await tester.longPress(find.text('Buy milk'));
    await tester.pumpAndSettle();
    expect(find.byType(AlertDialog), findsOneWidget);
    await tester.tap(find.text('Cancel'));
    await tester.pumpAndSettle();
    expect(find.text('Buy milk'), findsOneWidget);

    await tester.longPress(find.text('Buy milk'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Delete'));
    await tester.pumpAndSettle();
    expect(find.text('No tasks here.'), findsOneWidget);
  });
}
