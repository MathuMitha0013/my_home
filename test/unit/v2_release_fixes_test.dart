import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:my_home/core/l10n/l10n.dart';
import 'package:my_home/core/router/app_router.dart';
import 'package:my_home/core/theme/app_theme.dart';
import 'package:my_home/data/database/app_database.dart';
import 'package:my_home/data/database/database_providers.dart';
import 'package:my_home/features/dashboard/home_screen.dart';
import 'package:my_home/features/settings/about_screen.dart';
import 'package:my_home/main.dart';

import '../fixtures/test_database.dart';

void main() {
  group('Version 2 onboarding, greetings, category alignment & back navigation', () {
    testWidgets('fresh install shows time-of-day greeting without stray comma when name is blank',
        (tester) async {
      final db = await createTestDatabase(seeded: false);
      addTearDown(db.close);

      Future<void> pumpAtHour(int hour) async {
        await tester.pumpWidget(
          ProviderScope(
            key: UniqueKey(),
            overrides: [
              appDatabaseProvider.overrideWithValue(db),
              homeClockProvider.overrideWithValue(
                () => DateTime(2026, 3, 14, hour, 30),
              ),
            ],
            child: MaterialApp(
              theme: AppTheme.light,
              locale: const Locale('en'),
              supportedLocales: AppLocalizations.supportedLocales,
              localizationsDelegates: appLocalizationsDelegates,
              home: const HomeScreen(),
            ),
          ),
        );
        await tester.pumpAndSettle();
      }

      await pumpAtHour(9);
      expect(find.text('Good morning'), findsOneWidget);

      await pumpAtHour(14);
      expect(find.text('Good afternoon'), findsOneWidget);

      await pumpAtHour(20);
      expect(find.text('Good evening'), findsOneWidget);
    });

    testWidgets('subsequent launch after onboarding skips Welcome & PIN directly to Home',
        (tester) async {
      final db = await createTestDatabase(seeded: false);
      addTearDown(db.close);

      await db.into(db.appSettings).insertOnConflictUpdate(
            AppSettingsCompanion.insert(
              settingKey: 'onboarding_completed',
              settingValue: 'true',
              updatedAtUtc: DateTime.now().toUtc(),
            ),
          );
      await db.into(db.appSettings).insertOnConflictUpdate(
            AppSettingsCompanion.insert(
              settingKey: 'agent_name',
              settingValue: 'Suresh',
              updatedAtUtc: DateTime.now().toUtc(),
            ),
          );

      await tester.pumpWidget(
        ProviderScope(
          key: UniqueKey(),
          overrides: [
            appDatabaseProvider.overrideWithValue(db),
            homeClockProvider.overrideWithValue(() => DateTime(2026, 3, 14, 15, 0)),
          ],
          child: const MyHomeApp(),
        ),
      );

      await tester.pump(const Duration(milliseconds: 1700));
      await tester.pumpAndSettle();

      expect(find.text('Good afternoon, Suresh'), findsOneWidget);
      expect(find.text('Enter PIN'), findsNothing);
    });

    testWidgets('360dp phone width renders Apartments on a single line cleanly', (tester) async {
      await tester.binding.setSurfaceSize(const Size(360, 740));
      addTearDown(() => tester.binding.setSurfaceSize(null));

      final db = await createTestDatabase();
      addTearDown(db.close);

      await tester.pumpWidget(
        ProviderScope(
          key: UniqueKey(),
          overrides: [
            appDatabaseProvider.overrideWithValue(db),
            homeClockProvider.overrideWithValue(() => DateTime(2026, 3, 14, 9, 0)),
          ],
          child: MaterialApp(
            theme: AppTheme.light,
            locale: const Locale('en'),
            supportedLocales: AppLocalizations.supportedLocales,
            localizationsDelegates: appLocalizationsDelegates,
            home: const HomeScreen(),
          ),
        ),
      );
      await tester.pumpAndSettle();

      final aptFinder = find.text('Apartments');
      expect(aptFinder, findsOneWidget);
      // Verify single-line height (< 26px) so "s" never wraps onto a second line
      final size = tester.getSize(aptFinder);
      expect(size.height, lessThan(26.0));
    });

    testWidgets('hardware back button navigates back across bottom tabs instead of closing app',
        (tester) async {
      final db = await createTestDatabase();
      addTearDown(db.close);

      final container = ProviderContainer(
        overrides: [
          appDatabaseProvider.overrideWithValue(db),
          homeClockProvider.overrideWithValue(() => DateTime(2026, 3, 14, 9, 0)),
        ],
      );
      addTearDown(container.dispose);

      await tester.pumpWidget(
        UncontrolledProviderScope(
          container: container,
          child: const MyHomeApp(),
        ),
      );
      final router = container.read(appRouterProvider);
      router.go(AppRoutes.home);
      await tester.pumpAndSettle();
      expect(find.text('Good morning, Karthik'), findsOneWidget);

      // Navigate Home -> Properties -> More via bottom nav tabs
      await tester.tap(find.text('Properties'));
      await tester.pumpAndSettle();
      expect(router.state.matchedLocation, AppRoutes.properties);

      await tester.tap(find.text('More'));
      await tester.pumpAndSettle();
      expect(router.state.matchedLocation, AppRoutes.more);

      // Simulate Android hardware Back -> returns More -> Properties -> Home
      await tester.binding.handlePopRoute();
      await tester.pumpAndSettle();
      expect(router.state.matchedLocation, AppRoutes.properties);

      await tester.binding.handlePopRoute();
      await tester.pumpAndSettle();
      expect(router.state.matchedLocation, AppRoutes.home);
    });

    testWidgets('AboutScreen shows Version 2.0.0 (build 2)', (tester) async {
      await tester.pumpWidget(
        MaterialApp(
          theme: AppTheme.light,
          locale: const Locale('en'),
          supportedLocales: AppLocalizations.supportedLocales,
          localizationsDelegates: appLocalizationsDelegates,
          home: const AboutScreen(),
        ),
      );
      await tester.pumpAndSettle();
      expect(find.text('2.0.0 (build 2)'), findsOneWidget);
    });
  });
}
