import 'dart:math' as math;

import 'package:flutter/foundation.dart';

/// Category of scheduled reminder matching Batch 8 design.
enum ReminderType {
  call,
  visit,
  document,
  payment,
}

/// Repeat cadence for a scheduled reminder.
enum ReminderRepeat {
  none,
  daily,
  weekly,
}

/// Party paying the brokerage commission.
enum BrokeragePayer {
  buyer,
  seller,
}

/// Commission calculation formula.
enum BrokerageCommissionType {
  percentage,
  fixed,
}

/// Computed settlement state for a brokerage record.
enum BrokeragePaymentStatus {
  pending,
  partial,
  received,
}

/// Mode for opening the unified Batch 8 creation form.
enum ScheduleFormKind {
  reminder,
  visit,
  brokerage,
}

/// Returns a UTC midnight date-only key for safe calendar comparisons.
DateTime scheduleDateOnly(DateTime value) =>
    DateTime.utc(value.year, value.month, value.day);

/// Parses `'HH:mm'` (24-hour) into `(hour, minute)`, or returns `null` if invalid.
(int, int)? parseTimeHhMm(String? value) {
  if (value == null || value.trim().isEmpty) return null;
  final parts = value.trim().split(':');
  if (parts.length != 2) return null;
  final h = int.tryParse(parts[0]);
  final m = int.tryParse(parts[1]);
  if (h == null || m == null || h < 0 || h > 23 || m < 0 || m > 59) {
    return null;
  }
  return (h, m);
}

/// Domain entity for a reminder with local notification and repeat metadata.
@immutable
class ReminderEntity {
  const ReminderEntity({
    required this.id,
    required this.title,
    required this.type,
    required this.dueDate,
    this.dueTime,
    this.propertyCode,
    this.propertyId,
    this.repeat = ReminderRepeat.none,
    this.notes = '',
    this.isDone = false,
    required this.createdAtUtc,
  });

  final String id;
  final String title;
  final ReminderType type;
  final DateTime dueDate;
  final String? dueTime;
  final String? propertyCode;
  final String? propertyId;
  final ReminderRepeat repeat;
  final String notes;
  final bool isDone;
  final DateTime createdAtUtc;

  bool isOverdueOn(DateTime today) {
    if (isDone) return false;
    return scheduleDateOnly(dueDate).isBefore(scheduleDateOnly(today));
  }

  /// Scheduled local [DateTime] combining [dueDate] and [dueTime] (or 09:00 for all-day).
  DateTime scheduledLocalDateTime() {
    final hm = parseTimeHhMm(dueTime);
    final hour = hm?.$1 ?? 9;
    final minute = hm?.$2 ?? 0;
    return DateTime(dueDate.year, dueDate.month, dueDate.day, hour, minute);
  }

  /// Returns a deterministic positive 32-bit notification id for `flutter_local_notifications`.
  int get notificationId => id.hashCode & 0x7fffffff;

  ReminderEntity copyWith({
    String? id,
    String? title,
    ReminderType? type,
    DateTime? dueDate,
    String? dueTime,
    bool clearDueTime = false,
    String? propertyCode,
    bool clearPropertyCode = false,
    String? propertyId,
    bool clearPropertyId = false,
    ReminderRepeat? repeat,
    String? notes,
    bool? isDone,
    DateTime? createdAtUtc,
  }) {
    return ReminderEntity(
      id: id ?? this.id,
      title: title ?? this.title,
      type: type ?? this.type,
      dueDate: dueDate ?? this.dueDate,
      dueTime: clearDueTime ? null : (dueTime ?? this.dueTime),
      propertyCode:
          clearPropertyCode ? null : (propertyCode ?? this.propertyCode),
      propertyId: clearPropertyId ? null : (propertyId ?? this.propertyId),
      repeat: repeat ?? this.repeat,
      notes: notes ?? this.notes,
      isDone: isDone ?? this.isDone,
      createdAtUtc: createdAtUtc ?? this.createdAtUtc,
    );
  }

