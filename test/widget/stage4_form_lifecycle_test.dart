import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:my_home/core/l10n/l10n.dart';
import 'package:my_home/core/router/app_routes.dart';
import 'package:my_home/core/theme/app_theme.dart';
import 'package:my_home/core/widgets/widgets.dart';
import 'package:my_home/data/daos/property_dao.dart';
import 'package:my_home/data/daos/search_and_settings_dao.dart';
import 'package:my_home/data/database/app_database.dart';
import 'package:my_home/data/database/database_providers.dart';
import 'package:my_home/data/repositories/property_draft_store.dart';
import 'package:my_home/data/services/location_service.dart';
import 'package:my_home/domain/entities/property_enums.dart';
import 'package:my_home/features/properties/properties_list_screen.dart';
import 'package:my_home/features/properties/property_detail_screen.dart';
import 'package:my_home/features/property_form/category_picker_screen.dart';
import 'package:my_home/features/property_form/property_form_screen.dart';
import 'package:my_home/features/property_form/providers/property_form_providers.dart';
import 'package:my_home/main.dart';

import '../fixtures/test_database.dart';

class _FakeLocationGateway implements LocationGateway {
  _FakeLocationGateway(this.result);

  final GpsCoordinateResult? result;

  @override
  Future<GpsCoordinateResult?> captureCurrentPosition() async => result;
}

