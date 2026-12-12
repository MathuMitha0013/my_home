import 'package:drift/drift.dart';

/// Explicit SQLite indexes, FTS5 virtual table, and trigger definitions (`MASTER_SPEC.md` §4, §5, §11).
abstract final class DatabaseSchemaExtensions {
  static const List<String> indexStatements = <String>[
    'CREATE INDEX IF NOT EXISTS idx_properties_code ON properties(code);',
    'CREATE INDEX IF NOT EXISTS idx_properties_cat_status_arch ON properties(category, status, archived_at);',
    'CREATE INDEX IF NOT EXISTS idx_properties_created ON properties(created_at_utc DESC);',
    'CREATE INDEX IF NOT EXISTS idx_locations_district_village ON property_locations(district, village);',
    'CREATE INDEX IF NOT EXISTS idx_measurements_area ON property_measurements(area_sq_ft_x100);',
    'CREATE INDEX IF NOT EXISTS idx_prices_asking ON property_prices(asking_price_paise);',
    'CREATE INDEX IF NOT EXISTS idx_owner_links_prop ON property_owner_links(property_id);',
    'CREATE INDEX IF NOT EXISTS idx_owner_links_owner ON property_owner_links(owner_id);',
    'CREATE INDEX IF NOT EXISTS idx_media_prop_type ON property_media(property_id, media_type, sort_order);',
    'CREATE INDEX IF NOT EXISTS idx_docs_prop ON property_documents(property_id);',
    'CREATE INDEX IF NOT EXISTS idx_features_prop ON property_features(property_id);',
    'CREATE INDEX IF NOT EXISTS idx_custom_fields_cat ON custom_fields(category_id);',
    'CREATE INDEX IF NOT EXISTS idx_custom_values_prop ON custom_field_values(property_id);',
    'CREATE INDEX IF NOT EXISTS idx_price_history_prop ON price_history(property_id, recorded_at_utc DESC);',
    'CREATE INDEX IF NOT EXISTS idx_notes_prop ON property_notes(property_id);',
    'CREATE INDEX IF NOT EXISTS idx_customers_district ON customers(district);',
    'CREATE INDEX IF NOT EXISTS idx_cust_links_cust_prop ON customer_property_links(customer_id, property_id);',
    'CREATE INDEX IF NOT EXISTS idx_visits_prop_date ON property_visits(property_id, visit_date_utc);',
    'CREATE INDEX IF NOT EXISTS idx_reminders_due_done ON reminders(due_date_utc, is_done);',
    'CREATE INDEX IF NOT EXISTS idx_brokerage_prop_date ON brokerage_records(property_id, deal_date_utc);',
    'CREATE INDEX IF NOT EXISTS idx_brokerage_payments_parent ON brokerage_payments(brokerage_id);',
  ];

  static const String createFtsTableSql = '''
CREATE VIRTUAL TABLE IF NOT EXISTS property_search_fts USING fts5(
  property_id UNINDEXED,
  code,
  name,
  category,
  district,
  city,
  village,
  owner_name,
  owner_phone,
  price_text,
  area_text,
  tokenize='unicode61'
);
''';

  static String _refreshRowSql(String propIdExpr) => '''
DELETE FROM property_search_fts
WHERE rowid = (SELECT rowid FROM properties WHERE id = $propIdExpr);
INSERT INTO property_search_fts (
  rowid,
  property_id,
  code,
  name,
  category,
  district,
  city,
  village,
  owner_name,
  owner_phone,
  price_text,
  area_text
)
SELECT
  p.rowid,
  p.id,
  COALESCE(p.code, ''),
  COALESCE(p.name, ''),
  COALESCE(p.category, ''),
  COALESCE(l.district, ''),
  COALESCE(l.city, ''),
  COALESCE(l.village, ''),
  COALESCE((
    SELECT GROUP_CONCAT(o.name, ' ')
    FROM property_owner_links ol
    JOIN property_owners o ON o.id = ol.owner_id
    WHERE ol.property_id = p.id
  ), ''),
  COALESCE((
    SELECT GROUP_CONCAT(o.phone, ' ')
    FROM property_owner_links ol
    JOIN property_owners o ON o.id = ol.owner_id
    WHERE ol.property_id = p.id
  ), ''),
  COALESCE(CAST(pr.asking_price_paise / 100 AS TEXT), ''),
  COALESCE(CAST(pm.area_sq_ft_x100 / 100 AS TEXT), '') || ' ' || COALESCE(pm.primary_unit, '')
FROM properties p
LEFT JOIN property_locations l ON l.property_id = p.id
LEFT JOIN property_prices pr ON pr.property_id = p.id
LEFT JOIN property_measurements pm ON pm.property_id = p.id
WHERE p.id = $propIdExpr AND p.archived_at IS NULL;
''';

