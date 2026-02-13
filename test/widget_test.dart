import 'package:flutter_test/flutter_test.dart';
import 'package:prayana/main.dart';
import 'package:prayana/screens/login_screen.dart';

void main() {
  testWidgets('App loads and shows Login Screen', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const PrayanaApp());

    // Verify that PrayanaApp is present
    expect(find.byType(PrayanaApp), findsOneWidget);

    // Verify that LoginScreen is the home
    expect(find.byType(LoginScreen), findsOneWidget);

    // Verify that the app title 'ಪ್ರಯಾಣ' is shown
    expect(find.text('ಪ್ರಯಾಣ (Prayana)'), findsOneWidget);
  });
}