  /// Applies snooze preset: `0` = +1 hour, `1` = tomorrow 09:00, `7` = +7 days.
  ReminderEntity snoozed(int daysOrZeroForHour) {
    final baseDate = scheduleDateOnly(dueDate);
    if (daysOrZeroForHour <= 0) {
      final hm = parseTimeHhMm(dueTime) ?? (10, 0);
      final totalMinutes = hm.$1 * 60 + hm.$2 + 60;
      final extraDays = totalMinutes ~/ (24 * 60);
      final wrappedMinutes = totalMinutes % (24 * 60);
      final nh = wrappedMinutes ~/ 60;
      final nm = wrappedMinutes % 60;
      final newTime =
          '${nh.toString().padLeft(2, '0')}:${nm.toString().padLeft(2, '0')}';
      return copyWith(
        dueDate: baseDate.add(Duration(days: extraDays)),
        dueTime: newTime,
        isDone: false,
      );
    }

    final nextDate = baseDate.add(Duration(days: daysOrZeroForHour));
    return copyWith(
      dueDate: nextDate,
      dueTime: daysOrZeroForHour == 1 ? '09:00' : dueTime,
      isDone: false,
    );
  }
}

/// Domain entity for a scheduled or completed site visit.
@immutable
class SiteVisitEntity {
  const SiteVisitEntity({
    required this.id,
    required this.customerName,
    this.customerId,
    required this.propertyCode,
    this.propertyId,
    required this.visitDate,
    required this.visitTime,
    this.rating = 0,
    this.outcome,
    this.comments = '',
    this.notes = '',
    required this.createdAtUtc,
  });

  final String id;
  final String customerName;
  final String? customerId;
  final String propertyCode;
  final String? propertyId;
  final DateTime visitDate;
  final String visitTime;
  final int rating;
  final String? outcome;
  final String comments;
  final String notes;
  final DateTime createdAtUtc;

  bool isUpcomingOn(DateTime today) {
    final sameOrAfter =
        !scheduleDateOnly(visitDate).isBefore(scheduleDateOnly(today));
    final hasFeedback =
        rating > 0 || (outcome != null && outcome!.trim().isNotEmpty);
    return sameOrAfter && !hasFeedback;
  }

  bool isScheduledToday(DateTime today) =>
      scheduleDateOnly(visitDate) == scheduleDateOnly(today);

  SiteVisitEntity copyWith({
    String? id,
    String? customerName,
    String? customerId,
    String? propertyCode,
    String? propertyId,
    DateTime? visitDate,
    String? visitTime,
    int? rating,
    String? outcome,
    String? comments,
    String? notes,
    DateTime? createdAtUtc,
  }) {
    return SiteVisitEntity(
      id: id ?? this.id,
      customerName: customerName ?? this.customerName,
      customerId: customerId ?? this.customerId,
      propertyCode: propertyCode ?? this.propertyCode,
      propertyId: propertyId ?? this.propertyId,
      visitDate: visitDate ?? this.visitDate,
      visitTime: visitTime ?? this.visitTime,
      rating: rating ?? this.rating,
      outcome: outcome ?? this.outcome,
      comments: comments ?? this.comments,
      notes: notes ?? this.notes,
      createdAtUtc: createdAtUtc ?? this.createdAtUtc,
    );
  }
}

/// Individual installment / part-payment against a brokerage record.
@immutable
class BrokeragePartPayment {
  const BrokeragePartPayment({
    required this.id,
    required this.amountPaise,
    required this.paidDate,
    this.note = '',
  });

  final String id;
  final int amountPaise;
  final DateTime paidDate;
  final String note;
}

/// Domain entity tracking deal brokerage commission and payment receipts.
@immutable
class BrokerageEntity {
  const BrokerageEntity({
    required this.id,
    required this.propertyCode,
    this.propertyId,
    this.payer = BrokeragePayer.buyer,
    required this.salePricePaise,
    this.commissionType = BrokerageCommissionType.percentage,
    this.percentageRate = 0,
    this.fixedAmountPaise = 0,
    this.initialReceivedPaise = 0,
    this.partPayments = const <BrokeragePartPayment>[],
    required this.dealDate,
    this.notes = '',
    required this.createdAtUtc,
  });