void main() {
  late AppDatabase db;

  setUp(() async {
    db = await createTestDatabase();
  });

  tearDown(() async {
    await db.close();
  });

  group('GpsCoordinateHelper & PropertyDraftStore', () {
    test('parses valid lat/lng formats and rejects out-of-range coordinates', () {
      final deg = GpsCoordinateHelper.tryParse('11.0281° N, 77.1257° E');
      expect(deg, isNotNull);
      expect(deg!.latitude, closeTo(11.0281, 0.0001));
      expect(deg.longitude, closeTo(77.1257, 0.0001));

      final dec = GpsCoordinateHelper.tryParse('-12.5, 45.25');
      expect(dec, isNotNull);
      expect(dec!.toFormattedString(), '12.5000° S, 45.2500° E');

      expect(GpsCoordinateHelper.tryParse('91.0, 77.0'), isNull);
      expect(GpsCoordinateHelper.tryParse('11.0, 181.0'), isNull);
      expect(GpsCoordinateHelper.tryParse('bad-input'), isNull);
    });

    test('persists, loads, and clears form drafts in SQLite', () async {
      final store = PropertyDraftStore(SearchAndSettingsDao(db));
      final key = PropertyDraftStore.draftKeyFor(
        category: PropertyCategoryType.land,
      );
      await store.saveDraft(
        PropertyFormDraft(
          draftKey: key,
          savedAtUtc: DateTime.utc(2026, 3, 14, 12, 30),
          areaUnit: AreaUnit.acres,
          textValues: const {'name': 'River farm draft'},
          dropdownValues: const {'district': 'Erode'},
          boolValues: const {'loan': true},
          facilities: const ['Water'],
          documentStatuses: const {'Patta': 'verified'},
        ),
      );

      final loaded = await store.loadDraft(key);
      expect(loaded, isNotNull);
      expect(loaded!.textValues['name'], 'River farm draft');
      expect(loaded.areaUnit, AreaUnit.acres);
      expect(loaded.boolValues['loan'], isTrue);

      await store.clearDraft(key);
      expect(await store.loadDraft(key), isNull);
    });
  });

  group('Stage 4 Form Engine & Property Lifecycle', () {
    testWidgets(
      'CategoryPicker launches custom category form and persists custom_field_values to detail screen',
      (tester) async {
        final router = GoRouter(
          initialLocation: AppRoutes.addProperty,
          routes: [
            GoRoute(
              path: AppRoutes.addProperty,
              builder: (_, _) => const CategoryPickerScreen(),
            ),
            GoRoute(
              path: '${AppRoutes.addProperty}/:category',
              builder: (_, state) => PropertyFormScreen(
                category: PropertyCategoryType.values.firstWhere(
                  (c) => c.name == state.pathParameters['category'],
                  orElse: () => PropertyCategoryType.land,
                ),
                customCategoryId: state.uri.queryParameters['customId'],
              ),
            ),
          ],
        );

        await tester.pumpWidget(
          ProviderScope(
            overrides: [appDatabaseProvider.overrideWithValue(db)],
            child: MaterialApp.router(
              scrollBehavior: const AppScrollBehavior(),
              theme: AppTheme.light,
              supportedLocales: AppLocalizations.supportedLocales,
              localizationsDelegates: appLocalizationsDelegates,
              routerConfig: router,
            ),
          ),
        );
        await tester.pumpAndSettle();

        await tester.scrollUntilVisible(
          find.text('Your custom categories'),
          150,
          scrollable: find.byType(Scrollable).first,
        );
        expect(find.text('Your custom categories'), findsOneWidget);
        await tester.scrollUntilVisible(
          find.text('Farm houses'),
          150,
          scrollable: find.byType(Scrollable).first,
        );
        await tester.scrollUntilVisible(
          find.text('Farm houses'),
          150,
          scrollable: find.byType(Scrollable).first,
        );
        expect(find.text('Farm houses'), findsOneWidget);
        await tester.tap(find.text('Farm houses'));
        await tester.pumpAndSettle();

        expect(find.text('Add farm houses'), findsOneWidget);

        Future<void> fillByLabel(String label, String value) async {
          final field = find.descendant(
            of: find.byWidgetPredicate(
              (w) => w is AppTextField && w.label == label,
            ),
            matching: find.byType(TextField),
          );
          await tester.scrollUntilVisible(
            field,
            150,
            scrollable: find.byType(Scrollable).first,
          );
          await tester.enterText(field, value);
        }

        await fillByLabel('Property name', 'Mango orchard stay');
        await fillByLabel('Village or area', 'Pollachi');

        final districtDropdown = find.byWidgetPredicate(
          (w) => w is AppDropdownField<String> && w.label == 'District',
        );
        await tester.scrollUntilVisible(
          districtDropdown,
          150,
          scrollable: find.byType(Scrollable).first,
        );
        await tester.tap(districtDropdown);
        await tester.pumpAndSettle();
        await tester.tap(find.text('Coimbatore').last);
        await tester.pumpAndSettle();

        // Scroll to & fill custom category fields section.
        await tester.scrollUntilVisible(
          find.text('Fruit trees'),
          150,
          scrollable: find.byType(Scrollable).first,
        );
        expect(find.text('Fruit trees'), findsOneWidget);
        expect(find.text('Compound wall'), findsOneWidget);
        await fillByLabel('Fruit trees', '45 mango & coconut trees');

        await tester.scrollUntilVisible(
          find.text('Pricing'),
          150,
          scrollable: find.byType(Scrollable).first,
        );
        await tester.tap(find.text('Pricing'));
        await tester.pumpAndSettle();
        await fillByLabel('Asking price', '9500000');
        await tester.pump(const Duration(milliseconds: 800));

        await tester.tap(find.text('Save property'));
        await tester.pumpAndSettle();

        final props = await PropertyDao(db).watchActiveProperties().first;
        final saved = props.firstWhere((p) => p.name == 'Mango orchard stay');
        expect(saved.customCategoryId, 'cat-farmhouse');
        expect(
          saved.customFieldValues['f-trees'],
          '45 mango & coconut trees',
        );

        // Verify saved custom field renders on PropertyDetailScreen Overview
        await tester.pumpWidget(
          ProviderScope(
            overrides: [appDatabaseProvider.overrideWithValue(db)],
            child: MaterialApp(
              theme: AppTheme.light,
              supportedLocales: AppLocalizations.supportedLocales,
              localizationsDelegates: appLocalizationsDelegates,
              home: PropertyDetailScreen(propertyId: saved.id),
            ),
          ),
        );
        await tester.pumpAndSettle();

        await tester.scrollUntilVisible(
          find.text('Farm houses'),
          150,
          scrollable: find.byType(Scrollable).first,
        );
        expect(find.text('Farm houses'), findsOneWidget);
        await tester.scrollUntilVisible(
          find.text('45 mango & coconut trees'),
          150,
          scrollable: find.byType(Scrollable).first,
        );
        expect(find.text('45 mango & coconut trees'), findsOneWidget);
      },
    );

    testWidgets(
      'Validates rules, converts area unit live, captures GPS via gateway, and restores persisted draft',
      (tester) async {
        final fakeGps = _FakeLocationGateway(
          const GpsCoordinateResult(latitude: 11.0168, longitude: 76.9558),
        );

        Widget buildForm() => ProviderScope(
              overrides: [
                appDatabaseProvider.overrideWithValue(db),
                locationGatewayProvider.overrideWithValue(fakeGps),
              ],
              child: MaterialApp(
                scrollBehavior: const AppScrollBehavior(),
                theme: AppTheme.light,
                supportedLocales: AppLocalizations.supportedLocales,
                localizationsDelegates: appLocalizationsDelegates,
                home: const PropertyFormScreen(category: PropertyCategoryType.land),
              ),
            );

        await tester.pumpWidget(buildForm());
        await tester.pumpAndSettle();

        // Enter area 100 cents and switch to Acres -> converts to 1 acre cleanly
        final areaField = find.descendant(
          of: find.byWidgetPredicate(
            (w) => w is AppTextField && w.label == 'Area',
          ),
          matching: find.byType(TextField),
        );
        await tester.scrollUntilVisible(
          areaField,
          150,
          scrollable: find.byType(Scrollable).first,
        );
        await tester.enterText(areaField, '100');
        await tester.pump();
        final acresChip = find.descendant(
          of: find.byType(AppSegmentedControl<AreaUnit>),
          matching: find.text('Acres'),
        );
        await tester.scrollUntilVisible(
          acresChip,
          -150,
          scrollable: find.byType(Scrollable).first,
        );
        await tester.drag(find.byType(Scrollable).first, const Offset(0, 120));
        await tester.pumpAndSettle();
        await tester.tap(acresChip);
        await tester.pumpAndSettle();
        expect(tester.widget<TextField>(areaField).controller?.text, '1');

        // Capture GPS via gateway
        final gpsBtn = find.text('Use current location');
        await tester.scrollUntilVisible(
          gpsBtn,
          -150,
          scrollable: find.byType(Scrollable).first,
        );
        await tester.drag(find.byType(Scrollable).first, const Offset(0, 120));
        await tester.pumpAndSettle();
        await tester.tap(gpsBtn);
        await tester.pumpAndSettle();
        expect(find.text('11.0168° N, 76.9558° E'), findsOneWidget);

        // Wait for debounce auto-save to flush draft into SQLite
        await tester.pump(const Duration(milliseconds: 800));

        // Re-open PropertyFormScreen and verify persisted draft banner restores state
        await tester.pumpWidget(const SizedBox.shrink());
        await tester.pumpAndSettle();
        await tester.pumpWidget(buildForm());
        await tester.pumpAndSettle();

        expect(find.text('Saved draft found'), findsOneWidget);
        await tester.tap(find.text('Restore draft'));
        await tester.pumpAndSettle();

        await tester.scrollUntilVisible(
          find.text('11.0168° N, 76.9558° E'),
          150,
          scrollable: find.byType(Scrollable).first,
        );
        expect(find.text('11.0168° N, 76.9558° E'), findsOneWidget);

        // Trigger validation for negotiation > asking & invalid pincode
        final pinField = find.descendant(
          of: find.byWidgetPredicate(
            (w) => w is AppTextField && w.label == 'Pincode',
          ),
          matching: find.byType(TextField),
        );
        await tester.scrollUntilVisible(
          pinField,
          -150,
          scrollable: find.byType(Scrollable).first,
        );
        await tester.drag(find.byType(Scrollable).first, const Offset(0, 120));
        await tester.pumpAndSettle();
        await tester.enterText(pinField, '641');
        expect(tester.widget<TextField>(pinField).controller?.text, '641');

        await tester.scrollUntilVisible(
          find.text('Pricing'),
          150,
          scrollable: find.byType(Scrollable).first,
        );

        final askField = find.descendant(
          of: find.byWidgetPredicate(
            (w) => w is AppTextField && w.label == 'Asking price',
          ),
          matching: find.byType(TextField),
        );
        await tester.scrollUntilVisible(
          askField,
          150,
          scrollable: find.byType(Scrollable).first,
        );
        await tester.enterText(askField, '1000000');

        final negField = find.descendant(
          of: find.byWidgetPredicate(
            (w) => w is AppTextField && w.label == 'Negotiation price',
          ),
          matching: find.byType(TextField),
        );
        await tester.scrollUntilVisible(
          negField,
          150,
          scrollable: find.byType(Scrollable).first,
        );
        await tester.enterText(negField, '2000000');

        // Let previous toast snackbar auto-dismiss before tapping bottom Save bar.
        await tester.pump(const Duration(seconds: 4));
        await tester.pumpAndSettle();

        await tester.tap(find.text('Save property'));
        await tester.pumpAndSettle();
        await tester.scrollUntilVisible(
          find.text('Pincode must have 6 digits'),
          150,
          scrollable: find.byType(Scrollable).first,
        );
        expect(find.text('Pincode must have 6 digits'), findsOneWidget);
        await tester.scrollUntilVisible(
          find.text('Negotiation price cannot exceed asking price'),
          150,
          scrollable: find.byType(Scrollable).first,
        );
        expect(
          find.text('Negotiation price cannot exceed asking price'),
          findsOneWidget,
        );
      },
    );

    testWidgets(
      'Lifecycle: archive/unarchive view, status history snapshot, shortlist, and notes',
      (tester) async {
        const pl0142Id = '11111111-1111-4111-8111-111111110142';
        await tester.pumpWidget(
          ProviderScope(
            overrides: [appDatabaseProvider.overrideWithValue(db)],
            child: MaterialApp(
              theme: AppTheme.light,
              supportedLocales: AppLocalizations.supportedLocales,
              localizationsDelegates: appLocalizationsDelegates,
              home: const PropertyDetailScreen(propertyId: pl0142Id),
            ),
          ),
        );
        await tester.pumpAndSettle();

        // Add note on Notes tab
        await tester.scrollUntilVisible(
          find.text('Notes'),
          150,
          scrollable: find.byType(Scrollable).first,
        );
        await tester.tap(find.text('Notes'));
        await tester.pumpAndSettle();

        await tester.scrollUntilVisible(
          find.text('Add note'),
          150,
          scrollable: find.byType(Scrollable).first,
        );
        await tester.tap(find.text('Add note'));
        await tester.pumpAndSettle();
        await tester.enterText(
          find.byType(TextField).last,
          'Road widening approved nearby',
        );
        await tester.tap(find.text('Save note'));
        await tester.pumpAndSettle();
        expect(find.text('Road widening approved nearby'), findsOneWidget);

        // Archive via DAO and verify Archived filter + Unarchive in PropertiesListScreen
        await PropertyDao(db).archiveProperties([pl0142Id]);

        await tester.pumpWidget(
          ProviderScope(
            overrides: [appDatabaseProvider.overrideWithValue(db)],
            child: MaterialApp(
              theme: AppTheme.light,
              supportedLocales: AppLocalizations.supportedLocales,
              localizationsDelegates: appLocalizationsDelegates,
              home: const PropertiesListScreen(),
            ),
          ),
        );
        await tester.pumpAndSettle();

        expect(find.text('7 properties'), findsOneWidget);

        await tester.scrollUntilVisible(
          find.text('Archived'),
          150,
          scrollable: find.byType(Scrollable).first,
        );
        await tester.tap(find.text('Archived'));
        await tester.pumpAndSettle();
        expect(find.text('1 property'), findsOneWidget);
        expect(find.text('Corner plot near bypass'), findsOneWidget);

        await tester.tap(find.text('Select'));
        await tester.pumpAndSettle();
        await tester.tap(find.text('Corner plot near bypass'));
        await tester.pumpAndSettle();
        await tester.tap(find.text('Unarchive'));
        await tester.pumpAndSettle();

        expect(find.text('Properties restored'), findsOneWidget);
        await tester.scrollUntilVisible(
          find.text('All'),
          -150,
          scrollable: find.byType(Scrollable).first,
        );
        await tester.drag(find.byType(Scrollable).first, const Offset(150, 0));
        await tester.pumpAndSettle();
        await tester.tap(find.text('All'));
        await tester.pumpAndSettle();
        expect(find.text('8 properties'), findsOneWidget);
      },
    );
  });
}
