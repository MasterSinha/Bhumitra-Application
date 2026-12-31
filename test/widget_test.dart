import 'package:flutter_test/flutter_test.dart';

import 'package:bhumitra/main.dart';

void main() {
  testWidgets('App smoke test - loads Language Selection screen', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const MyApp());

    // Verify that BHUMITRA and Language Selection title are present
    expect(find.text('BHUMITRA'), findsWidgets);
    expect(find.text('Select Language'), findsOneWidget);
    expect(find.text('English'), findsWidgets);
    expect(find.text('Continue'), findsOneWidget);
  });
}
