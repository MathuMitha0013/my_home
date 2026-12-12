import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:my_home/core/l10n/l10n.dart';
import 'package:my_home/core/router/app_routes.dart';
import 'package:my_home/core/theme/app_theme.dart';
import 'package:my_home/data/database/app_database.dart';
import 'package:my_home/data/database/database_providers.dart';
import 'package:my_home/data/services/reminder_notification_service.dart';
import 'package:my_home/domain/entities/schedule.dart';
import 'package:my_home/features/reminders/providers/schedule_providers.dart';
import 'package:my_home/features/reminders/schedule_form_screen.dart';
import 'package:my_home/features/reminders/schedule_screen.dart';
import 'package:my_home/main.dart';

import '../fixtures/test_database.dart';

late AppDatabase _testDb;

class _FakeNotificationGateway implements ScheduleNotificationGateway {
  final List<ReminderEntity> scheduled = <ReminderEntity>[];
  final List<int> cancelled = <int>[];
  bool simulateInexact = false;

  @override
  Future<void> cancelReminder(int notificationId) async {
    cancelled.add(notificationId);
  }

  @override
  Future<void> rescheduleAll(
    List<ReminderEntity> pendingReminders, {
    required String channelName,
    required String channelDescription,
  }) async {
    scheduled.addAll(pendingReminders);
  }

  @override
  Future<NotificationScheduleResult> scheduleReminder(
    ReminderEntity reminder, {
    required String channelName,
    required String channelDescription,
  }) async {
    scheduled.add(reminder);
    return NotificationScheduleResult(
      scheduled: true,
      usedInexactFallback: simulateInexact,
    );
  }
}

Widget _wrapRouter(
  GoRouter router, {
  DateTime? today,
  _FakeNotificationGateway? gateway,
}) {
  return ProviderScope(
    overrides: [
      appDatabaseProvider.overrideWithValue(_testDb),
      scheduleTodayProvider.overrideWithValue(today ?? DateTime.utc(2026, 3, 14)),
      if (gateway != null)
        scheduleNotificationGatewayProvider.overrideWithValue(gateway),
    ],
    child: MaterialApp.router(
      scrollBehavior: const AppScrollBehavior(),
      theme: AppTheme.light,
      supportedLocales: AppLocalizations.supportedLocales,
      localizationsDelegates: appLocalizationsDelegates,
      routerConfig: router,
    ),
  );
}

GoRouter _buildTestRouter({int initialTab = 0}) {
  return GoRouter(
    initialLocation: AppRoutes.scheduleTab(initialTab),
    routes: [
      GoRoute(
        path: AppRoutes.schedule,
        builder: (context, state) {
          final rawTab = state.uri.queryParameters['tab'];
          return ScheduleScreen(initialTab: int.tryParse(rawTab ?? '') ?? 0);
        },
      ),
      GoRoute(
        path: AppRoutes.scheduleFormPath,
        builder: (context, state) {
          final rawKind = state.uri.queryParameters['kind'];
          final kind = ScheduleFormKind.values.firstWhere(
            (k) => k.name == rawKind,
            orElse: () => ScheduleFormKind.reminder,
          );
          final rawDate = state.uri.queryParameters['date'];
          return ScheduleFormScreen(
            kind: kind,
            initialDate: rawDate != null ? DateTime.tryParse(rawDate) : null,
          );
        },
      ),
    ],
  );
}

