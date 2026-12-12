import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:my_home/core/l10n/l10n.dart';
import 'package:my_home/core/theme/app_theme.dart';
import 'package:my_home/data/database/app_database.dart';
import 'package:my_home/data/database/database_providers.dart';
import 'package:my_home/features/customers/contact_form_screen.dart';
import 'package:my_home/features/customers/contacts_list_screen.dart';
import 'package:my_home/features/customers/customer_detail_screen.dart';
import 'package:my_home/features/customers/owner_detail_screen.dart';

import '../fixtures/test_database.dart';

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
  testWidgets('ContactsListScreen toggles Customers and Owners segments', (
    tester,
  ) async {
    await tester.pumpWidget(_wrapScreen(const ContactsListScreen()));
    await tester.pumpAndSettle();

    expect(find.text('Contacts'), findsOneWidget);
    expect(find.text('Murugan K'), findsOneWidget);
    expect(find.text('Add customer'), findsOneWidget);

    await tester.tap(find.text('Owners'));
    await tester.pumpAndSettle();

    expect(find.text('Selvaraj M'), findsOneWidget);
    expect(find.text('Perundurai, Erode · 98••••••10'), findsOneWidget);
    expect(find.text('2 properties'), findsNWidgets(2));
    expect(find.text('Add owner'), findsOneWidget);
  });

  testWidgets('CustomerDetailScreen switches Overview, Requirements, Matches tabs and saves Weights', (
    tester,
  ) async {
    await tester.pumpWidget(
      _wrapScreen(const CustomerDetailScreen(customerId: 'cust-2')),
    );
    await tester.pumpAndSettle();

    expect(find.text('Priya S'), findsOneWidget);
    expect(find.text('98760 34512'), findsOneWidget);

    await tester.tap(find.text('Requirements'));
    await tester.pumpAndSettle();
    expect(find.text('Independent houses'), findsOneWidget);
    expect(find.text('₹60,00,000 to ₹90,00,000'), findsOneWidget);

    await tester.tap(find.text('Matches'));
    await tester.pumpAndSettle();
    expect(find.text('2 BHK independent house'), findsOneWidget);
    expect(find.text('Full match'), findsOneWidget);
    expect(find.text('100%'), findsOneWidget);

    await tester.tap(find.text('Weights'));
    await tester.pumpAndSettle();
    expect(find.text('Matching weights'), findsOneWidget);
    expect(find.text('Weights are normalised to 100%.'), findsOneWidget);

    await tester.ensureVisible(find.text('Save weights'));
    await tester.tap(find.text('Save weights'));
    await tester.pumpAndSettle();
    expect(find.text('Matching weights saved'), findsOneWidget);
  });

  testWidgets('OwnerDetailScreen toggles masked phone and shows linked properties', (
    tester,
  ) async {
    await tester.pumpWidget(
      _wrapScreen(const OwnerDetailScreen(ownerId: 'own-1')),
    );
    await tester.pumpAndSettle();

    expect(find.text('Selvaraj M'), findsOneWidget);
    expect(find.text('98••••••10'), findsOneWidget);
    expect(find.text('98••••••11'), findsOneWidget);
    expect(find.text('Properties (2)'), findsOneWidget);
    expect(find.text('Farm land with well'), findsOneWidget);

    await tester.tap(find.text('Show'));
    await tester.pumpAndSettle();
    expect(find.text('9843217610'), findsOneWidget);
    expect(find.text('9843000011'), findsOneWidget);
  });

  testWidgets('ContactFormScreen validates required fields and saves new customer', (
    tester,
  ) async {
    final router = GoRouter(
      initialLocation: '/list',
      routes: [
        GoRoute(
          path: '/list',
          builder: (_, _) => const ContactsListScreen(),
        ),
        GoRoute(
          path: '/customers/add',
          builder: (_, _) => const ContactFormScreen(isOwner: false),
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

    await tester.tap(find.text('Add customer'));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Save customer'));
    await tester.pumpAndSettle();
    expect(find.text('Enter the full name'), findsOneWidget);
    expect(find.text('Enter the phone'), findsOneWidget);

    await tester.enterText(
      find.byType(TextField).first,
      'Arvind K',
    );
    await tester.enterText(
      find.byType(TextField).at(1),
      '9876543210',
    );

    // Select District dropdown
    await tester.ensureVisible(find.text('Select').first);
    await tester.tap(find.text('Select').first);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Erode').last);
    await tester.pumpAndSettle();

    // Select Category dropdown
    await tester.drag(find.byType(ListView).first, const Offset(0, -250));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Select').first);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Plots').last);
    await tester.pumpAndSettle();

    await tester.tap(find.text('Save customer'));
    await tester.pumpAndSettle();

    expect(find.text('Arvind K'), findsOneWidget);
  });
}
