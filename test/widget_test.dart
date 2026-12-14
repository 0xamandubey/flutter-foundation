import 'package:flutter_test/flutter_test.dart';

import 'package:flutter_foundation/main.dart';

void main() {
  testWidgets('Tapping Button 1 shows "Button works"', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const MyApp());

    // Initially, "Button works" is not displayed.
    expect(find.text('Button works'), findsNothing);

    await tester.tap(find.text('Button 1'));
    await tester.pump();

    expect(find.text('Button works'), findsOneWidget);
  });

  testWidgets('Tapping Button 2 shows "Button works"', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const MyApp());

    expect(find.text('Button works'), findsNothing);

    await tester.tap(find.text('Button 2'));
    await tester.pump();

    expect(find.text('Button works'), findsOneWidget);
  });
}
