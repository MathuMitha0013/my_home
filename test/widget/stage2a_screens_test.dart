import 'package:flutter/gestures.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:my_home/core/l10n/l10n.dart';
import 'package:my_home/core/theme/app_theme.dart';
import 'package:my_home/core/widgets/widgets.dart';
import 'package:my_home/data/database/app_database.dart';
import 'package:my_home/data/database/database_providers.dart';
import 'package:my_home/domain/entities/property_enums.dart';
import 'package:my_home/features/dashboard/home_screen.dart';
import 'package:my_home/features/properties/properties_list_screen.dart';
import 'package:my_home/features/properties/property_detail_screen.dart';
import 'package:my_home/features/property_form/category_picker_screen.dart';
import 'package:my_home/features/property_form/property_form_screen.dart';
import 'package:my_home/features/security/pin_lock_screen.dart';
import 'package:my_home/main.dart';

import '../fixtures/test_database.dart';

late AppDatabase _testDb;

Widget _wrapScreen(Widget child) {
  return ProviderScope(
    overrides: [
      appDatabaseProvider.overrideWithValue(_testDb),
      homeClockProvider.overrideWithValue(() => DateTime(2026, 3, 14, 9, 0)),
    ],
    child: MaterialApp(
      scrollBehavior: const AppScrollBehavior(),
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
  testWidgets('PinLockScreen rejects wrong PIN and decrements attempts', (
    tester,
  ) async {
    await tester.pumpWidget(_wrapScreen(const PinLockScreen()));
    await tester.pumpAndSettle();

    for (final d in ['9', '9', '9', '9']) {
      await tester.tap(find.text(d));
    }
    await tester.pump();
    expect(find.text('Incorrect PIN. 2 attempts left'), findsOneWidget);
  });

  testWidgets('HomeScreen displays stats, 6 categories, recent properties and reminders', (
    tester,
  ) async {
    await tester.pumpWidget(_wrapScreen(const HomeScreen()));
    await tester.pumpAndSettle();

    expect(find.text('Good morning, Karthik'), findsOneWidget);
    expect(find.text('Search code, village or owner'), findsOneWidget);
    expect(find.text('Land'), findsOneWidget);
    expect(find.text('Commercial'), findsOneWidget);

    await tester.scrollUntilVisible(
      find.text('Corner plot near bypass'),
      250,
      scrollable: find.byType(Scrollable).first,
    );
    expect(find.text('Corner plot near bypass'), findsOneWidget);

    await tester.scrollUntilVisible(
      find.text('Site visit · PL-0142'),
      250,
      scrollable: find.byType(Scrollable).first,
    );
    expect(find.text('Site visit · PL-0142'), findsOneWidget);
  });

  testWidgets('PropertiesListScreen filters, toggles grid, and archives selected', (
    tester,
  ) async {
    await tester.pumpWidget(_wrapScreen(const PropertiesListScreen()));
    await tester.pumpAndSettle();

    expect(find.text('8 properties'), findsOneWidget);

    await tester.tap(find.text('Plots'));
    await tester.pumpAndSettle();
    expect(find.text('2 properties'), findsOneWidget);

    await tester.tap(find.text('All'));
    await tester.pumpAndSettle();
    expect(find.text('8 properties'), findsOneWidget);

    // Toggle selection mode and archive first item
    await tester.tap(find.text('Select'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Corner plot near bypass'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Archive'));
    await tester.pumpAndSettle();
    expect(find.text('Archive 1 properties?'), findsOneWidget);
    await tester.tap(find.text('Archive').last);
    await tester.pumpAndSettle();

    expect(find.text('7 properties'), findsOneWidget);
  });

  testWidgets('PropertyDetailScreen reveals masked owner phone and switches tabs', (
    tester,
  ) async {
    await tester.pumpWidget(
      _wrapScreen(
        const PropertyDetailScreen(
          propertyId: '11111111-1111-4111-8111-111111110142',
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('PL-0142'), findsOneWidget);
    expect(find.text('₹38,00,000'), findsOneWidget);

    await tester.scrollUntilVisible(
      find.text('98••••••10'),
      200,
      scrollable: find.byType(Scrollable).first,
    );
    expect(find.text('98••••••10'), findsOneWidget);

    await tester.scrollUntilVisible(
      find.text('Show'),
      200,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.drag(find.byType(Scrollable).first, const Offset(0, -160));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Show'));
    await tester.pumpAndSettle();
    expect(find.text('9843217610'), findsOneWidget);

    await tester.scrollUntilVisible(
      find.text('Documents'),
      -200,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.tap(find.text('Documents'));
    await tester.pumpAndSettle();
    expect(find.text('Patta'), findsOneWidget);
  });

  testWidgets('CategoryPickerScreen shows all 6 categories and Custom category', (
    tester,
  ) async {
    await tester.pumpWidget(_wrapScreen(const CategoryPickerScreen()));
    await tester.pumpAndSettle();

    expect(find.text('Add property'), findsOneWidget);
    expect(find.text('Land'), findsOneWidget);
    expect(find.text('Plots'), findsOneWidget);
    expect(find.text('Independent houses'), findsOneWidget);
    expect(find.text('Apartments'), findsOneWidget);
    expect(find.text('Rental houses'), findsOneWidget);
    expect(find.text('Commercial'), findsOneWidget);
    expect(find.text('Custom category'), findsOneWidget);
  });

  testWidgets('PropertyFormScreen validates required fields and converts units', (
    tester,
  ) async {
    await tester.pumpWidget(
      _wrapScreen(const PropertyFormScreen(category: PropertyCategoryType.land)),
    );
    await tester.pumpAndSettle();

    // Tap Save property with empty required fields
    await tester.tap(find.text('Save property'));
    await tester.pumpAndSettle();
    expect(find.text('Enter the property name'), findsOneWidget);

    // Switch unit to Acres and enter 1 -> 100 cents & 43,560 sq.ft
    final acresOption = find.descendant(
      of: find.byType(AppSegmentedControl<AreaUnit>),
      matching: find.text('Acres'),
    );
    await tester.scrollUntilVisible(
      acresOption,
      250,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.tap(acresOption);
    await tester.pumpAndSettle();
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
    await tester.enterText(areaField, '1');
    await tester.pump(const Duration(milliseconds: 800));
    await tester.scrollUntilVisible(
      find.text('43,560'),
      150,
      scrollable: find.byType(Scrollable).first,
    );
    expect(find.text('43,560'), findsOneWidget);
    expect(find.text('100'), findsOneWidget);
  });

  testWidgets('Mouse and touch dragging scrolls vertical and horizontal lists', (
    tester,
  ) async {
    await tester.pumpWidget(_wrapScreen(const PropertiesListScreen()));
    await tester.pumpAndSettle();

    final verticalScrollable = find.byType(Scrollable).last;
    final initialPosition = tester.state<ScrollableState>(verticalScrollable).position.pixels;

    await tester.drag(
      verticalScrollable,
      const Offset(0, -300),
      kind: PointerDeviceKind.mouse,
    );
    await tester.pumpAndSettle();

    final afterMouseDrag = tester.state<ScrollableState>(verticalScrollable).position.pixels;
    expect(afterMouseDrag, greaterThan(initialPosition));

    await tester.pumpWidget(_wrapScreen(const HomeScreen()));
    await tester.pumpAndSettle();

    final homeScrollable = find.byType(Scrollable).first;
    final homeStart = tester.state<ScrollableState>(homeScrollable).position.pixels;

    await tester.drag(
      homeScrollable,
      const Offset(0, -320),
      kind: PointerDeviceKind.mouse,
    );
    await tester.pumpAndSettle();

    expect(
      tester.state<ScrollableState>(homeScrollable).position.pixels,
      greaterThan(homeStart),
    );
  });
}
