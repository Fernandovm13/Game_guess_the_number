import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:practicac1/app.dart';
import 'package:practicac1/features/number_guesser/presentation/providers/game_provider.dart';

void main() {
  testWidgets('Game starts with introduction screen smoke test', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(
      MultiProvider(
        providers: [
          ChangeNotifierProvider(create: (_) => GameProvider()),
        ],
        child: const MyApp(),
      ),
    );

    // Verify that our app starts on the notStarted screen.
    expect(find.text('Piensa un número'), findsOneWidget);
    expect(find.text('¡Estoy listo!'), findsOneWidget);
  });
}
