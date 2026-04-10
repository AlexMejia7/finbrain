import 'package:flutter_test/flutter_test.dart';
import 'package:myapp/app.dart';

void main() {
  testWidgets('shows unsupported platform message when Firebase is unavailable', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(
      const MyApp(
        startupState: AppStartupState.unsupportedPlatform(),
      ),
    );

    expect(find.text('Plataforma no configurada'), findsOneWidget);
    expect(find.textContaining('Firebase configurado'), findsOneWidget);
  });
}
