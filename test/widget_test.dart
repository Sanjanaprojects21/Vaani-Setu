import 'package:flutter_test/flutter_test.dart';

import 'package:vaani_setu/main.dart';

void main() {
  testWidgets('app shows loading state before authentication',
      (WidgetTester tester) async {
    await tester.pumpWidget(const VaaniSetuApp());
    await tester.pump(const Duration(milliseconds: 100));

    expect(find.text('Loading...'), findsOneWidget);
  });
}
