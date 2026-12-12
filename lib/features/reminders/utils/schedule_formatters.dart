import 'package:intl/intl.dart';

import '../../../core/l10n/l10n.dart';
import '../../../core/widgets/widgets.dart';
import '../../../domain/entities/schedule.dart';

/// Date, time, and enum label helpers for Batch 8 Schedule screens.
abstract final class ScheduleFormatters {
  /// Formats a date-only [DateTime] without timezone shifts (e.g. `14 Mar 2026`).
  static String formatDay(DateTime date) {
    final calendar = DateTime(date.year, date.month, date.day);
    return DateFormat('d MMM yyyy').format(calendar);
  }

  /// Formats `'HH:mm'` 24h time to 12h clock (e.g. `4:30 PM`), or `null` if invalid/empty.
  static String? formatTime12h(String? hhMm) {
    final parsed = parseTimeHhMm(hhMm);
    if (parsed == null) return null;
    final hour24 = parsed.$1;
    final minute = parsed.$2;
    final hour12 = hour24 % 12 == 0 ? 12 : hour24 % 12;
    final period = hour24 < 12 ? 'AM' : 'PM';
    return '$hour12:${minute.toString().padLeft(2, '0')} $period';
  }

  /// Weekday short label for the 14-day strip (`Mon`, `Tue`, ...).
  static String weekdayShort(DateTime date) {
    final calendar = DateTime(date.year, date.month, date.day);
    return DateFormat('EEE').format(calendar);
  }

  /// Month + Year label for brokerage filters (`Mar 2026`).
  static String monthYearLabel(int year, int month) {
    return DateFormat('MMM yyyy').format(DateTime(year, month));
  }

  static String reminderTypeLabel(AppLocalizations l10n, ReminderType type) {
    return switch (type) {
      ReminderType.call => l10n.scheduleTypeCall,
      ReminderType.visit => l10n.scheduleTypeVisit,
      ReminderType.document => l10n.scheduleTypeDocument,
      ReminderType.payment => l10n.scheduleTypePayment,
    };
  }

  static String reminderGroupLabel(
    AppLocalizations l10n,
    ReminderType type,
    int count,
  ) {
    final title = switch (type) {
      ReminderType.call => l10n.scheduleGroupCalls,
      ReminderType.visit => l10n.scheduleGroupVisits,
      ReminderType.document => l10n.scheduleGroupDocuments,
      ReminderType.payment => l10n.scheduleGroupPayments,
    };
    return '$title · $count';
  }

  static AppIconType reminderIcon(ReminderType type) {
    return switch (type) {
      ReminderType.call => AppIconType.call,
      ReminderType.visit => AppIconType.pin,
      ReminderType.document => AppIconType.document,
      ReminderType.payment => AppIconType.rupee,
    };
  }

  static String repeatLabel(AppLocalizations l10n, ReminderRepeat repeat) {
    return switch (repeat) {
      ReminderRepeat.none => l10n.scheduleRepeatNone,
      ReminderRepeat.daily => l10n.scheduleRepeatDaily,
      ReminderRepeat.weekly => l10n.scheduleRepeatWeekly,
    };
  }

  static String payerLabel(AppLocalizations l10n, BrokeragePayer payer) {
    return switch (payer) {
      BrokeragePayer.buyer => l10n.brokerageBuyer,
      BrokeragePayer.seller => l10n.brokerageSeller,
    };
  }

  static String commissionTypeLabel(
    AppLocalizations l10n,
    BrokerageCommissionType type,
  ) {
    return switch (type) {
      BrokerageCommissionType.percentage => l10n.scheduleCalcPercentage,
      BrokerageCommissionType.fixed => l10n.scheduleCalcFixed,
    };
  }

  static String brokerageStatusLabel(
    AppLocalizations l10n,
    BrokeragePaymentStatus status,
  ) {
    return switch (status) {
      BrokeragePaymentStatus.received => l10n.brokerageStatusReceived,
      BrokeragePaymentStatus.partial => l10n.brokerageStatusPartial,
      BrokeragePaymentStatus.pending => l10n.brokerageStatusPending,
    };
  }

  static AppChipTone brokerageStatusTone(BrokeragePaymentStatus status) {
    return switch (status) {
      BrokeragePaymentStatus.received => AppChipTone.success,
      BrokeragePaymentStatus.partial => AppChipTone.warning,
      BrokeragePaymentStatus.pending => AppChipTone.neutral,
    };
  }
}
