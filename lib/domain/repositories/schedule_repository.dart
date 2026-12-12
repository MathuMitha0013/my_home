import '../entities/schedule.dart';

/// Contract for reminders, site visits, and brokerage records.
abstract class ScheduleRepository {
  Stream<List<ReminderEntity>> watchReminders();

  Future<ReminderEntity> saveReminder(ReminderEntity reminder);

  Future<void> setReminderDone(String id, bool isDone);

  Future<ReminderEntity?> snoozeReminder(String id, int daysOrZeroForHour);

  Future<void> deleteReminder(String id);

  Future<List<ReminderEntity>> getPendingReminders();

  Stream<List<SiteVisitEntity>> watchVisits();

  Future<SiteVisitEntity> saveVisit(SiteVisitEntity visit);

  Future<SiteVisitEntity?> saveVisitFeedback({
    required String id,
    required int rating,
    String? outcome,
    String comments = '',
  });

  Future<void> deleteVisit(String id);

  Stream<List<BrokerageEntity>> watchBrokerages();

  Future<BrokerageEntity> saveBrokerage(BrokerageEntity record);

  Future<void> deleteBrokerage(String id);

  Future<BrokerageEntity?> recordPartPayment({
    required String brokerageId,
    required int amountPaise,
    DateTime? paidDate,
    String note = '',
  });
}
