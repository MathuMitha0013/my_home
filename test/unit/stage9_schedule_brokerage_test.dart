import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:my_home/core/l10n/l10n.dart';
import 'package:my_home/core/router/app_routes.dart';
import 'package:my_home/core/theme/app_theme.dart';
import 'package:my_home/data/daos/schedule_dao.dart';
import 'package:my_home/data/database/app_database.dart';
import 'package:my_home/data/database/database_providers.dart';
import 'package:my_home/data/repositories/drift_schedule_repository.dart';
import 'package:my_home/data/services/reminder_notification_service.dart';
import 'package:my_home/domain/entities/schedule.dart';
import 'package:my_home/features/dashboard/home_screen.dart';
import 'package:my_home/features/reminders/providers/schedule_providers.dart';
import 'package:my_home/features/reminders/schedule_form_screen.dart';
import 'package:my_home/features/reminders/schedule_screen.dart';
import 'package:my_home/main.dart';
import 'package:timezone/timezone.dart' as tz;

import '../fixtures/test_database.dart';

class _ZonedCall {
  const _ZonedCall({
    required this.id,
    required this.scheduledDate,
    required this.scheduleMode,
    required this.matchComponents,
    required this.title,
  });

  final int id;
  final tz.TZDateTime scheduledDate;
  final AndroidScheduleMode scheduleMode;
  final DateTimeComponents? matchComponents;
  final String? title;
}

class _FakeAndroidPlugin extends Fake
    implements AndroidFlutterLocalNotificationsPlugin {
  bool notificationsEnabled = true;
  bool requestNotificationResult = true;
  bool exactAllowed = true;
  bool requestExactResult = false;

  @override
  Future<bool?> areNotificationsEnabled() async => notificationsEnabled;

  @override
  Future<bool?> requestNotificationsPermission() async =>
      requestNotificationResult;

  @override
  Future<bool?> canScheduleExactNotifications() async => exactAllowed;

  @override
  Future<bool?> requestExactAlarmsPermission() async => requestExactResult;
}

class _FakeFlpPlugin extends Fake implements FlutterLocalNotificationsPlugin {
  _FakeFlpPlugin(this.android);

  final _FakeAndroidPlugin android;
  final List<_ZonedCall> zonedCalls = <_ZonedCall>[];
  final List<int> cancelledIds = <int>[];
  bool initialized = false;

  @override
  Future<bool?> initialize({
    required InitializationSettings settings,
    DidReceiveNotificationResponseCallback? onDidReceiveNotificationResponse,
    DidReceiveBackgroundNotificationResponseCallback?
        onDidReceiveBackgroundNotificationResponse,
  }) async {
    initialized = true;
    return true;
  }

  @override
  T? resolvePlatformSpecificImplementation<
      T extends FlutterLocalNotificationsPlatform>() {
    if (T == AndroidFlutterLocalNotificationsPlugin) {
      return android as T;
    }
    return null;
  }

  @override
  Future<void> zonedSchedule({
    required int id,
    required tz.TZDateTime scheduledDate,
    required NotificationDetails notificationDetails,
    required AndroidScheduleMode androidScheduleMode,
    String? title,
    String? body,
    String? payload,
    DateTimeComponents? matchDateTimeComponents,
  }) async {
    zonedCalls.add(
      _ZonedCall(
        id: id,
        scheduledDate: scheduledDate,
        scheduleMode: androidScheduleMode,
        matchComponents: matchDateTimeComponents,
        title: title,
      ),
    );
  }

  @override
  Future<void> cancel({required int id, String? tag}) async {
    cancelledIds.add(id);
  }
}

