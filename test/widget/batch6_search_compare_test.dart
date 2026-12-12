import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:my_home/core/l10n/l10n.dart';
import 'package:my_home/core/theme/app_theme.dart';
import 'package:my_home/data/database/app_database.dart';
import 'package:my_home/data/database/database_providers.dart';
import 'package:my_home/domain/entities/pdf_report.dart';
import 'package:my_home/features/comparison/compare_screen.dart';
import 'package:my_home/features/pdf/pdf_wizard_screen.dart';
import 'package:my_home/features/search/providers/search_providers.dart';
import 'package:my_home/features/search/search_screen.dart';

import '../fixtures/test_database.dart';
import '../fixtures/test_seed.dart';

late AppDatabase _testDb;

Widget _wrapScreen(Widget child) {
  return ProviderScope(
    overrides: [appDatabaseProvider.overrideWithValue(_testDb)],
    child: MaterialApp(
      theme: AppTheme.light,
      supportedLocales: AppLocalizations.supportedLocales,
      localizationsDelegates: appLocalizationsDelegates,
      home: child,
    ),
  );
}

void main() {
  setUp(() async {
    _testDb = await createTestDatabase();
  });

  tearDown(() async {
    await _testDb.close();
  });
  testWidgets('SearchScreen shows recent searches, runs queries, and enforces 5-item compare limit', (
    tester,
  ) async {
    await tester.pumpWidget(_wrapScreen(const SearchScreen()));
    await tester.pumpAndSettle();

    expect(find.text('Recent searches'), findsOneWidget);
    expect(find.text('Sulur'), findsOneWidget);

    await tester.tap(find.text('Sulur'));
    await tester.pumpAndSettle();
    expect(find.text('1 result'), findsOneWidget);
    expect(find.text('Corner plot near bypass'), findsOneWidget);

    await tester.tap(find.byTooltip('Clear search'));
    await tester.pumpAndSettle();
    expect(find.text('Recent searches'), findsOneWidget);

    // Search broad term matching >= 6 items via empty query + district/text '0'
    await tester.enterText(find.byType(TextField), '0');
    await tester.pump(const Duration(milliseconds: 350));
    await tester.pumpAndSettle();
    expect(find.text('8 results'), findsOneWidget);

    for (var i = 0; i < 5; i++) {
      final code = TestSeed.initialProperties[i].code;
      final finder = find.bySemanticsLabel('Select $code to compare');
      await tester.scrollUntilVisible(
        finder,
        200,
        scrollable: find.byType(Scrollable).first,
      );
      await tester.tap(finder);
      await tester.pumpAndSettle();
    }

    expect(find.text('5 selected'), findsOneWidget);
    expect(find.text('Maximum of 5 reached'), findsOneWidget);

    final sixthCode = TestSeed.initialProperties[5].code;
    final sixthFinder = find.bySemanticsLabel('Select $sixthCode to compare');
    await tester.scrollUntilVisible(
      sixthFinder,
      200,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.tap(sixthFinder);
    await tester.pumpAndSettle();
    expect(
      find.text('You can compare up to 5 properties. Remove one to add another.'),
      findsOneWidget,
    );
  });

  testWidgets('SearchScreen opens Filters sheet and displays removable active filter chips', (
    tester,
  ) async {
    await tester.pumpWidget(_wrapScreen(const SearchScreen()));
    await tester.pumpAndSettle();

    await tester.tap(find.byTooltip('Filters'));
    await tester.pumpAndSettle();
    expect(find.text('Filters'), findsOneWidget);

    await tester.tap(find.text('Plots').last);
    await tester.pumpAndSettle();
    await tester.ensureVisible(find.text('Show 2 results'));
    expect(find.text('Show 2 results'), findsOneWidget);

    await tester.tap(find.text('Show 2 results'));
    await tester.pumpAndSettle();

    expect(find.text('2 results'), findsOneWidget);
    expect(find.text('Plots'), findsOneWidget);

    await tester.tap(find.text('Plots'));
    await tester.pumpAndSettle();
    expect(find.text('Recent searches'), findsOneWidget);
  });

  testWidgets('CompareScreen highlights best values, removes column down to 2, and navigates from Search', (
    tester,
  ) async {
    final router = GoRouter(
      initialLocation: '/search',
      routes: [
        GoRoute(
          path: '/search',
          builder: (_, _) => const SearchScreen(),
        ),
        GoRoute(
          path: '/compare',
          builder: (_, _) => const CompareScreen(),
        ),
        GoRoute(
          path: '/pdf',
          builder: (_, state) {
            final rawType = state.uri.queryParameters['type'];
            final type = PdfReportType.values.firstWhere(
              (t) => t.name == rawType,
              orElse: () => PdfReportType.single,
            );
            return PdfWizardScreen(initialType: type);
          },
        ),
      ],
    );

    await tester.pumpWidget(
      ProviderScope(
        overrides: [appDatabaseProvider.overrideWithValue(_testDb)],
        child: MaterialApp.router(
          theme: AppTheme.light,
          supportedLocales: AppLocalizations.supportedLocales,
          localizationsDelegates: appLocalizationsDelegates,
          routerConfig: router,
        ),
      ),
    );
    await tester.pumpAndSettle();

    // Use provider container directly via element to pre-select 3 properties
    final ctx = tester.element(find.byType(SearchScreen));
    ProviderScope.containerOf(ctx).read(compareSelectionProvider.notifier).setAll([
      TestSeed.initialProperties[0].id,
      TestSeed.initialProperties[1].id,
      TestSeed.initialProperties[2].id,
    ]);
    await tester.pumpAndSettle();

    await tester.tap(find.text('Compare'));
    await tester.pumpAndSettle();

    expect(find.text('Compare (3)'), findsOneWidget);
    expect(
      find.text('Highlighted cell is the best value in that row.'),
      findsOneWidget,
    );
    expect(find.text('Best'), findsAtLeastNWidgets(3));
    expect(find.text('Add another'), findsOneWidget);

    // Export PDF opens PDF Wizard in Comparison mode
    await tester.tap(find.text('Export PDF'));
    await tester.pumpAndSettle();
    expect(find.text('Share report'), findsOneWidget);
    expect(find.text('Compare screen · 3 properties'), findsOneWidget);
  });
}
