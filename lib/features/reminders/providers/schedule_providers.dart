import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../data/database/database_providers.dart';
import '../../../data/repositories/drift_schedule_repository.dart';
import '../../../data/services/reminder_notification_service.dart';
import '../../../domain/entities/property.dart';
import '../../../domain/entities/schedule.dart';
import '../../../domain/repositories/schedule_repository.dart';
import '../../properties/providers/property_providers.dart';

/// Current calendar day (UTC date-only) used for strip & overdue calculations.
final scheduleTodayProvider = Provider<DateTime>(
  (ref) => scheduleDateOnly(DateTime.now()),
);

/// Stream of all properties (unfiltered) for Schedule pickers.
final allPropertiesForScheduleProvider = StreamProvider<List<PropertyEntity>>(
  (ref) => ref.watch(watchPropertiesUseCaseProvider)(),
);

/// Active [ScheduleRepository] backed by Drift SQLite (`Stage 3`).
final scheduleRepositoryProvider = Provider<ScheduleRepository>((ref) {
  return DriftScheduleRepository(ref.watch(scheduleDaoProvider));
});

/// Notification gateway for scheduling/cancelling local reminders.
final scheduleNotificationGatewayProvider =
    Provider<ScheduleNotificationGateway>(
  (ref) => ReminderNotificationService(),
);

/// Stream of all reminders.
final remindersListProvider = StreamProvider<List<ReminderEntity>>((ref) {
  return ref.watch(scheduleRepositoryProvider).watchReminders();
});

/// Stream of all site visits.
final visitsListProvider = StreamProvider<List<SiteVisitEntity>>((ref) {
  return ref.watch(scheduleRepositoryProvider).watchVisits();
});

/// Stream of all brokerage records.
final brokeragesListProvider = StreamProvider<List<BrokerageEntity>>((ref) {
  return ref.watch(scheduleRepositoryProvider).watchBrokerages();
});

/// Selected year filter for brokerage summary (`null` = all years).
class BrokerageYearFilterNotifier extends Notifier<int?> {
  @override
  int? build() => null;

  void select(int? year) => state = year;
}

final brokerageYearFilterProvider =
    NotifierProvider<BrokerageYearFilterNotifier, int?>(
  BrokerageYearFilterNotifier.new,
);

/// Selected month filter (1..12) for brokerage summary (`null` = all months).
class BrokerageMonthFilterNotifier extends Notifier<int?> {
  @override
  int? build() => null;

  void select(int? month) => state = month;
}

final brokerageMonthFilterProvider =
    NotifierProvider<BrokerageMonthFilterNotifier, int?>(
  BrokerageMonthFilterNotifier.new,
);

/// Computes brokerage totals & filtered deals from [brokeragesListProvider].
final brokerageSummaryProvider = Provider<AsyncValue<BrokerageSummary>>((ref) {
  final dealsAsync = ref.watch(brokeragesListProvider);
  final year = ref.watch(brokerageYearFilterProvider);
  final month = ref.watch(brokerageMonthFilterProvider);
  return dealsAsync.whenData(
    (deals) => BrokerageCalculator.summarize(deals, year: year, month: month),
  );
});

/// Coordinates repository mutations with local notification scheduling.
final scheduleActionsProvider = Provider<ScheduleActions>((ref) {
  return ScheduleActions(
    repo: ref.watch(scheduleRepositoryProvider),
    notifications: ref.watch(scheduleNotificationGatewayProvider),
  );
});

class ScheduleActions {
  const ScheduleActions({
    required this.repo,
    required this.notifications,
  });

  final ScheduleRepository repo;
  final ScheduleNotificationGateway notifications;

  Future<({ReminderEntity reminder, NotificationScheduleResult notification})>
      saveReminder(
    ReminderEntity reminder, {
    required String channelName,
    required String channelDescription,
  }) async {
    if (reminder.id.isNotEmpty) {
      await notifications.cancelReminder(reminder.notificationId);
    }
    final saved = await repo.saveReminder(reminder);
    final res = saved.isDone
        ? const NotificationScheduleResult(scheduled: false)
        : await notifications.scheduleReminder(
            saved,
            channelName: channelName,
            channelDescription: channelDescription,
          );
    return (reminder: saved, notification: res);
  }

  Future<void> setReminderDone(
    ReminderEntity reminder,
    bool isDone, {
    required String channelName,
    required String channelDescription,
  }) async {
    await repo.setReminderDone(reminder.id, isDone);
    if (isDone) {
      await notifications.cancelReminder(reminder.notificationId);
    } else {
      await notifications.scheduleReminder(
        reminder.copyWith(isDone: false),
        channelName: channelName,
        channelDescription: channelDescription,
      );
    }
  }

  Future<ReminderEntity?> snoozeReminder(
    ReminderEntity reminder,
    int daysOrZeroForHour, {
    required String channelName,
    required String channelDescription,
  }) async {
    final updated = await repo.snoozeReminder(reminder.id, daysOrZeroForHour);
    if (updated != null) {
      await notifications.cancelReminder(reminder.notificationId);
      await notifications.scheduleReminder(
        updated,
        channelName: channelName,
        channelDescription: channelDescription,
      );
    }
    return updated;
  }

  Future<void> deleteReminder(ReminderEntity reminder) async {
    await repo.deleteReminder(reminder.id);
    await notifications.cancelReminder(reminder.notificationId);
  }

  Future<void> deleteVisit(String id) async {
    await repo.deleteVisit(id);
  }

  Future<void> deleteBrokerage(String id) async {
    await repo.deleteBrokerage(id);
  }

  Future<void> rescheduleAllPending({
    required String channelName,
    required String channelDescription,
    bool enabled = true,
  }) async {
    final pending = await repo.getPendingReminders();
    if (!enabled) {
      for (final r in pending) {
        await notifications.cancelReminder(r.notificationId);
      }
      return;
    }
    await notifications.rescheduleAll(
      pending,
      channelName: channelName,
      channelDescription: channelDescription,
    );
  }
}

/// Whether [MyHomeApp] reschedules pending reminders on launch.
/// Disabled under Flutter test bindings unless overridden in tests.
final enableStartupReminderRescheduleProvider = Provider<bool>((ref) {
  return !kIsWeb &&
      !WidgetsBinding.instance.runtimeType
          .toString()
          .contains('TestWidgets');
});
