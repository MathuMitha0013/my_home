import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:my_home/core/l10n/l10n.dart';
import 'package:my_home/core/theme/app_theme.dart';
import 'package:my_home/core/utils/area_converter.dart';
import 'package:my_home/data/daos/property_dao.dart';
import 'package:my_home/data/database/app_database.dart';
import 'package:my_home/data/database/database_providers.dart';
import 'package:my_home/domain/entities/property.dart';
import 'package:my_home/domain/entities/property_enums.dart';
import 'package:my_home/domain/services/property_search_service.dart';
import 'package:my_home/features/comparison/compare_screen.dart';
import 'package:my_home/features/search/providers/search_providers.dart';
import 'package:my_home/features/search/search_screen.dart';

import '../fixtures/test_database.dart';
import '../fixtures/test_seed.dart';

void main() {
  group('Stage 7 PropertySearchService advanced filters, sorts & 10k scale', () {
    const service = PropertySearchService();

    test('filters by area range with unit, facing, bank loan, legal docs, location & date range', () {
      final base = TestSeed.initialProperties;
      // Add an item with bankLoanAvailable=true and northEast facing & 3000 sq.ft
      final special = base[0].copyWith(
        id: 'prop-special',
        code: 'SP-0001',
        name: 'A1 Alpha Corner',
        city: 'Pollachi',
        village: 'Kinathukadavu',
        facing: PropertyFacing.northEast,
        areaSqFtX100: AreaConverter.toCanonicalSqFtX100(3000, AreaUnit.sqft),
        bankLoanAvailable: true,
        bankName: 'SBI',
        documents: const <String, DocumentStatus>{
          'patta': DocumentStatus.verified,
        },
        createdAtUtc: DateTime.utc(2026, 6, 1),
      );
      final all = <PropertyEntity>[...base, special];

      final res = service.search(
        properties: all,
        query: '',
        filters: PropertyFilterCriteria(
          locationQuery: 'pollachi',
          minAreaSqFtX100: AreaConverter.toCanonicalSqFtX100(2500, AreaUnit.sqft),
          maxAreaSqFtX100: AreaConverter.toCanonicalSqFtX100(3500, AreaUnit.sqft),
          facings: const <PropertyFacing>[PropertyFacing.northEast],
          bankLoanOnly: true,
          legalDocsAvailableOnly: true,
          addedFromUtc: DateTime.utc(2026, 5, 1),
        ),
        sortOrder: PropertySortOrder.oldest,
      );

      expect(res.length, 1);
      expect(res.first.code, 'SP-0001');

      final byOldest = service.search(
        properties: all,
        query: '',
        filters: PropertyFilterCriteria.empty,
        sortOrder: PropertySortOrder.oldest,
      );
      final byName = service.search(
        properties: all,
        query: '',
        filters: PropertyFilterCriteria.empty,
        sortOrder: PropertySortOrder.nameAscending,
      );
      expect(
        byOldest.first.createdAtUtc.isBefore(byOldest.last.createdAtUtc) ||
            byOldest.first.createdAtUtc == byOldest.last.createdAtUtc,
        isTrue,
      );
      expect(byName.first.name, '2 BHK independent house');
    });

    test('searches and filters 10,000 properties in under 500ms', () {
      final template = TestSeed.initialProperties.first;
      final largeDataset = List<PropertyEntity>.generate(10000, (i) {
        return template.copyWith(
          id: 'bulk-$i',
          code: 'MH-2026-${(i + 1).toString().padLeft(5, '0')}',
          name: i == 9876 ? 'Sulur Gold Corner Plot' : 'Plot Parcel $i',
          village: i % 5 == 0 ? 'Sulur' : 'Annur',
          district: i % 2 == 0 ? 'Coimbatore' : 'Erode',
          facing: i % 2 == 0 ? PropertyFacing.east : PropertyFacing.north,
          bankLoanAvailable: i % 3 == 0,
          askingPricePaise: (20 + (i % 80)) * 10000000,
        );
      }, growable: false);

      final sw = Stopwatch()..start();
      final matches = service.search(
        properties: largeDataset,
        query: 'Sulur Gold',
        filters: const PropertyFilterCriteria(
          districts: <String>['Coimbatore'],
          bankLoanOnly: true,
          facings: <PropertyFacing>[PropertyFacing.east],
        ),
        sortOrder: PropertySortOrder.priceLowToHigh,
      );
      sw.stop();

      expect(matches.length, 1);
      expect(matches.first.code, 'MH-2026-09877');
      expect(sw.elapsedMilliseconds, lessThan(500));
    });

    test('PropertyComparisonMetrics computes water, electricity, and row differences', () {
      final a = TestSeed.initialProperties[0].copyWith(
        facilities: const <String>['Water', 'Electricity'],
      );
      final b = TestSeed.initialProperties[1].copyWith(
        facilities: const <String>['Road access'],
      );
      final metrics = PropertyComparisonMetrics.compute([a, b]);
      expect(metrics.waterAvailable, [true, false]);
      expect(metrics.electricityAvailable, [true, false]);
      expect(PropertyComparisonMetrics.valuesDiffer(['East', 'North']), isTrue);
      expect(PropertyComparisonMetrics.valuesDiffer(['East', 'East']), isFalse);
    });
  });

  group('Stage 7 SearchScreen paging & CompareScreen UI', () {
    late AppDatabase db;

    setUp(() async {
      db = await createTestDatabase();
    });

    tearDown(() async {
      await db.close();
    });

    testWidgets('SearchScreen paginates >25 results with Show more button', (
      tester,
    ) async {
      final dao = PropertyDao(db);
      final template = TestSeed.initialProperties.first;
      for (var i = 0; i < 25; i++) {
        await dao.savePropertyGraph(
          template.copyWith(
            id: '',
            code: '',
            name: 'Paging Plot ${i + 1}',
            village: 'Sulur',
          ),
        );
      }

      await tester.pumpWidget(
        ProviderScope(
          overrides: [appDatabaseProvider.overrideWithValue(db)],
          child: MaterialApp(
            theme: AppTheme.light,
            supportedLocales: AppLocalizations.supportedLocales,
            localizationsDelegates: appLocalizationsDelegates,
            home: const SearchScreen(),
          ),
        ),
      );
      await tester.pumpAndSettle();

      await tester.enterText(find.byType(TextField), 'Sulur');
      await tester.pump(const Duration(milliseconds: 350));
      await tester.pumpAndSettle();

      expect(find.text('26 results'), findsOneWidget);
      await tester.scrollUntilVisible(
        find.text('Show more (1 left)'),
        500,
        scrollable: find.byType(Scrollable).last,
      );
      expect(find.text('Show more (1 left)'), findsOneWidget);

      await tester.tap(find.text('Show more (1 left)'));
      await tester.pumpAndSettle();
      expect(find.text('Show more (1 left)'), findsNothing);
    });

    testWidgets('CompareScreen renders Road width, Water, Electricity, Bank loan & Differences only toggle', (
      tester,
    ) async {
      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            appDatabaseProvider.overrideWithValue(db),
            compareSelectionProvider.overrideWith(
              () => _PresetCompareNotifier([
                TestSeed.initialProperties[0].id,
                TestSeed.initialProperties[1].id,
              ]),
            ),
          ],
          child: MaterialApp(
            theme: AppTheme.light,
            supportedLocales: AppLocalizations.supportedLocales,
            localizationsDelegates: appLocalizationsDelegates,
            home: const CompareScreen(),
          ),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.text('Road width'), findsOneWidget);
      expect(find.text('Water'), findsOneWidget);
      expect(find.text('Electricity'), findsOneWidget);
      expect(find.text('Bank loan'), findsOneWidget);
      expect(find.text('Differences only'), findsOneWidget);

      await tester.tap(find.text('Differences only'));
      await tester.pumpAndSettle();
      // Status is identical (Available vs Reserved differs, Category differs, etc.)
      expect(find.text('Compare (2)'), findsOneWidget);
    });
  });
}

class _PresetCompareNotifier extends CompareSelectionNotifier {
  _PresetCompareNotifier(this._preset);
  final List<String> _preset;

  @override
  List<String> build() => _preset;
}
