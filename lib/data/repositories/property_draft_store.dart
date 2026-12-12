import 'dart:convert';

import 'package:flutter/foundation.dart';

import '../../domain/entities/property_enums.dart';
import '../daos/search_and_settings_dao.dart';

/// Serializable draft snapshot stored locally in SQLite (`app_settings`)
/// so unfinished Add/Edit Property forms survive app restarts.
@immutable
class PropertyFormDraft {
  const PropertyFormDraft({
    required this.draftKey,
    required this.savedAtUtc,
    this.areaUnit = AreaUnit.cents,
    this.customCategoryId,
    this.textValues = const <String, String>{},
    this.dropdownValues = const <String, String?>{},
    this.boolValues = const <String, bool>{},
    this.facilities = const <String>[],
    this.documentStatuses = const <String, String>{},
  });

  final String draftKey;
  final DateTime savedAtUtc;
  final AreaUnit areaUnit;
  final String? customCategoryId;
  final Map<String, String> textValues;
  final Map<String, String?> dropdownValues;
  final Map<String, bool> boolValues;
  final List<String> facilities;
  final Map<String, String> documentStatuses;

  Map<String, dynamic> toJson() => <String, dynamic>{
        'draftKey': draftKey,
        'savedAtUtc': savedAtUtc.toIso8601String(),
        'areaUnit': areaUnit.name,
        'customCategoryId': customCategoryId,
        'textValues': textValues,
        'dropdownValues': dropdownValues,
        'boolValues': boolValues,
        'facilities': facilities,
        'documentStatuses': documentStatuses,
      };

  factory PropertyFormDraft.fromJson(Map<String, dynamic> json) {
    final rawText = (json['textValues'] as Map<String, dynamic>? ?? const {});
    final rawDrop =
        (json['dropdownValues'] as Map<String, dynamic>? ?? const {});
    final rawBool = (json['boolValues'] as Map<String, dynamic>? ?? const {});
    final rawDocs =
        (json['documentStatuses'] as Map<String, dynamic>? ?? const {});
    return PropertyFormDraft(
      draftKey: json['draftKey'] as String? ?? '',
      savedAtUtc: DateTime.tryParse(json['savedAtUtc'] as String? ?? '') ??
          DateTime.now().toUtc(),
      areaUnit: AreaUnit.values.firstWhere(
        (u) => u.name == json['areaUnit'],
        orElse: () => AreaUnit.cents,
      ),
      customCategoryId: json['customCategoryId'] as String?,
      textValues: rawText.map((k, v) => MapEntry(k, v?.toString() ?? '')),
      dropdownValues:
          rawDrop.map((k, v) => MapEntry(k, v?.toString())),
      boolValues: rawBool.map((k, v) => MapEntry(k, v == true)),
      facilities: (json['facilities'] as List<dynamic>? ?? const [])
          .map((e) => e.toString())
          .toList(),
      documentStatuses:
          rawDocs.map((k, v) => MapEntry(k, v?.toString() ?? '')),
    );
  }
}

/// Persists property form drafts inside `app_settings`.
class PropertyDraftStore {
  PropertyDraftStore(this._dao);

  final SearchAndSettingsDao _dao;

  static String draftKeyFor({
    required PropertyCategoryType category,
    String? propertyId,
    String? customCategoryId,
  }) {
    if (propertyId != null && propertyId.isNotEmpty) {
      return 'property_draft:edit:$propertyId';
    }
    if (category == PropertyCategoryType.custom &&
        customCategoryId != null &&
        customCategoryId.isNotEmpty) {
      return 'property_draft:new:custom:$customCategoryId';
    }
    return 'property_draft:new:${category.name}';
  }

  Future<PropertyFormDraft?> loadDraft(String key) async {
    final raw = await _dao.getSetting(key);
    if (raw == null || raw.isEmpty) return null;
    try {
      final decoded = jsonDecode(raw) as Map<String, dynamic>;
      return PropertyFormDraft.fromJson(decoded);
    } catch (_) {
      return null;
    }
  }

  Future<void> saveDraft(PropertyFormDraft draft) async {
    await _dao.setSetting(draft.draftKey, jsonEncode(draft.toJson()));
  }

  Future<void> clearDraft(String key) async {
    await _dao.deleteSetting(key);
  }
}