class _RecordingGateway implements ScheduleNotificationGateway {
  final List<ReminderEntity> scheduled = <ReminderEntity>[];
  final List<int> cancelled = <int>[];
  bool simulateInexact = false;
  bool simulateDenied = false;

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
    for (final r in pendingReminders) {
      if (!r.isDone) {
        scheduled.add(r);
      }
    }
  }

  @override
  Future<NotificationScheduleResult> scheduleReminder(
    ReminderEntity reminder, {
    required String channelName,
    required String channelDescription,
  }) async {
    if (simulateDenied) {
      return const NotificationScheduleResult(
        scheduled: false,
        notificationsDenied: true,
      );
    }
    scheduled.add(reminder);
    return NotificationScheduleResult(
      scheduled: true,
      usedInexactFallback: simulateInexact,
    );
  }
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  group('ReminderNotificationService Stage 9 verification', () {
    const channel = MethodChannel('flutter_timezone');

    setUp(() {
      TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
          .setMockMethodCallHandler(channel, (_) async => 'Asia/Kolkata');
    });

    tearDown(() {
      TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
          .setMockMethodCallHandler(channel, null);
      debugDefaultTargetPlatformOverride = null;
    });

    test('exact alarm allowed schedules exact notification on Android', () async {
      debugDefaultTargetPlatformOverride = TargetPlatform.android;
      final android = _FakeAndroidPlugin()..exactAllowed = true;
      final plugin = _FakeFlpPlugin(android);
      final service = ReminderNotificationService(plugin: plugin);

      final futureDay = DateTime.now().add(const Duration(days: 2));
      final reminder = ReminderEntity(
        id: 'rem-exact',
        title: 'Call owner',
        type: ReminderType.call,
        dueDate: scheduleDateOnly(futureDay),
        dueTime: '14:30',
        createdAtUtc: DateTime.now().toUtc(),
      );

      final res = await service.scheduleReminder(
        reminder,
        channelName: 'Reminders',
        channelDescription: 'Follow-ups',
      );

      expect(plugin.initialized, isTrue);
      expect(res.scheduled, isTrue);
      expect(res.usedInexactFallback, isFalse);
      expect(res.notificationsDenied, isFalse);
      expect(plugin.zonedCalls.single.scheduleMode,
          AndroidScheduleMode.exactAllowWhileIdle);
    });

    test('denied notifications returns notificationsDenied cleanly', () async {
      debugDefaultTargetPlatformOverride = TargetPlatform.android;
      final android = _FakeAndroidPlugin()
        ..notificationsEnabled = false
        ..requestNotificationResult = false;
      final plugin = _FakeFlpPlugin(android);
      final service = ReminderNotificationService(plugin: plugin);

      final futureDay = DateTime.now().add(const Duration(days: 1));
      final res = await service.scheduleReminder(
        ReminderEntity(
          id: 'rem-denied',
          title: 'Follow up',
          type: ReminderType.call,
          dueDate: scheduleDateOnly(futureDay),
          createdAtUtc: DateTime.now().toUtc(),
        ),
        channelName: 'Reminders',
        channelDescription: 'Follow-ups',
      );

      expect(res.scheduled, isFalse);
      expect(res.notificationsDenied, isTrue);
      expect(plugin.zonedCalls, isEmpty);
    });

    test('denied exact alarm falls back to inexact and flags fallback', () async {
      debugDefaultTargetPlatformOverride = TargetPlatform.android;
      final android = _FakeAndroidPlugin()
        ..exactAllowed = false
        ..requestExactResult = false;
      final plugin = _FakeFlpPlugin(android);
      final service = ReminderNotificationService(plugin: plugin);

      final futureDay = DateTime.now().add(const Duration(days: 1));
      final res = await service.scheduleReminder(
        ReminderEntity(
          id: 'rem-inexact',
          title: 'Inexact reminder',
          type: ReminderType.payment,
          dueDate: scheduleDateOnly(futureDay),
          dueTime: '11:00',
          createdAtUtc: DateTime.now().toUtc(),
        ),
        channelName: 'Reminders',
        channelDescription: 'Follow-ups',
      );

      expect(res.scheduled, isTrue);
      expect(res.usedInexactFallback, isTrue);
      expect(plugin.zonedCalls.single.scheduleMode,
          AndroidScheduleMode.inexactAllowWhileIdle);
    });

    test('repeating past-date reminder advances to future with matching component',
        () async {
      debugDefaultTargetPlatformOverride = TargetPlatform.android;
      final android = _FakeAndroidPlugin()..exactAllowed = true;
      final plugin = _FakeFlpPlugin(android);
      final service = ReminderNotificationService(plugin: plugin);

      final pastDay = DateTime.now().subtract(const Duration(days: 3));
      final res = await service.scheduleReminder(
        ReminderEntity(
          id: 'rem-daily',
          title: 'Daily follow-up',
          type: ReminderType.call,
          dueDate: scheduleDateOnly(pastDay),
          dueTime: '10:00',
          repeat: ReminderRepeat.daily,
          createdAtUtc: DateTime.now().toUtc(),
        ),
        channelName: 'Reminders',
        channelDescription: 'Follow-ups',
      );

      expect(res.scheduled, isTrue);
      expect(plugin.zonedCalls.single.matchComponents, DateTimeComponents.time);
      expect(
        plugin.zonedCalls.single.scheduledDate.isAfter(tz.TZDateTime.now(tz.local)),
        isTrue,
      );
    });

    test('rescheduleAll reschedules only pending reminders', () async {
      debugDefaultTargetPlatformOverride = TargetPlatform.android;
      final android = _FakeAndroidPlugin()..exactAllowed = true;
      final plugin = _FakeFlpPlugin(android);
      final service = ReminderNotificationService(plugin: plugin);

      final futureDay = scheduleDateOnly(DateTime.now().add(const Duration(days: 3)));
      await service.rescheduleAll(
        [
          ReminderEntity(
            id: 'r1',
            title: 'Pending item',
            type: ReminderType.call,
            dueDate: futureDay,
            createdAtUtc: DateTime.now().toUtc(),
          ),
          ReminderEntity(
            id: 'r2',
            title: 'Done item',
            type: ReminderType.call,
            dueDate: futureDay,
            isDone: true,
            createdAtUtc: DateTime.now().toUtc(),
          ),
        ],
        channelName: 'Reminders',
        channelDescription: 'Follow-ups',
      );

      expect(plugin.zonedCalls.length, 1);
      expect(plugin.zonedCalls.single.title, 'Pending item');
    });
  });

  group('Stage 9 SQLite edit, delete & part-payments', () {
    final anchorToday = DateTime.utc(2026, 3, 14);

    test('ScheduleActions edits reminder, cancels old alarm, and deletes visit/brokerage',
        () async {
      final db = await createTestDatabase(anchorToday: anchorToday);
      addTearDown(db.close);
      final repo = DriftScheduleRepository(ScheduleDao(db));
      final gateway = _RecordingGateway();
      final actions = ScheduleActions(repo: repo, notifications: gateway);

      final initialReminders = await repo.watchReminders().first;
      final target = initialReminders.firstWhere((r) => r.id == 'rem-1');

      final updatedRes = await actions.saveReminder(
        target.copyWith(title: 'Updated site visit title', dueTime: '15:15'),
        channelName: 'Reminders',
        channelDescription: 'Desc',
      );

      expect(updatedRes.reminder.id, 'rem-1');
      expect(updatedRes.reminder.title, 'Updated site visit title');
      expect(gateway.cancelled, contains(target.notificationId));
      expect(gateway.scheduled.last.dueTime, '15:15');

      // Visit edit preserves feedback
      final visits = await repo.watchVisits().first;
      final visit = visits.first;
      await repo.saveVisitFeedback(
        id: visit.id,
        rating: 5,
        outcome: 'Interested',
        comments: 'Loved corner frontage',
      );
      final refreshed =
          (await repo.watchVisits().first).firstWhere((v) => v.id == visit.id);
      await repo.saveVisit(
        refreshed.copyWith(notes: 'Bring updated brochure'),
      );
      final afterVisitEdit =
          (await repo.watchVisits().first).firstWhere((v) => v.id == visit.id);
      expect(afterVisitEdit.rating, 5);
      expect(afterVisitEdit.outcome, 'Interested');
      expect(afterVisitEdit.notes, 'Bring updated brochure');

      // Delete visit
      await actions.deleteVisit(visit.id);
      final visitsAfterDelete = await repo.watchVisits().first;
      expect(visitsAfterDelete.any((v) => v.id == visit.id), isFalse);

      // Brokerage multiple part-payments & delete
      final deals = await repo.watchBrokerages().first;
      final deal = deals.firstWhere((b) => b.id == 'brk-3'); // pending
      await repo.recordPartPayment(
        brokerageId: deal.id,
        amountPaise: 500000,
        paidDate: DateTime.utc(2026, 3, 14),
        note: 'First installment',
      );
      final mid = (await repo.watchBrokerages().first)
          .firstWhere((b) => b.id == deal.id);
      expect(mid.partPayments.length, 1);
      expect(mid.status, BrokeragePaymentStatus.partial);

      await repo.recordPartPayment(
        brokerageId: deal.id,
        amountPaise: 500000,
        paidDate: DateTime.utc(2026, 3, 15),
        note: 'Second installment',
      );
      final afterTwo = (await repo.watchBrokerages().first)
          .firstWhere((b) => b.id == deal.id);
      expect(afterTwo.partPayments.length, 2);
      expect(afterTwo.totalReceivedPaise, 1000000);
      expect(afterTwo.pendingPaise, greaterThanOrEqualTo(0));

      await actions.deleteBrokerage(deal.id);
      final dealsAfterDelete = await repo.watchBrokerages().first;
      expect(dealsAfterDelete.any((b) => b.id == deal.id), isFalse);
    });
  });

  group('Stage 9 UI flows (Edit, Delete, Year filter, Dashboard & Startup)', () {
    late AppDatabase db;
    final anchorToday = DateTime.utc(2026, 3, 14);

    setUp(() async {
      db = await createTestDatabase(anchorToday: anchorToday);
    });

    tearDown(() async {
      await db.close();
    });

    GoRouter buildRouter({int initialTab = 0}) {
      return GoRouter(
        initialLocation: initialTab == 0
            ? AppRoutes.schedule
            : AppRoutes.scheduleTab(initialTab),
        routes: [
          GoRoute(
            path: AppRoutes.home,
            builder: (_, _) => const HomeScreen(),
          ),
          GoRoute(
            path: AppRoutes.schedule,
            builder: (_, state) {
              final tab =
                  int.tryParse(state.uri.queryParameters['tab'] ?? '') ?? 0;
              return ScheduleScreen(initialTab: tab);
            },
          ),
          GoRoute(
            path: AppRoutes.scheduleFormPath,
            builder: (_, state) {
              final kind = ScheduleFormKind.values.firstWhere(
                (k) => k.name == state.uri.queryParameters['kind'],
                orElse: () => ScheduleFormKind.reminder,
              );
              return ScheduleFormScreen(
                kind: kind,
                editId: state.uri.queryParameters['id'],
                propertyId: state.uri.queryParameters['propertyId'],
                customerId: state.uri.queryParameters['customerId'],
                initialDate: DateTime.tryParse(
                  state.uri.queryParameters['date'] ?? '',
                ),
              );
            },
          ),
        ],
      );
    }

    Widget wrapApp(
      GoRouter router, {
      _RecordingGateway? gateway,
    }) {
      return ProviderScope(
        overrides: [
          appDatabaseProvider.overrideWithValue(db),
          scheduleTodayProvider.overrideWithValue(anchorToday),
          if (gateway != null)
            scheduleNotificationGatewayProvider.overrideWithValue(gateway),
        ],
        child: MaterialApp.router(
          theme: AppTheme.light,
          locale: const Locale('en'),
          supportedLocales: AppLocalizations.supportedLocales,
          localizationsDelegates: appLocalizationsDelegates,
          routerConfig: router,
        ),
      );
    }

    testWidgets('Tapping reminder opens Edit reminder form and surfaces inexact notice',
        (tester) async {
      final gateway = _RecordingGateway()..simulateInexact = true;
      final router = buildRouter(initialTab: 0);
      await tester.pumpWidget(wrapApp(router, gateway: gateway));
      await tester.pumpAndSettle();

      await tester.tap(find.text('Site visit · PL-0142'));
      await tester.pumpAndSettle();

      expect(find.text('Edit reminder'), findsOneWidget);
      await tester.enterText(
        find.byType(TextField).first,
        'Site visit confirmed · PL-0142',
      );
      await tester.tap(find.text('Save reminder'));
      await tester.pumpAndSettle();

      expect(find.text('Site visit confirmed · PL-0142'), findsOneWidget);
      expect(
        find.textContaining('Exact alarms are disabled'),
        findsOneWidget,
      );
    });

    testWidgets('Visits tab supports Edit and Delete visit', (tester) async {
      final router = buildRouter(initialTab: 1);
      await tester.pumpWidget(wrapApp(router));
      await tester.pumpAndSettle();

      await tester.tap(find.byTooltip('Edit').first);
      await tester.pumpAndSettle();
      expect(find.text('Edit visit'), findsOneWidget);
      await tester.tap(find.text('Schedule visit'));
      await tester.pumpAndSettle();
      expect(find.text('Visit updated'), findsOneWidget);

      await tester.tap(find.byTooltip('Delete').first);
      await tester.pumpAndSettle();
      expect(find.text('Delete visit'), findsOneWidget);
      await tester.tap(find.text('Delete visit'));
      await tester.pumpAndSettle();
      expect(find.text('Visit deleted'), findsOneWidget);
    });

    testWidgets('Brokerage tab edits deal, filters by year, and deletes deal',
        (tester) async {
      // Seed a deal from 2025 so multi-year chip appears
      final repo = DriftScheduleRepository(ScheduleDao(db));
      await repo.saveBrokerage(
        BrokerageEntity(
          id: 'brk-2025',
          propertyCode: 'PL-2025',
          salePricePaise: 500000000,
          commissionType: BrokerageCommissionType.fixed,
          fixedAmountPaise: 5000000,
          dealDate: DateTime.utc(2025, 11, 12),
          notes: 'Prior year closing',
          createdAtUtc: anchorToday,
        ),
      );

      final router = buildRouter(initialTab: 2);
      await tester.pumpWidget(wrapApp(router));
      await tester.pumpAndSettle();

      expect(find.text('2025 all'), findsOneWidget);
      await tester.tap(find.text('2025 all'));
      await tester.pumpAndSettle();
      expect(find.textContaining('PL-2025'), findsOneWidget);

      await tester.ensureVisible(find.byTooltip('Edit').first);
      await tester.pumpAndSettle();
      await tester.tap(find.byTooltip('Edit').first);
      await tester.pumpAndSettle();
      expect(find.text('Edit brokerage'), findsOneWidget);
      await tester.tap(find.text('Save brokerage'));
      await tester.pumpAndSettle();
      expect(find.text('Brokerage updated'), findsOneWidget);

      await tester.ensureVisible(find.byTooltip('Delete').first);
      await tester.pumpAndSettle();
      await tester.tap(find.byTooltip('Delete').first);
      await tester.pumpAndSettle();
      await tester.tap(find.text('Delete brokerage'));
      await tester.pumpAndSettle();
      expect(find.text('Brokerage deleted'), findsOneWidget);
    });

    testWidgets('HomeScreen shows overdue badge and Overdue chip', (tester) async {
      final router = GoRouter(
        initialLocation: AppRoutes.home,
        routes: [
          GoRoute(
            path: AppRoutes.home,
            builder: (_, _) => const HomeScreen(),
          ),
          GoRoute(
            path: AppRoutes.schedule,
            builder: (_, _) => const ScheduleScreen(),
          ),
        ],
      );
      await tester.pumpWidget(wrapApp(router));
      await tester.pumpAndSettle();

      await tester.scrollUntilVisible(
        find.text('1 overdue'),
        300,
        scrollable: find.byType(Scrollable).first,
      );
      await tester.pumpAndSettle();

      expect(find.text('1 overdue'), findsOneWidget);
      expect(find.text('Overdue'), findsOneWidget);
    });

    testWidgets('MyHomeApp reschedules pending reminders on startup',
        (tester) async {
      final gateway = _RecordingGateway();
      await tester.pumpWidget(
        ProviderScope(
          key: UniqueKey(),
          overrides: [
            appDatabaseProvider.overrideWithValue(db),
            scheduleNotificationGatewayProvider.overrideWithValue(gateway),
            enableStartupReminderRescheduleProvider.overrideWithValue(true),
          ],
          child: const MyHomeApp(),
        ),
      );
      await tester.runAsync(() => Future<void>.delayed(const Duration(milliseconds: 100)));
      await tester.pump(const Duration(seconds: 3));
      expect(gateway.scheduled, isNotEmpty);
      // Unmount cleanly before Drift database teardown.
      await tester.pumpWidget(const SizedBox.shrink());
      await tester.pump();
    });
  });
}
