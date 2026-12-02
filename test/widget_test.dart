import 'package:flutter_test/flutter_test.dart';

import 'package:simple_task/app.dart';

void main() {
  testWidgets('Home shows the app name and the empty message', (tester) async {
    await tester.pumpWidget(const SimpleTaskApp());

    expect(find.text('SimpleTask'), findsOneWidget);
    expect(find.text('No tasks here.'), findsOneWidget);
  });
}
