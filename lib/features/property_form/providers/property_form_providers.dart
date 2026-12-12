import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../data/database/database_providers.dart';
import '../../../data/repositories/property_draft_store.dart';
import '../../../data/services/location_service.dart';

/// Offline/device GPS gateway used by `PropertyFormScreen`.
final locationGatewayProvider = Provider<LocationGateway>(
  (_) => const GeolocatorLocationGateway(),
);

/// Persisted property form drafts stored in SQLite (`app_settings`).
final propertyDraftStoreProvider = Provider<PropertyDraftStore>(
  (ref) => PropertyDraftStore(ref.watch(searchAndSettingsDaoProvider)),
);
