import 'package:drift/drift.dart';
import 'package:uuid/uuid.dart';

import '../../domain/entities/schedule.dart';
import '../database/app_database.dart';

/// Drift Data Access Object for reminders, visits, and brokerage payments.
class ScheduleDao {
  ScheduleDao(this.db);

  final AppDatabase db;
  static const Uuid _uuid = Uuid();

  static T _enumByName<T extends Enum>(
    List<T> values,
    String? raw,
    T fallback,
  ) {
    if (raw == null || raw.isEmpty) return fallback;
    for (final v in values) {
      if (v.name == raw) return v;
    }
    return fallback;
  }

  ReminderEntity _mapReminder(Reminder r) {
    return ReminderEntity(
      id: r.id,
      title: r.title,
      type: _enumByName(
        ReminderType.values,
        r.reminderType,
        ReminderType.call,
      ),
      dueDate: scheduleDateOnly(r.dueDateUtc),
      dueTime: r.dueTime,
      propertyCode: r.propertyCode,
      propertyId: r.propertyId,
      repeat: _enumByName(
        ReminderRepeat.values,
        r.repeatMode,
        ReminderRepeat.none,
      ),
      notes: r.notes,
      isDone: r.isDone,
      createdAtUtc: r.createdAtUtc,
    );
  }

  Stream<List<ReminderEntity>> watchReminders() {
    final q = db.select(db.reminders)
      ..orderBy([(r) => OrderingTerm.asc(r.dueDateUtc)]);
    return q.watch().map((rows) => rows.map(_mapReminder).toList());
  }

  Future<ReminderEntity> saveReminder(ReminderEntity reminder) {
    return db.transaction(() async {
      final id = reminder.id.isEmpty ? _uuid.v4() : reminder.id;
      await db.into(db.reminders).insertOnConflictUpdate(
            RemindersCompanion.insert(
              id: id,
              title: reminder.title,
              reminderType: reminder.type.name,
              dueDateUtc: scheduleDateOnly(reminder.dueDate),
              dueTime: Value(reminder.dueTime),
              propertyId: Value(reminder.propertyId),
              propertyCode: Value(reminder.propertyCode),
              repeatMode: Value(reminder.repeat.name),
              notes: Value(reminder.notes),
              isDone: Value(reminder.isDone),
              createdAtUtc: reminder.createdAtUtc,
            ),
          );
      final saved = await (db.select(db.reminders)
            ..where((r) => r.id.equals(id)))
          .getSingle();
      return _mapReminder(saved);
    });
  }

  Future<void> setReminderDone(String id, bool isDone) async {
    await (db.update(db.reminders)..where((r) => r.id.equals(id)))
        .write(RemindersCompanion(isDone: Value(isDone)));
  }

  Future<ReminderEntity?> snoozeReminder(
    String id,
    int daysOrZeroForHour,
  ) {
    return db.transaction(() async {
      final row = await (db.select(db.reminders)..where((r) => r.id.equals(id)))
          .getSingleOrNull();
      if (row == null) return null;
      final next = _mapReminder(row).snoozed(daysOrZeroForHour);
      return saveReminder(next);
    });
  }

  Future<void> deleteReminder(String id) async {
    await (db.delete(db.reminders)..where((r) => r.id.equals(id))).go();
  }

  Future<List<ReminderEntity>> getPendingReminders() async {
    final rows = await (db.select(db.reminders)
          ..where((r) => r.isDone.equals(false)))
        .get();
    return rows.map(_mapReminder).toList();
  }

  SiteVisitEntity _mapVisit(PropertyVisit v) {
    return SiteVisitEntity(
      id: v.id,
      customerName: v.customerName,
      customerId: v.customerId,
      propertyCode: v.propertyCode,
      propertyId: v.propertyId,
      visitDate: scheduleDateOnly(v.visitDateUtc),
      visitTime: v.visitTime,
      rating: v.rating,
      outcome: v.outcome,
      comments: v.comments,
      notes: v.notes,
      createdAtUtc: v.createdAtUtc,
    );
  }

