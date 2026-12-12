import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:my_home/data/database/database_providers.dart';
import 'package:my_home/features/dashboard/home_screen.dart';
import 'package:my_home/main.dart';

import 'fixtures/test_database.dart';

void main() {
  testWidgets('MyHomeApp launches Splash, asks name on Welcome, skips PIN and enters Home directly', (
    WidgetTester tester,
  ) async {
    final db = await createTestDatabase(seeded: false);
    addTearDown(db.close);
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          appDatabaseProvider.overrideWithValue(db),
          homeClockProvider.overrideWithValue(() => DateTime(2026, 3, 14, 9, 0)),
        ],
        child: const MyHomeApp(),
      ),
    );

    // Splash renders MY HOME + tagline
    expect(find.text('MY HOME'), findsOneWidget);
    expect(
      find.text('Your Property. Your Records. Your Business.'),
      findsOneWidget,
    );

    // Advance past 1600ms splash timer to Welcome onboarding
    await tester.pump(const Duration(milliseconds: 1700));
    await tester.pumpAndSettle();
    expect(
      find.text('Keep every property record in one place'),
      findsOneWidget,
    );

    // Enter user name and tap Skip -> lands straight on Home Dashboard without PIN page
    await tester.enterText(find.byType(TextField).first, 'Priya');
    await tester.tap(find.text('Skip'));
    await tester.pumpAndSettle();
    expect(find.text('Enter PIN'), findsNothing);

    // Lands on Home Dashboard inside navigation shell with user's name
    expect(find.text('Good morning, Priya'), findsOneWidget);
    expect(find.text('Categories'), findsOneWidget);
    await tester.scrollUntilVisible(
      find.text('Recently added'),
      250,
      scrollable: find.byType(Scrollable).first,
    );
    expect(find.text('Recently added'), findsOneWidget);
  });
}
