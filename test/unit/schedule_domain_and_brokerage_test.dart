import 'package:flutter_test/flutter_test.dart';
import 'package:my_home/data/daos/schedule_dao.dart';
import 'package:my_home/data/repositories/drift_schedule_repository.dart';
import 'package:my_home/domain/entities/schedule.dart';

import '../fixtures/test_database.dart';

void main() {
  final today = DateTime.utc(2026, 3, 14);

  group('ReminderEntity overdue and snooze logic', () {
    test('detects overdue only when dueDate is before today and not done', () {
      final overdue = ReminderEntity(
        id: '1',
        title: 'Call owner',
        type: ReminderType.call,
        dueDate: DateTime.utc(2026, 3, 13),
        dueTime: '10:00',
        createdAtUtc: today,
      );
      expect(overdue.isOverdueOn(today), isTrue);
      expect(overdue.copyWith(isDone: true).isOverdueOn(today), isFalse);

      final todayRem = overdue.copyWith(dueDate: DateTime.utc(2026, 3, 14));
      expect(todayRem.isOverdueOn(today), isFalse);
    });

    test('snooze presets update time and date accurately', () {
      final base = ReminderEntity(
        id: '1',
        title: 'Call Selvaraj',
        type: ReminderType.call,
        dueDate: today,
        dueTime: '10:30',
        createdAtUtc: today,
      );

      final plusHour = base.snoozed(0);
      expect(plusHour.dueDate, today);
      expect(plusHour.dueTime, '11:30');

      final tomorrow = base.snoozed(1);
      expect(tomorrow.dueDate, DateTime.utc(2026, 3, 15));
      expect(tomorrow.dueTime, '09:00');

      final nextWeek = base.snoozed(7);
      expect(nextWeek.dueDate, DateTime.utc(2026, 3, 21));
      expect(nextWeek.dueTime, '10:30');
    });

    test('snooze by 1 hour wraps past midnight cleanly', () {
      final late = ReminderEntity(
        id: '2',
        title: 'Late follow-up',
        type: ReminderType.call,
        dueDate: today,
        dueTime: '23:30',
        createdAtUtc: today,
      );
      final next = late.snoozed(0);
      expect(next.dueDate, DateTime.utc(2026, 3, 15));
      expect(next.dueTime, '00:30');
    });
  });

  group('SiteVisitEntity upcoming vs past classification', () {
    test('upcoming requires date >= today and no feedback', () {
      final upcoming = SiteVisitEntity(
        id: 'v1',
        customerName: 'Murugan K',
        propertyCode: 'PL-0151',
        visitDate: today,
        visitTime: '16:30',
        createdAtUtc: today,
      );
      expect(upcoming.isUpcomingOn(today), isTrue);
      expect(upcoming.isScheduledToday(today), isTrue);

      final ratedToday = upcoming.copyWith(rating: 4);
      expect(ratedToday.isUpcomingOn(today), isFalse);

      final pastNoFeedback = upcoming.copyWith(
        visitDate: DateTime.utc(2026, 3, 10),
      );
      expect(pastNoFeedback.isUpcomingOn(today), isFalse);
    });
  });

  group('BrokerageEntity & BrokerageCalculator', () {
    test('calculates percentage and fixed commission and clamps pending >= 0', () {
      final pctDeal = BrokerageEntity(
        id: 'b1',
        propertyCode: 'HS-0088',
        salePricePaise: 625000000,
        commissionType: BrokerageCommissionType.percentage,
        percentageRate: 2.0,
        initialReceivedPaise: 2500000,
        dealDate: today,
        createdAtUtc: today,
      );
      expect(pctDeal.expectedPaise, 12500000);
      expect(pctDeal.totalReceivedPaise, 2500000);
      expect(pctDeal.pendingPaise, 10000000);
      expect(pctDeal.status, BrokeragePaymentStatus.partial);

      final overpaid = pctDeal.copyWith(initialReceivedPaise: 20000000);
      expect(overpaid.pendingPaise, 0);
      expect(overpaid.status, BrokeragePaymentStatus.received);

      final fixedDeal = BrokerageEntity(
        id: 'b2',
        propertyCode: 'PL-0151',
        salePricePaise: 490000000,
        commissionType: BrokerageCommissionType.fixed,
        fixedAmountPaise: 7500000,
        initialReceivedPaise: 0,
        dealDate: today,
        createdAtUtc: today,
      );
      expect(fixedDeal.expectedPaise, 7500000);
      expect(fixedDeal.status, BrokeragePaymentStatus.pending);
    });

    test('summarizes totals and filters cleanly by month and year', () {
      final deals = <BrokerageEntity>[
        BrokerageEntity(
          id: 'b1',
          propertyCode: 'AP-0035',
          salePricePaise: 890000000,
          commissionType: BrokerageCommissionType.percentage,
          percentageRate: 2.0,
          initialReceivedPaise: 17800000,
          dealDate: DateTime.utc(2026, 3, 10),
          createdAtUtc: today,
        ),
        BrokerageEntity(
          id: 'b2',
          propertyCode: 'LD-0066',
          salePricePaise: 920000000,
          commissionType: BrokerageCommissionType.percentage,
          percentageRate: 1.5,
          initialReceivedPaise: 0,
          dealDate: DateTime.utc(2026, 2, 18),
          createdAtUtc: today,
        ),
      ];

      final all = BrokerageCalculator.summarize(deals);
      expect(all.totalExpectedPaise, 31600000);
      expect(all.totalReceivedPaise, 17800000);
      expect(all.totalPendingPaise, 13800000);
      expect(all.collectedPercent, 56);

      final marchOnly =
          BrokerageCalculator.summarize(deals, year: 2026, month: 3);
      expect(marchOnly.deals.length, 1);
      expect(marchOnly.totalExpectedPaise, 17800000);
      expect(marchOnly.totalReceivedPaise, 17800000);
      expect(marchOnly.totalPendingPaise, 0);
      expect(marchOnly.collectedPercent, 100);
    });

    test('DriftScheduleRepository supports part-payments without exceeding expected', () async {
      final db = await createTestDatabase(anchorToday: today);
      addTearDown(db.close);
      final repo = DriftScheduleRepository(ScheduleDao(db));
      final initial = await repo.watchBrokerages().first;
      final partialDeal = initial.firstWhere((b) => b.id == 'brk-2');
      expect(partialDeal.status, BrokeragePaymentStatus.partial);

      final updated = await repo.recordPartPayment(
        brokerageId: partialDeal.id,
        amountPaise: 99999999,
      );
      expect(updated, isNotNull);
      expect(updated!.pendingPaise, 0);
      expect(updated.status, BrokeragePaymentStatus.received);
    });
  });
}
