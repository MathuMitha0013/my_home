import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:my_home/data/database/database_providers.dart';
import 'package:my_home/main.dart';

import 'fixtures/test_database.dart';

void main() {
  testWidgets('MyHomeApp launches Splash, advances to Welcome, PIN, and Home', (
    WidgetTester tester,
  ) async {
    final db = await createTestDatabase();
    addTearDown(db.close);
    await tester.pumpWidget(
      ProviderScope(
        overrides: [appDatabaseProvider.overrideWithValue(db)],
        child: const MyHomeApp(),
      ),
    );

    // Splash renders MY HOME + tagline
    expect(find.text('MY HOME'), findsOneWidget);
    expect(
      find.text('Your Property. Your Records. Your Business.'),
      findsOneWidget,
    );

    // Advance past 1600ms splash timer to Welcome
    await tester.pump(const Duration(milliseconds: 1700));
    await tester.pumpAndSettle();
    expect(
      find.text('Keep every property record in one place'),
      findsOneWidget,
    );

    // Skip to PIN Lock
    await tester.tap(find.text('Skip'));
    await tester.pumpAndSettle();
    expect(find.text('Enter PIN'), findsOneWidget);

    // Enter demo PIN 1234
    for (final d in ['1', '2', '3', '4']) {
      await tester.tap(find.text(d));
    }
    await tester.pumpAndSettle();

    // Lands on Home Dashboard inside navigation shell
    expect(find.text('Good morning, Karthik'), findsOneWidget);
    expect(find.text('Categories'), findsOneWidget);
    await tester.scrollUntilVisible(
      find.text('Recently added'),
      250,
      scrollable: find.byType(Scrollable).first,
    );
    expect(find.text('Recently added'), findsOneWidget);
  });
}