  final String id;
  final String propertyCode;
  final String? propertyId;
  final BrokeragePayer payer;
  final int salePricePaise;
  final BrokerageCommissionType commissionType;
  final double percentageRate;
  final int fixedAmountPaise;
  final int initialReceivedPaise;
  final List<BrokeragePartPayment> partPayments;
  final DateTime dealDate;
  final String notes;
  final DateTime createdAtUtc;

  int get expectedPaise {
    if (commissionType == BrokerageCommissionType.fixed) {
      return math.max(0, fixedAmountPaise);
    }
    if (salePricePaise <= 0 || percentageRate <= 0) return 0;
    return (salePricePaise * percentageRate / 100.0).round();
  }

  int get totalReceivedPaise {
    if (partPayments.isEmpty) {
      return math.max(0, initialReceivedPaise);
    }
    return partPayments.fold<int>(
      0,
      (sum, item) => sum + math.max(0, item.amountPaise),
    );
  }

  /// Auto-calculated pending amount, clamped so it is never negative.
  int get pendingPaise => math.max(0, expectedPaise - totalReceivedPaise);

  BrokeragePaymentStatus get status {
    if (expectedPaise > 0 && totalReceivedPaise >= expectedPaise) {
      return BrokeragePaymentStatus.received;
    }
    if (totalReceivedPaise > 0) {
      return BrokeragePaymentStatus.partial;
    }
    return BrokeragePaymentStatus.pending;
  }

  BrokerageEntity copyWith({
    String? id,
    String? propertyCode,
    String? propertyId,
    BrokeragePayer? payer,
    int? salePricePaise,
    BrokerageCommissionType? commissionType,
    double? percentageRate,
    int? fixedAmountPaise,
    int? initialReceivedPaise,
    List<BrokeragePartPayment>? partPayments,
    DateTime? dealDate,
    String? notes,
    DateTime? createdAtUtc,
  }) {
    return BrokerageEntity(
      id: id ?? this.id,
      propertyCode: propertyCode ?? this.propertyCode,
      propertyId: propertyId ?? this.propertyId,
      payer: payer ?? this.payer,
      salePricePaise: salePricePaise ?? this.salePricePaise,
      commissionType: commissionType ?? this.commissionType,
      percentageRate: percentageRate ?? this.percentageRate,
      fixedAmountPaise: fixedAmountPaise ?? this.fixedAmountPaise,
      initialReceivedPaise: initialReceivedPaise ?? this.initialReceivedPaise,
      partPayments: partPayments ?? this.partPayments,
      dealDate: dealDate ?? this.dealDate,
      notes: notes ?? this.notes,
      createdAtUtc: createdAtUtc ?? this.createdAtUtc,
    );
  }
}

/// Aggregated brokerage summary optionally filtered by year and month.
@immutable
class BrokerageSummary {
  const BrokerageSummary({
    required this.totalExpectedPaise,
    required this.totalReceivedPaise,
    required this.totalPendingPaise,
    required this.collectedPercent,
    required this.deals,
  });

  final int totalExpectedPaise;
  final int totalReceivedPaise;
  final int totalPendingPaise;
  final int collectedPercent;
  final List<BrokerageEntity> deals;
}

/// Pure calculation and filtering helper for brokerage summaries.
abstract final class BrokerageCalculator {
  static BrokerageSummary summarize(
    List<BrokerageEntity> deals, {
    int? year,
    int? month,
  }) {
    final filtered = deals.where((d) {
      if (year != null && d.dealDate.year != year) return false;
      if (month != null && d.dealDate.month != month) return false;
      return true;
    }).toList();

    final expected = filtered.fold<int>(0, (s, d) => s + d.expectedPaise);
    final received = filtered.fold<int>(0, (s, d) => s + d.totalReceivedPaise);
    final pending = math.max(0, expected - received);
    final pct = expected <= 0
        ? 0
        : ((received / expected) * 100).round().clamp(0, 100);

    return BrokerageSummary(
      totalExpectedPaise: expected,
      totalReceivedPaise: received,
      totalPendingPaise: pending,
      collectedPercent: pct,
      deals: List<BrokerageEntity>.unmodifiable(filtered),
    );
  }
}
