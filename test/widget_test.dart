// Smoke tests for the Shop Demo app.

import 'package:flutter_test/flutter_test.dart';

import 'package:shop_demo/app.dart';

void main() {
  testWidgets('shows the Facebook login screen on launch',
      (WidgetTester tester) async {
    await tester.pumpWidget(const ShopApp());

    expect(find.text('Shop Demo'), findsOneWidget);
    expect(find.text('Continue with Facebook'), findsOneWidget);
  });

  testWidgets('signing in reveals the product catalogue',
      (WidgetTester tester) async {
    await tester.pumpWidget(const ShopApp());

    await tester.tap(find.text('Continue with Facebook'));
    // Wait out the simulated network delay + transition.
    await tester.pump(const Duration(milliseconds: 1300));
    await tester.pumpAndSettle();

    // The home screen greets the demo user.
    expect(find.text('Alex Demo'), findsOneWidget);
  });
}
