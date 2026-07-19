import 'package:ato_tuku/app/app.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('app shell renders the three feature destinations',
      (tester) async {
    // No Firebase / dotenv setup: the app must boot on defaults
    // (firebaseReady=false → in-memory inventory, no API key → banner).
    await tester.pumpWidget(const ProviderScope(child: AtoTukuApp()));
    await tester.pumpAndSettle();

    expect(find.text('献立'), findsOneWidget);
    expect(find.text('レシピ画像'), findsOneWidget);
    expect(find.text('在庫'), findsOneWidget);
    expect(find.text('献立プランナー'), findsOneWidget);
  });
}
