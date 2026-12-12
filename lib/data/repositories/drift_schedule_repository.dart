import '../../core/errors/app_exception.dart';
import '../../core/utils/app_logger.dart';
import '../../domain/entities/schedule.dart';
import '../../domain/repositories/schedule_repository.dart';
import '../daos/schedule_dao.dart';

/// Offline SQLite-backed implementation of [ScheduleRepository].
class DriftScheduleRepository implements ScheduleRepository {
  DriftScheduleRepository(this._dao);

  final ScheduleDao _dao;

  @override
  Stream<List<ReminderEntity>> watchReminders() => _dao.watchReminders();

  @override
  Future<ReminderEntity> saveReminder(ReminderEntity reminder) async {
    try {
      return await _dao.saveReminder(reminder);
    } catch (e, st) {
      AppLogger.error('ScheduleRepo', 'saveReminder failed', error: e, stackTrace: st);
      throw AppDatabaseException('Could not save reminder.', cause: e);
    }
  }

  @override
  Future<void> setReminderDone(String id, bool isDone) async {
    try {
      await _dao.setReminderDone(id, isDone);
    } catch (e, st) {
      AppLogger.error('ScheduleRepo', 'setReminderDone failed', error: e, stackTrace: st);
      throw AppDatabaseException('Could not update reminder status.', cause: e);
    }
  }

  @override
  Future<ReminderEntity?> snoozeReminder(
    String id,
    int daysOrZeroForHour,
  ) async {
    try {
      return await _dao.snoozeReminder(id, daysOrZeroForHour);
    } catch (e, st) {
      AppLogger.error('ScheduleRepo', 'snoozeReminder failed', error: e, stackTrace: st);
      throw AppDatabaseException('Could not snooze reminder.', cause: e);
    }
  }

  @override
  Future<void> deleteReminder(String id) async {
    try {
      await _dao.deleteReminder(id);
    } catch (e, st) {
      AppLogger.error('ScheduleRepo', 'deleteReminder failed', error: e, stackTrace: st);
      throw AppDatabaseException('Could not delete reminder.', cause: e);
    }
  }

  @override
  Future<List<ReminderEntity>> getPendingReminders() async {
    try {
      return await _dao.getPendingReminders();
    } catch (e, st) {
      AppLogger.error('ScheduleRepo', 'getPendingReminders failed', error: e, stackTrace: st);
      throw AppDatabaseException('Could not load pending reminders.', cause: e);
    }
  }

  @override
  Stream<List<SiteVisitEntity>> watchVisits() => _dao.watchVisits();

  @override
  Future<SiteVisitEntity> saveVisit(SiteVisitEntity visit) async {
    try {
      return await _dao.saveVisit(visit);
    } catch (e, st) {
      AppLogger.error('ScheduleRepo', 'saveVisit failed', error: e, stackTrace: st);
      throw AppDatabaseException('Could not save visit.', cause: e);
    }
  }

  @override
  Future<SiteVisitEntity?> saveVisitFeedback({
    required String id,
    required int rating,
    String? outcome,
    String comments = '',
  }) async {
    try {
      return await _dao.saveVisitFeedback(
        id: id,
        rating: rating,
        outcome: outcome,
        comments: comments,
      );
    } catch (e, st) {
      AppLogger.error('ScheduleRepo', 'saveVisitFeedback failed', error: e, stackTrace: st);
      throw AppDatabaseException('Could not save visit feedback.', cause: e);
    }
  }

  @override
  Future<void> deleteVisit(String id) async {
    try {
      await _dao.deleteVisit(id);
    } catch (e, st) {
      AppLogger.error('ScheduleRepo', 'deleteVisit failed', error: e, stackTrace: st);
      throw AppDatabaseException('Could not delete visit.', cause: e);
    }
  }

  @override
  Stream<List<BrokerageEntity>> watchBrokerages() => _dao.watchBrokerages();

  @override
  Future<BrokerageEntity> saveBrokerage(BrokerageEntity record) async {
    try {
      return await _dao.saveBrokerage(record);
    } catch (e, st) {
      AppLogger.error('ScheduleRepo', 'saveBrokerage failed', error: e, stackTrace: st);
      throw AppDatabaseException('Could not save brokerage record.', cause: e);
    }
  }

  @override
  Future<void> deleteBrokerage(String id) async {
    try {
      await _dao.deleteBrokerage(id);
    } catch (e, st) {
      AppLogger.error('ScheduleRepo', 'deleteBrokerage failed', error: e, stackTrace: st);
      throw AppDatabaseException('Could not delete brokerage record.', cause: e);
    }
  }

  @override
  Future<BrokerageEntity?> recordPartPayment({
    required String brokerageId,
    required int amountPaise,
    DateTime? paidDate,
    String note = '',
  }) async {
    try {
      return await _dao.recordPartPayment(
        brokerageId: brokerageId,
        amountPaise: amountPaise,
        paidDate: paidDate,
        note: note,
      );
    } catch (e, st) {
      AppLogger.error('ScheduleRepo', 'recordPartPayment failed', error: e, stackTrace: st);
      throw AppDatabaseException('Could not record brokerage payment.', cause: e);
    }
  }
}
