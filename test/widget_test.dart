import 'package:flutter_test/flutter_test.dart';
import 'package:hello_world_app/main.dart';

void main() {
  testWidgets('App smoke test', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const LazaApp());

    // Verify that the Laza title is present (Splash Screen usually shows first)
    // Note: Since we have async navigation in initState, testing might need pumping frames.
    await tester.pumpAndSettle();

    // After settle, it might have navigated or stayed.
    // Let's just check if it builds without throwing.
    expect(find.text('Laza'), findsOneWidget);
  });
}