  Stream<List<SiteVisitEntity>> watchVisits() {
    final q = db.select(db.propertyVisits)
      ..orderBy([(v) => OrderingTerm.desc(v.visitDateUtc)]);
    return q.watch().map((rows) => rows.map(_mapVisit).toList());
  }

  Future<SiteVisitEntity> saveVisit(SiteVisitEntity visit) {
    return db.transaction(() async {
      final id = visit.id.isEmpty ? _uuid.v4() : visit.id;
      await db.into(db.propertyVisits).insertOnConflictUpdate(
            PropertyVisitsCompanion.insert(
              id: id,
              propertyId: Value(visit.propertyId),
              propertyCode: Value(visit.propertyCode),
              customerId: Value(visit.customerId),
              customerName: visit.customerName,
              visitDateUtc: scheduleDateOnly(visit.visitDate),
              visitTime: Value(visit.visitTime),
              rating: Value(visit.rating),
              outcome: Value(visit.outcome),
              comments: Value(visit.comments),
              notes: Value(visit.notes),
              createdAtUtc: visit.createdAtUtc,
            ),
          );
      final saved = await (db.select(db.propertyVisits)
            ..where((v) => v.id.equals(id)))
          .getSingle();
      return _mapVisit(saved);
    });
  }

  Future<SiteVisitEntity?> saveVisitFeedback({
    required String id,
    required int rating,
    String? outcome,
    String comments = '',
  }) {
    return db.transaction(() async {
      final existing = await (db.select(db.propertyVisits)
            ..where((v) => v.id.equals(id)))
          .getSingleOrNull();
      if (existing == null) return null;
      await (db.update(db.propertyVisits)..where((v) => v.id.equals(id)))
          .write(
        PropertyVisitsCompanion(
          rating: Value(rating),
          outcome: outcome != null && outcome.isNotEmpty
              ? Value(outcome)
              : const Value.absent(),
          comments: Value(comments),
        ),
      );
      final saved = await (db.select(db.propertyVisits)
            ..where((v) => v.id.equals(id)))
          .getSingle();
      return _mapVisit(saved);
    });
  }

  Future<void> deleteVisit(String id) async {
    await (db.delete(db.propertyVisits)..where((v) => v.id.equals(id))).go();
  }

  Future<List<BrokerageEntity>> _hydrateBrokerages(
    List<BrokerageRecord> rows,
  ) async {
    if (rows.isEmpty) return const <BrokerageEntity>[];
    final ids = rows.map((r) => r.id).toList();
    final payments = await (db.select(db.brokeragePayments)
          ..where((p) => p.brokerageId.isIn(ids))
          ..orderBy([(p) => OrderingTerm.asc(p.paidDateUtc)]))
        .get();

    final partsByBrokerage = <String, List<BrokeragePartPayment>>{};
    for (final p in payments) {
      partsByBrokerage.putIfAbsent(p.brokerageId, () => <BrokeragePartPayment>[]).add(
            BrokeragePartPayment(
              id: p.id,
              amountPaise: p.amountPaise,
              paidDate: scheduleDateOnly(p.paidDateUtc),
              note: p.note,
            ),
          );
    }

    return rows.map((r) {
      return BrokerageEntity(
        id: r.id,
        propertyCode: r.propertyCode,
        propertyId: r.propertyId,
        payer: _enumByName(BrokeragePayer.values, r.payer, BrokeragePayer.buyer),
        salePricePaise: r.salePricePaise,
        commissionType: _enumByName(
          BrokerageCommissionType.values,
          r.commissionType,
          BrokerageCommissionType.percentage,
        ),
        percentageRate: r.percentageRate,
        fixedAmountPaise: r.fixedAmountPaise,
        initialReceivedPaise: r.initialReceivedPaise,
        partPayments:
            partsByBrokerage[r.id] ?? const <BrokeragePartPayment>[],
        dealDate: scheduleDateOnly(r.dealDateUtc),
        notes: r.notes,
        createdAtUtc: r.createdAtUtc,
      );
    }).toList();
  }