void main() {
  setUp(() async {
    _testDb = await createTestDatabase(anchorToday: DateTime.utc(2026, 3, 14));
  });

  tearDown(() async {
    await _testDb.close();
  });

  testWidgets('ScheduleScreen renders Reminders tab, toggles Day/All, and marks done with Undo', (
    tester,
  ) async {
    final gateway = _FakeNotificationGateway();
    final router = _buildTestRouter();
    await tester.pumpWidget(_wrapRouter(router, gateway: gateway));
    await tester.pumpAndSettle();

    expect(find.text('Schedule'), findsOneWidget);
    expect(find.text('Today, 14 Mar 2026'), findsOneWidget);
    expect(find.text('Site visit · PL-0142'), findsOneWidget);

    // Switch to All view -> reveals overdue yesterday reminder
    await tester.tap(find.text('All'));
    await tester.pumpAndSettle();
    expect(find.text('All upcoming'), findsOneWidget);
    expect(find.textContaining('Overdue'), findsWidgets);

    // Switch back to Day view
    await tester.tap(find.text('Day'));
    await tester.pumpAndSettle();

    // Mark first reminder done via accessibility check button
    final checkButtons = find.bySemanticsLabel('Mark done');
    expect(checkButtons, findsWidgets);
    await tester.tap(checkButtons.first);
    await tester.pumpAndSettle();

    expect(find.textContaining('Marked done:'), findsOneWidget);
    expect(gateway.cancelled, isNotEmpty);

    // Undo restores pending state
    await tester.tap(find.text('Undo'));
    await tester.pumpAndSettle();
    expect(gateway.scheduled, isNotEmpty);

    // Swipe left to reveal Snooze & Delete on the first reminder row
    final rowFinder = find.text('Site visit · PL-0142');
    await tester.drag(rowFinder, const Offset(-160, 0));
    await tester.pumpAndSettle();
    expect(find.text('Snooze'), findsWidgets);
    expect(find.text('Delete'), findsWidgets);

    // Snooze the dragged rem-1 item to Tomorrow, 9:00 AM
    await tester.tap(
      find.descendant(
        of: find.byKey(const ValueKey('rem_rem-1')),
        matching: find.text('Snooze'),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.text('Tomorrow, 9:00 AM'), findsOneWidget);
    await tester.tap(find.text('Tomorrow, 9:00 AM'));
    await tester.pumpAndSettle();
    expect(find.textContaining('Snoozed to'), findsOneWidget);

    // Swipe left on rem-2 and test Delete confirmation
    final secondRow = find.text('Call Selvaraj M about LD-0071');
    await tester.drag(secondRow, const Offset(-160, 0));
    await tester.pumpAndSettle();
    await tester.tap(
      find.descendant(
        of: find.byKey(const ValueKey('rem_rem-2')),
        matching: find.text('Delete'),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.text('Delete reminder'), findsOneWidget);
    await tester.tap(find.text('Delete reminder'));
    await tester.pumpAndSettle();
    expect(find.text('Reminder deleted'), findsOneWidget);
  });

  testWidgets('ScheduleScreen Visits tab validates and saves visit feedback', (
    tester,
  ) async {
    final router = _buildTestRouter(initialTab: 1);
    await tester.pumpWidget(_wrapRouter(router));
    await tester.pumpAndSettle();

    expect(find.text('Upcoming · 3'), findsOneWidget);
    expect(find.text('Past · 3'), findsOneWidget);
    expect(find.text('Mark visited and add feedback'), findsOneWidget);

    await tester.tap(find.text('Mark visited and add feedback'));
    await tester.pumpAndSettle();

    expect(find.text('Visit feedback'), findsOneWidget);

    // Try saving without star rating -> error appears
    await tester.tap(find.text('Save feedback'));
    await tester.pumpAndSettle();
    expect(find.text('Select a rating from 1 to 5'), findsOneWidget);

    // Pick 4 stars + Interested outcome and save
    await tester.tap(find.bySemanticsLabel('4 of 5').last);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Interested').last);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Save feedback'));
    await tester.pumpAndSettle();

    expect(find.text('Feedback saved for Murugan K'), findsOneWidget);
    expect(find.text('Upcoming · 2'), findsOneWidget);
    expect(find.text('Past · 4'), findsOneWidget);
  });

  testWidgets('ScheduleScreen Brokerage tab shows totals and creates a new deal', (
    tester,
  ) async {
    final router = _buildTestRouter(initialTab: 2);
    await tester.pumpWidget(_wrapRouter(router));
    await tester.pumpAndSettle();

    expect(find.text('Expected'), findsOneWidget);
    expect(find.text('Received'), findsWidgets);
    expect(find.text('Pending'), findsWidgets);
    expect(find.text('Collected so far'), findsOneWidget);

    await tester.tap(find.text('Add brokerage'));
    await tester.pumpAndSettle();

    expect(find.text('Save brokerage'), findsOneWidget);

    // Trigger validation with empty fields
    await tester.tap(find.text('Save brokerage'));
    await tester.pumpAndSettle();
    expect(find.text('Select the property'), findsOneWidget);
    expect(find.text('Enter a number above zero'), findsNWidgets(2));
  });

  testWidgets('Add reminder form schedules notification and updates Reminders list', (
    tester,
  ) async {
    final gateway = _FakeNotificationGateway()..simulateInexact = true;
    final router = _buildTestRouter();
    await tester.pumpWidget(_wrapRouter(router, gateway: gateway));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Add reminder'));
    await tester.pumpAndSettle();

    await tester.enterText(
      find.byType(TextField).first,
      'Call buyer for advance',
    );
    await tester.tap(find.text('Save reminder'));
    await tester.pumpAndSettle();

    expect(find.text('Call buyer for advance'), findsOneWidget);
    expect(gateway.scheduled.any((r) => r.title == 'Call buyer for advance'), isTrue);
  });
}