  static List<String> get triggerStatements => <String>[
        '''
CREATE TRIGGER IF NOT EXISTS trg_props_fts_ai
AFTER INSERT ON properties
BEGIN
${_refreshRowSql('NEW.id')}
END;
''',
        '''
CREATE TRIGGER IF NOT EXISTS trg_props_fts_au
AFTER UPDATE ON properties
BEGIN
${_refreshRowSql('NEW.id')}
END;
''',
        '''
CREATE TRIGGER IF NOT EXISTS trg_props_fts_ad
AFTER DELETE ON properties
BEGIN
  DELETE FROM property_search_fts WHERE rowid = OLD.rowid;
END;
''',
        '''
CREATE TRIGGER IF NOT EXISTS trg_loc_fts_ai
AFTER INSERT ON property_locations
BEGIN
${_refreshRowSql('NEW.property_id')}
END;
''',
        '''
CREATE TRIGGER IF NOT EXISTS trg_loc_fts_au
AFTER UPDATE ON property_locations
BEGIN
${_refreshRowSql('NEW.property_id')}
END;
''',
        '''
CREATE TRIGGER IF NOT EXISTS trg_meas_fts_ai
AFTER INSERT ON property_measurements
BEGIN
${_refreshRowSql('NEW.property_id')}
END;
''',
        '''
CREATE TRIGGER IF NOT EXISTS trg_meas_fts_au
AFTER UPDATE ON property_measurements
BEGIN
${_refreshRowSql('NEW.property_id')}
END;
''',
        '''
CREATE TRIGGER IF NOT EXISTS trg_price_fts_ai
AFTER INSERT ON property_prices
BEGIN
${_refreshRowSql('NEW.property_id')}
END;
''',
        '''
CREATE TRIGGER IF NOT EXISTS trg_price_fts_au
AFTER UPDATE ON property_prices
BEGIN
${_refreshRowSql('NEW.property_id')}
END;
''',
        '''
CREATE TRIGGER IF NOT EXISTS trg_owner_link_fts_ai
AFTER INSERT ON property_owner_links
BEGIN
${_refreshRowSql('NEW.property_id')}
END;
''',
        '''
CREATE TRIGGER IF NOT EXISTS trg_owner_link_fts_ad
AFTER DELETE ON property_owner_links
BEGIN
${_refreshRowSql('OLD.property_id')}
END;
''',
        '''
CREATE TRIGGER IF NOT EXISTS trg_owner_fts_au
AFTER UPDATE ON property_owners
BEGIN
  DELETE FROM property_search_fts
  WHERE rowid IN (
    SELECT p.rowid
    FROM properties p
    JOIN property_owner_links ol ON ol.property_id = p.id
    WHERE ol.owner_id = NEW.id
  );
  INSERT INTO property_search_fts (
    rowid, property_id, code, name, category, district, city, village,
    owner_name, owner_phone, price_text, area_text
  )
  SELECT
    p.rowid,
    p.id,
    COALESCE(p.code, ''),
    COALESCE(p.name, ''),
    COALESCE(p.category, ''),
    COALESCE(l.district, ''),
    COALESCE(l.city, ''),
    COALESCE(l.village, ''),
    COALESCE((
      SELECT GROUP_CONCAT(o.name, ' ')
      FROM property_owner_links ol
      JOIN property_owners o ON o.id = ol.owner_id
      WHERE ol.property_id = p.id
    ), ''),
    COALESCE((
      SELECT GROUP_CONCAT(o.phone, ' ')
      FROM property_owner_links ol
      JOIN property_owners o ON o.id = ol.owner_id
      WHERE ol.property_id = p.id
    ), ''),
    COALESCE(CAST(pr.asking_price_paise / 100 AS TEXT), ''),
    COALESCE(CAST(pm.area_sq_ft_x100 / 100 AS TEXT), '') || ' ' || COALESCE(pm.primary_unit, '')
  FROM properties p
  LEFT JOIN property_locations l ON l.property_id = p.id
  LEFT JOIN property_prices pr ON pr.property_id = p.id
  LEFT JOIN property_measurements pm ON pm.property_id = p.id
  WHERE p.archived_at IS NULL
    AND p.id IN (
      SELECT property_id FROM property_owner_links WHERE owner_id = NEW.id
    );
END;
''',
      ];

  /// Applies all indexes, FTS5 virtual table, and triggers idempotently.
  static Future<void> applyIndexesAndFts(GeneratedDatabase db) async {
    for (final stmt in indexStatements) {
      await db.customStatement(stmt);
    }
    await db.customStatement(createFtsTableSql);
    for (final trg in triggerStatements) {
      await db.customStatement(trg);
    }
  }

  /// Rebuilds the FTS5 index from live active rows (used after schema upgrades).
  static Future<void> rebuildFtsIndex(GeneratedDatabase db) async {
    await db.customStatement('DELETE FROM property_search_fts;');
    await db.customStatement('''
INSERT INTO property_search_fts (
  rowid, property_id, code, name, category, district, city, village,
  owner_name, owner_phone, price_text, area_text
)
SELECT
  p.rowid,
  p.id,
  COALESCE(p.code, ''),
  COALESCE(p.name, ''),
  COALESCE(p.category, ''),
  COALESCE(l.district, ''),
  COALESCE(l.city, ''),
  COALESCE(l.village, ''),
  COALESCE((
    SELECT GROUP_CONCAT(o.name, ' ')
    FROM property_owner_links ol
    JOIN property_owners o ON o.id = ol.owner_id
    WHERE ol.property_id = p.id
  ), ''),
  COALESCE((
    SELECT GROUP_CONCAT(o.phone, ' ')
    FROM property_owner_links ol
    JOIN property_owners o ON o.id = ol.owner_id
    WHERE ol.property_id = p.id
  ), ''),
  COALESCE(CAST(pr.asking_price_paise / 100 AS TEXT), ''),
  COALESCE(CAST(pm.area_sq_ft_x100 / 100 AS TEXT), '') || ' ' || COALESCE(pm.primary_unit, '')
FROM properties p
LEFT JOIN property_locations l ON l.property_id = p.id
LEFT JOIN property_prices pr ON pr.property_id = p.id
LEFT JOIN property_measurements pm ON pm.property_id = p.id
WHERE p.archived_at IS NULL;
''');
  }
}
