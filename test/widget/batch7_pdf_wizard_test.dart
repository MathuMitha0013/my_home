import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:my_home/core/l10n/l10n.dart';
import 'package:my_home/core/theme/app_theme.dart';
import 'package:my_home/data/database/app_database.dart';
import 'package:my_home/data/database/database_providers.dart';
import 'package:my_home/domain/entities/pdf_report.dart';
import 'package:my_home/features/pdf/pdf_wizard_screen.dart';
import 'package:my_home/features/search/providers/search_providers.dart';

import '../fixtures/test_database.dart';
import '../fixtures/test_seed.dart';

late AppDatabase _testDb;

Widget _wrapWizard({
  String? propertyId,
  PdfReportType initialType = PdfReportType.single,
  ThemeData? theme,
  List<String> compareIds = const [],
}) {
  return ProviderScope(
    overrides: [appDatabaseProvider.overrideWithValue(_testDb)],
    child: MaterialApp(
      theme: theme ?? AppTheme.light,
      supportedLocales: AppLocalizations.supportedLocales,
      localizationsDelegates: appLocalizationsDelegates,
      home: Builder(
        builder: (context) {
          if (compareIds.isNotEmpty) {
            WidgetsBinding.instance.addPostFrameCallback((_) {
              ProviderScope.containerOf(context)
                  .read(compareSelectionProvider.notifier)
                  .setAll(compareIds);
            });
          }
          return PdfWizardScreen(
            propertyId: propertyId,
            initialType: initialType,
          );
        },
      ),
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

  final pl0142Id = TestSeed.initialProperties.first.id;

  testWidgets('PdfWizardScreen walks through 4 steps for Single property and excludes private fields', (
    tester,
  ) async {
    await tester.pumpWidget(_wrapWizard(propertyId: pl0142Id));
    await tester.pumpAndSettle();

    expect(find.text('Share report'), findsOneWidget);
    expect(find.text('Step 1 of 4 · Report type'), findsOneWidget);
    expect(find.text('From PL-0142 · Corner plot near bypass'), findsOneWidget);

    await tester.tap(find.text('Continue'));
    await tester.pumpAndSettle();
    expect(find.text('Step 2 of 4 · Fields'), findsOneWidget);
    expect(find.text('Private fields'), findsOneWidget);
    expect(
      find.text(
        'Owner contact, internal remarks, negotiation price and brokerage are never included in customer PDFs. Choose the Internal report type if you need them.',
      ),
      findsOneWidget,
    );

    await tester.tap(find.text('Continue'));
    await tester.pumpAndSettle();
    expect(find.text('Step 3 of 4 · Photos'), findsOneWidget);
    expect(find.text('Choose photos'), findsOneWidget);

    await tester.tap(find.text('Continue'));
    await tester.pumpAndSettle();
    expect(find.text('Step 4 of 4 · Preview'), findsOneWidget);
    expect(find.text('Page 1 of 2'), findsOneWidget);
    expect(find.text('PL-0142-report.pdf · 2 pages'), findsOneWidget);

    await tester.tap(find.byTooltip('Next page'));
    await tester.pumpAndSettle();
    expect(find.text('Page 2 of 2'), findsOneWidget);

    // Open share confirmation sheet
    await tester.tap(find.text('Share report').last);
    await tester.pumpAndSettle();
    expect(find.text('Not included'), findsOneWidget);
    expect(find.text('Choose app'), findsOneWidget);
  });

  testWidgets('PdfWizardScreen Internal report enforces CONFIDENTIAL watermark and share acknowledgement', (
    tester,
  ) async {
    await tester.pumpWidget(
      _wrapWizard(propertyId: pl0142Id, theme: AppTheme.dark),
    );
    await tester.pumpAndSettle();

    await tester.tap(find.text('Internal'));
    await tester.pumpAndSettle();
    expect(
      find.text(
        'Internal reports include owner contact and private remarks. Do not share them with customers.',
      ),
      findsOneWidget,
    );

    // Advance to Preview
    await tester.tap(find.text('Continue'));
    await tester.pumpAndSettle();
    expect(
      find.text('This report is marked CONFIDENTIAL on every page.'),
      findsOneWidget,
    );

    await tester.tap(find.text('Continue'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Continue'));
    await tester.pumpAndSettle();

    expect(find.text('CONFIDENTIAL · INTERNAL USE ONLY'), findsOneWidget);
    expect(
      find.text('PL-0142-internal-CONFIDENTIAL.pdf · 2 pages'),
      findsOneWidget,
    );

    // Open Share sheet and verify Choose app requires acknowledgement checkbox
    await tester.tap(find.text('Share report').last);
    await tester.pumpAndSettle();
    expect(
      find.text('Marked CONFIDENTIAL. It includes owner contact and internal remarks.'),
      findsOneWidget,
    );
    await tester.ensureVisible(
      find.text('I understand this report is for internal use only'),
    );
    await tester.tap(find.text('I understand this report is for internal use only'));
    await tester.pumpAndSettle();
    await tester.ensureVisible(find.text('Choose app'));
    await tester.tap(find.text('Choose app'));
    await tester.pumpAndSettle();
  });

  testWidgets('PdfWizardScreen Comparison mode renders compare preview cleanly', (
    tester,
  ) async {
    await tester.pumpWidget(
      _wrapWizard(
        initialType: PdfReportType.compare,
        compareIds: TestSeed.initialProperties.take(3).map((e) => e.id).toList(),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Compare screen · 3 properties'), findsOneWidget);
    await tester.tap(find.text('Continue'));
    await tester.pumpAndSettle();
    expect(find.text('Rows to show'), findsOneWidget);

    await tester.tap(find.text('Continue'));
    await tester.pumpAndSettle();
    expect(
      find.text(
        'Comparison reports use the cover photo of each property. No photo selection is needed.',
      ),
      findsOneWidget,
    );

    await tester.tap(find.text('Continue'));
    await tester.pumpAndSettle();
    expect(find.text('Comparison of 3 properties'), findsOneWidget);
    expect(find.text('Comparison-3-properties.pdf · 1 page'), findsOneWidget);
  });
}
