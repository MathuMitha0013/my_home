import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:flutter_timezone/flutter_timezone.dart';
import 'package:timezone/data/latest_all.dart' as tz_data;
import 'package:timezone/timezone.dart' as tz;

import '../../domain/entities/schedule.dart';

/// Result returned after attempting to schedule a reminder notification.
@immutable
class NotificationScheduleResult {
  const NotificationScheduleResult({
    required this.scheduled,
    this.usedInexactFallback = false,
    this.notificationsDenied = false,
  });

  final bool scheduled;
  final bool usedInexactFallback;
  final bool notificationsDenied;
}

/// Abstract gateway for scheduling and cancelling local reminder notifications.
abstract class ScheduleNotificationGateway {
  Future<NotificationScheduleResult> scheduleReminder(
    ReminderEntity reminder, {
    required String channelName,
    required String channelDescription,
  });

  Future<void> cancelReminder(int notificationId);

  Future<void> rescheduleAll(
    List<ReminderEntity> pendingReminders, {
    required String channelName,
    required String channelDescription,
  });
}

/// Real `flutter_local_notifications` + `timezone` scheduler (`MASTER_SPEC.md` §16).
class ReminderNotificationService implements ScheduleNotificationGateway {
  ReminderNotificationService({FlutterLocalNotificationsPlugin? plugin})
      : _plugin = plugin ?? FlutterLocalNotificationsPlugin();

  static const String _channelId = 'my_home_reminders_v1';

  final FlutterLocalNotificationsPlugin _plugin;
  bool _initialized = false;
  bool _tzInitialized = false;

  Future<void> _ensureTimeZone() async {
    if (_tzInitialized) return;
    tz_data.initializeTimeZones();
    try {
      final info = await FlutterTimezone.getLocalTimezone();
      tz.setLocalLocation(tz.getLocation(info.identifier));
    } catch (_) {
      try {
        tz.setLocalLocation(tz.getLocation('Asia/Kolkata'));
      } catch (_) {
        tz.setLocalLocation(tz.UTC);
      }
    }
    _tzInitialized = true;
  }

  Future<bool> _ensureInitialized() async {
    if (_initialized) return true;
    await _ensureTimeZone();
    if (kIsWeb) return false;
    try {
      const androidSettings =
          AndroidInitializationSettings('@mipmap/ic_launcher');
      const settings = InitializationSettings(android: androidSettings);
      await _plugin.initialize(settings: settings);
      _initialized = true;
      return true;
    } on MissingPluginException {
      return false;
    } catch (_) {
      return false;
    }
  }

  @override
  Future<NotificationScheduleResult> scheduleReminder(
    ReminderEntity reminder, {
    required String channelName,
    required String channelDescription,
  }) async {
    if (reminder.isDone) {
      await cancelReminder(reminder.notificationId);
      return const NotificationScheduleResult(scheduled: false);
    }

    final ok = await _ensureInitialized();
    if (!ok || defaultTargetPlatform != TargetPlatform.android) {
      return const NotificationScheduleResult(scheduled: false);
    }

    final androidPlugin = _plugin.resolvePlatformSpecificImplementation<
        AndroidFlutterLocalNotificationsPlugin>();

    bool notificationsAllowed = true;
    bool exactAllowed = false;

    if (androidPlugin != null) {
      try {
        final alreadyEnabled = await androidPlugin.areNotificationsEnabled();
        if (alreadyEnabled == false) {
          final granted =
              await androidPlugin.requestNotificationsPermission();
          notificationsAllowed = granted ?? false;
        }
        if (!notificationsAllowed) {
          return const NotificationScheduleResult(
            scheduled: false,
            notificationsDenied: true,
          );
        }

        exactAllowed =
            await androidPlugin.canScheduleExactNotifications() ?? false;
        if (!exactAllowed) {
          exactAllowed =
              await androidPlugin.requestExactAlarmsPermission() ?? false;
        }
      } on MissingPluginException {
        return const NotificationScheduleResult(scheduled: false);
      } catch (_) {
        exactAllowed = false;
      }
    }

    final localTarget = reminder.scheduledLocalDateTime();
    var tzDate = tz.TZDateTime.from(localTarget, tz.local);
    final now = tz.TZDateTime.now(tz.local);
    final matchComponents = switch (reminder.repeat) {
      ReminderRepeat.daily => DateTimeComponents.time,
      ReminderRepeat.weekly => DateTimeComponents.dayOfWeekAndTime,
      ReminderRepeat.none => null,
    };

    if (!tzDate.isAfter(now)) {
      if (matchComponents == null) {
        // One-shot past time: nothing to schedule in the future.
        return NotificationScheduleResult(
          scheduled: false,
          usedInexactFallback: !exactAllowed,
        );
      }
      // Advance recurring trigger into the future so zonedSchedule stays valid.
      final step = reminder.repeat == ReminderRepeat.daily
          ? const Duration(days: 1)
          : const Duration(days: 7);
      while (!tzDate.isAfter(now)) {
        tzDate = tzDate.add(step);
      }
    }

    final scheduleMode = exactAllowed
        ? AndroidScheduleMode.exactAllowWhileIdle
        : AndroidScheduleMode.inexactAllowWhileIdle;

    final details = NotificationDetails(
      android: AndroidNotificationDetails(
        _channelId,
        channelName,
        channelDescription: channelDescription,
        importance: Importance.high,
        priority: Priority.high,
      ),
    );

    final body = [
      if (reminder.propertyCode != null && reminder.propertyCode!.isNotEmpty)
        reminder.propertyCode!,
      if (reminder.notes.trim().isNotEmpty) reminder.notes.trim(),
    ].join(' · ');

    try {
      await _plugin.zonedSchedule(
        id: reminder.notificationId,
        scheduledDate: tzDate,
        notificationDetails: details,
        androidScheduleMode: scheduleMode,
        title: reminder.title,
        body: body.isEmpty ? null : body,
        payload: reminder.id,
        matchDateTimeComponents: matchComponents,
      );
      return NotificationScheduleResult(
        scheduled: true,
        usedInexactFallback: !exactAllowed,
      );
    } on MissingPluginException {
      return const NotificationScheduleResult(scheduled: false);
    } catch (_) {
      return NotificationScheduleResult(
        scheduled: false,
        usedInexactFallback: !exactAllowed,
      );
    }
  }

  @override
  Future<void> cancelReminder(int notificationId) async {
    try {
      await _plugin.cancel(id: notificationId);
    } on MissingPluginException {
      // Ignore in widget/unit test environments.
    } catch (_) {
      // Ignore platform errors on unsupported targets.
    }
  }

  @override
  Future<void> rescheduleAll(
    List<ReminderEntity> pendingReminders, {
    required String channelName,
    required String channelDescription,
  }) async {
    for (final reminder in pendingReminders) {
      if (!reminder.isDone) {
        await scheduleReminder(
          reminder,
          channelName: channelName,
          channelDescription: channelDescription,
        );
      }
    }
  }
}
