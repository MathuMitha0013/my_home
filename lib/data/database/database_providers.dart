import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../daos/contact_dao.dart';
import '../daos/media_dao.dart';
import '../daos/property_dao.dart';
import '../daos/schedule_dao.dart';
import '../daos/search_and_settings_dao.dart';
import '../repositories/drift_settings_store.dart';
import 'app_database.dart';

/// Singleton Drift SQLite database provider (`Stage 3`).
///
/// Overridden in tests with `AppDatabase.inMemory()`.
final appDatabaseProvider = Provider<AppDatabase>((ref) {
  final db = AppDatabase();
  ref.onDispose(db.close);
  return db;
});

final propertyDaoProvider = Provider<PropertyDao>(
  (ref) => PropertyDao(ref.watch(appDatabaseProvider)),
);

final mediaDaoProvider = Provider<MediaDao>(
  (ref) => MediaDao(ref.watch(appDatabaseProvider)),
);

final contactDaoProvider = Provider<ContactDao>(
  (ref) => ContactDao(ref.watch(appDatabaseProvider)),
);

final scheduleDaoProvider = Provider<ScheduleDao>(
  (ref) => ScheduleDao(ref.watch(appDatabaseProvider)),
);

final searchAndSettingsDaoProvider = Provider<SearchAndSettingsDao>(
  (ref) => SearchAndSettingsDao(ref.watch(appDatabaseProvider)),
);

final driftSettingsStoreProvider = Provider<DriftSettingsStore>(
  (ref) => DriftSettingsStore(ref.watch(searchAndSettingsDaoProvider)),
);