  Stream<List<BrokerageEntity>> watchBrokerages() {
    final q = db.select(db.brokerageRecords)
      ..orderBy([(b) => OrderingTerm.desc(b.dealDateUtc)]);
    return q.watch().asyncMap(_hydrateBrokerages);
  }

  Future<BrokerageEntity> saveBrokerage(BrokerageEntity record) {
    return db.transaction(() async {
      final id = record.id.isEmpty ? _uuid.v4() : record.id;
      await db.into(db.brokerageRecords).insertOnConflictUpdate(
            BrokerageRecordsCompanion.insert(
              id: id,
              propertyId: Value(record.propertyId),
              propertyCode: record.propertyCode,
              payer: Value(record.payer.name),
              salePricePaise: Value(record.salePricePaise),
              commissionType: Value(record.commissionType.name),
              percentageRate: Value(record.percentageRate),
              fixedAmountPaise: Value(record.fixedAmountPaise),
              initialReceivedPaise: Value(record.initialReceivedPaise),
              paymentStatus: Value(record.status.name),
              dealDateUtc: scheduleDateOnly(record.dealDate),
              notes: Value(record.notes),
              createdAtUtc: record.createdAtUtc,
            ),
          );

      // Persist explicit part-payments if provided on initial seed/save
      if (record.partPayments.isNotEmpty) {
        await (db.delete(db.brokeragePayments)
              ..where((p) => p.brokerageId.equals(id)))
            .go();
        for (final p in record.partPayments) {
          await db.into(db.brokeragePayments).insert(
                BrokeragePaymentsCompanion.insert(
                  id: p.id.isEmpty ? _uuid.v4() : p.id,
                  brokerageId: id,
                  amountPaise: p.amountPaise,
                  paidDateUtc: scheduleDateOnly(p.paidDate),
                  note: Value(p.note),
                  createdAtUtc: record.createdAtUtc,
                ),
              );
        }
      }

      final row = await (db.select(db.brokerageRecords)
            ..where((b) => b.id.equals(id)))
          .getSingle();
      return (await _hydrateBrokerages([row])).first;
    });
  }

  Future<void> deleteBrokerage(String id) {
    return db.transaction(() async {
      await (db.delete(db.brokeragePayments)
            ..where((p) => p.brokerageId.equals(id)))
          .go();
      await (db.delete(db.brokerageRecords)..where((b) => b.id.equals(id)))
          .go();
    });
  }

  Future<BrokerageEntity?> recordPartPayment({
    required String brokerageId,
    required int amountPaise,
    DateTime? paidDate,
    String note = '',
  }) {
    return db.transaction(() async {
      if (amountPaise <= 0) return null;
      final row = await (db.select(db.brokerageRecords)
            ..where((b) => b.id.equals(brokerageId)))
          .getSingleOrNull();
      if (row == null) return null;

      final current = (await _hydrateBrokerages([row])).first;
      final remaining = current.pendingPaise;
      if (remaining <= 0) return current;
      final clamped = amountPaise > remaining ? remaining : amountPaise;
      final now = DateTime.now().toUtc();

      // Convert any initialReceivedPaise into an explicit payment row first
      if (current.partPayments.isEmpty && current.initialReceivedPaise > 0) {
        await db.into(db.brokeragePayments).insert(
              BrokeragePaymentsCompanion.insert(
                id: _uuid.v4(),
                brokerageId: brokerageId,
                amountPaise: current.initialReceivedPaise,
                paidDateUtc: current.dealDate,
                createdAtUtc: now,
              ),
            );
      }

      await db.into(db.brokeragePayments).insert(
            BrokeragePaymentsCompanion.insert(
              id: _uuid.v4(),
              brokerageId: brokerageId,
              amountPaise: clamped,
              paidDateUtc: scheduleDateOnly(paidDate ?? DateTime.now()),
              note: Value(note),
              createdAtUtc: now,
            ),
          );

      final updatedList = await _hydrateBrokerages([row]);
      final updated = updatedList.first;
      await (db.update(db.brokerageRecords)
            ..where((b) => b.id.equals(brokerageId)))
          .write(BrokerageRecordsCompanion(
        paymentStatus: Value(updated.status.name),
      ));
      return updated;
    });
  }
}
