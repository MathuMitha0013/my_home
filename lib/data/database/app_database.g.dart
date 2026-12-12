// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_database.dart';

// ignore_for_file: type=lint
class $PropertyCategoriesTable extends PropertyCategories
    with TableInfo<$PropertyCategoriesTable, PropertyCategory> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $PropertyCategoriesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _nameEnMeta = const VerificationMeta('nameEn');
  @override
  late final GeneratedColumn<String> nameEn = GeneratedColumn<String>(
    'name_en',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _nameTaMeta = const VerificationMeta('nameTa');
  @override
  late final GeneratedColumn<String> nameTa = GeneratedColumn<String>(
    'name_ta',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _slugMeta = const VerificationMeta('slug');
  @override
  late final GeneratedColumn<String> slug = GeneratedColumn<String>(
    'slug',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways('UNIQUE'),
  );
  static const VerificationMeta _isSystemMeta = const VerificationMeta(
    'isSystem',
  );
  @override
  late final GeneratedColumn<bool> isSystem = GeneratedColumn<bool>(
    'is_system',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_system" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _sortOrderMeta = const VerificationMeta(
    'sortOrder',
  );
  @override
  late final GeneratedColumn<int> sortOrder = GeneratedColumn<int>(
    'sort_order',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _createdAtUtcMeta = const VerificationMeta(
    'createdAtUtc',
  );
  @override
  late final GeneratedColumn<DateTime> createdAtUtc = GeneratedColumn<DateTime>(
    'created_at_utc',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    nameEn,
    nameTa,
    slug,
    isSystem,
    sortOrder,
    createdAtUtc,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'property_categories';
  @override
  VerificationContext validateIntegrity(
    Insertable<PropertyCategory> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('name_en')) {
      context.handle(
        _nameEnMeta,
        nameEn.isAcceptableOrUnknown(data['name_en']!, _nameEnMeta),
      );
    } else if (isInserting) {
      context.missing(_nameEnMeta);
    }
    if (data.containsKey('name_ta')) {
      context.handle(
        _nameTaMeta,
        nameTa.isAcceptableOrUnknown(data['name_ta']!, _nameTaMeta),
      );
    }
    if (data.containsKey('slug')) {
      context.handle(
        _slugMeta,
        slug.isAcceptableOrUnknown(data['slug']!, _slugMeta),
      );
    } else if (isInserting) {
      context.missing(_slugMeta);
    }
    if (data.containsKey('is_system')) {
      context.handle(
        _isSystemMeta,
        isSystem.isAcceptableOrUnknown(data['is_system']!, _isSystemMeta),
      );
    }
    if (data.containsKey('sort_order')) {
      context.handle(
        _sortOrderMeta,
        sortOrder.isAcceptableOrUnknown(data['sort_order']!, _sortOrderMeta),
      );
    }
    if (data.containsKey('created_at_utc')) {
      context.handle(
        _createdAtUtcMeta,
        createdAtUtc.isAcceptableOrUnknown(
          data['created_at_utc']!,
          _createdAtUtcMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_createdAtUtcMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  PropertyCategory map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return PropertyCategory(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      nameEn: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name_en'],
      )!,
      nameTa: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name_ta'],
      )!,
      slug: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}slug'],
      )!,
      isSystem: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_system'],
      )!,
      sortOrder: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}sort_order'],
      )!,
      createdAtUtc: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at_utc'],
      )!,
    );
  }

  @override
  $PropertyCategoriesTable createAlias(String alias) {
    return $PropertyCategoriesTable(attachedDatabase, alias);
  }
}

class PropertyCategory extends DataClass
    implements Insertable<PropertyCategory> {
  final String id;
  final String nameEn;
  final String nameTa;
  final String slug;
  final bool isSystem;
  final int sortOrder;
  final DateTime createdAtUtc;
  const PropertyCategory({
    required this.id,
    required this.nameEn,
    required this.nameTa,
    required this.slug,
    required this.isSystem,
    required this.sortOrder,
    required this.createdAtUtc,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['name_en'] = Variable<String>(nameEn);
    map['name_ta'] = Variable<String>(nameTa);
    map['slug'] = Variable<String>(slug);
    map['is_system'] = Variable<bool>(isSystem);
    map['sort_order'] = Variable<int>(sortOrder);
    map['created_at_utc'] = Variable<DateTime>(createdAtUtc);
    return map;
  }

  PropertyCategoriesCompanion toCompanion(bool nullToAbsent) {
    return PropertyCategoriesCompanion(
      id: Value(id),
      nameEn: Value(nameEn),
      nameTa: Value(nameTa),
      slug: Value(slug),
      isSystem: Value(isSystem),
      sortOrder: Value(sortOrder),
      createdAtUtc: Value(createdAtUtc),
    );
  }

  factory PropertyCategory.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return PropertyCategory(
      id: serializer.fromJson<String>(json['id']),
      nameEn: serializer.fromJson<String>(json['nameEn']),
      nameTa: serializer.fromJson<String>(json['nameTa']),
      slug: serializer.fromJson<String>(json['slug']),
      isSystem: serializer.fromJson<bool>(json['isSystem']),
      sortOrder: serializer.fromJson<int>(json['sortOrder']),
      createdAtUtc: serializer.fromJson<DateTime>(json['createdAtUtc']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'nameEn': serializer.toJson<String>(nameEn),
      'nameTa': serializer.toJson<String>(nameTa),
      'slug': serializer.toJson<String>(slug),
      'isSystem': serializer.toJson<bool>(isSystem),
      'sortOrder': serializer.toJson<int>(sortOrder),
      'createdAtUtc': serializer.toJson<DateTime>(createdAtUtc),
    };
  }

  PropertyCategory copyWith({
    String? id,
    String? nameEn,
    String? nameTa,
    String? slug,
    bool? isSystem,
    int? sortOrder,
    DateTime? createdAtUtc,
  }) => PropertyCategory(
    id: id ?? this.id,
    nameEn: nameEn ?? this.nameEn,
    nameTa: nameTa ?? this.nameTa,
    slug: slug ?? this.slug,
    isSystem: isSystem ?? this.isSystem,
    sortOrder: sortOrder ?? this.sortOrder,
    createdAtUtc: createdAtUtc ?? this.createdAtUtc,
  );
  PropertyCategory copyWithCompanion(PropertyCategoriesCompanion data) {
    return PropertyCategory(
      id: data.id.present ? data.id.value : this.id,
      nameEn: data.nameEn.present ? data.nameEn.value : this.nameEn,
      nameTa: data.nameTa.present ? data.nameTa.value : this.nameTa,
      slug: data.slug.present ? data.slug.value : this.slug,
      isSystem: data.isSystem.present ? data.isSystem.value : this.isSystem,
      sortOrder: data.sortOrder.present ? data.sortOrder.value : this.sortOrder,
      createdAtUtc: data.createdAtUtc.present
          ? data.createdAtUtc.value
          : this.createdAtUtc,
    );
  }

  @override
  String toString() {
    return (StringBuffer('PropertyCategory(')
          ..write('id: $id, ')
          ..write('nameEn: $nameEn, ')
          ..write('nameTa: $nameTa, ')
          ..write('slug: $slug, ')
          ..write('isSystem: $isSystem, ')
          ..write('sortOrder: $sortOrder, ')
          ..write('createdAtUtc: $createdAtUtc')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, nameEn, nameTa, slug, isSystem, sortOrder, createdAtUtc);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is PropertyCategory &&
          other.id == this.id &&
          other.nameEn == this.nameEn &&
          other.nameTa == this.nameTa &&
          other.slug == this.slug &&
          other.isSystem == this.isSystem &&
          other.sortOrder == this.sortOrder &&
          other.createdAtUtc == this.createdAtUtc);
}

class PropertyCategoriesCompanion extends UpdateCompanion<PropertyCategory> {
  final Value<String> id;
  final Value<String> nameEn;
  final Value<String> nameTa;
  final Value<String> slug;
  final Value<bool> isSystem;
  final Value<int> sortOrder;
  final Value<DateTime> createdAtUtc;
  final Value<int> rowid;
  const PropertyCategoriesCompanion({
    this.id = const Value.absent(),
    this.nameEn = const Value.absent(),
    this.nameTa = const Value.absent(),
    this.slug = const Value.absent(),
    this.isSystem = const Value.absent(),
    this.sortOrder = const Value.absent(),
    this.createdAtUtc = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  PropertyCategoriesCompanion.insert({
    required String id,
    required String nameEn,
    this.nameTa = const Value.absent(),
    required String slug,
    this.isSystem = const Value.absent(),
    this.sortOrder = const Value.absent(),
    required DateTime createdAtUtc,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       nameEn = Value(nameEn),
       slug = Value(slug),
       createdAtUtc = Value(createdAtUtc);
  static Insertable<PropertyCategory> custom({
    Expression<String>? id,
    Expression<String>? nameEn,
    Expression<String>? nameTa,
    Expression<String>? slug,
    Expression<bool>? isSystem,
    Expression<int>? sortOrder,
    Expression<DateTime>? createdAtUtc,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (nameEn != null) 'name_en': nameEn,
      if (nameTa != null) 'name_ta': nameTa,
      if (slug != null) 'slug': slug,
      if (isSystem != null) 'is_system': isSystem,
      if (sortOrder != null) 'sort_order': sortOrder,
      if (createdAtUtc != null) 'created_at_utc': createdAtUtc,
      if (rowid != null) 'rowid': rowid,
    });
  }

  PropertyCategoriesCompanion copyWith({
    Value<String>? id,
    Value<String>? nameEn,
    Value<String>? nameTa,
    Value<String>? slug,
    Value<bool>? isSystem,
    Value<int>? sortOrder,
    Value<DateTime>? createdAtUtc,
    Value<int>? rowid,
  }) {
    return PropertyCategoriesCompanion(
      id: id ?? this.id,
      nameEn: nameEn ?? this.nameEn,
      nameTa: nameTa ?? this.nameTa,
      slug: slug ?? this.slug,
      isSystem: isSystem ?? this.isSystem,
      sortOrder: sortOrder ?? this.sortOrder,
      createdAtUtc: createdAtUtc ?? this.createdAtUtc,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (nameEn.present) {
      map['name_en'] = Variable<String>(nameEn.value);
    }
    if (nameTa.present) {
      map['name_ta'] = Variable<String>(nameTa.value);
    }
    if (slug.present) {
      map['slug'] = Variable<String>(slug.value);
    }
    if (isSystem.present) {
      map['is_system'] = Variable<bool>(isSystem.value);
    }
    if (sortOrder.present) {
      map['sort_order'] = Variable<int>(sortOrder.value);
    }
    if (createdAtUtc.present) {
      map['created_at_utc'] = Variable<DateTime>(createdAtUtc.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('PropertyCategoriesCompanion(')
          ..write('id: $id, ')
          ..write('nameEn: $nameEn, ')
          ..write('nameTa: $nameTa, ')
          ..write('slug: $slug, ')
          ..write('isSystem: $isSystem, ')
          ..write('sortOrder: $sortOrder, ')
          ..write('createdAtUtc: $createdAtUtc, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $PropertiesTable extends Properties
    with TableInfo<$PropertiesTable, Property> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $PropertiesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _codeMeta = const VerificationMeta('code');
  @override
  late final GeneratedColumn<String> code = GeneratedColumn<String>(
    'code',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways('UNIQUE'),
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _categoryMeta = const VerificationMeta(
    'category',
  );
  @override
  late final GeneratedColumn<String> category = GeneratedColumn<String>(
    'category',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _customCategoryIdMeta = const VerificationMeta(
    'customCategoryId',
  );
  @override
  late final GeneratedColumn<String> customCategoryId = GeneratedColumn<String>(
    'custom_category_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES property_categories (id) ON DELETE SET NULL',
    ),
  );
  static const VerificationMeta _purposeMeta = const VerificationMeta(
    'purpose',
  );
  @override
  late final GeneratedColumn<String> purpose = GeneratedColumn<String>(
    'purpose',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _statusMeta = const VerificationMeta('status');
  @override
  late final GeneratedColumn<String> status = GeneratedColumn<String>(
    'status',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _descriptionMeta = const VerificationMeta(
    'description',
  );
  @override
  late final GeneratedColumn<String> description = GeneratedColumn<String>(
    'description',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _isFavoriteMeta = const VerificationMeta(
    'isFavorite',
  );
  @override
  late final GeneratedColumn<bool> isFavorite = GeneratedColumn<bool>(
    'is_favorite',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_favorite" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _isShortlistedMeta = const VerificationMeta(
    'isShortlisted',
  );
  @override
  late final GeneratedColumn<bool> isShortlisted = GeneratedColumn<bool>(
    'is_shortlisted',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_shortlisted" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _photoCountMeta = const VerificationMeta(
    'photoCount',
  );
  @override
  late final GeneratedColumn<int> photoCount = GeneratedColumn<int>(
    'photo_count',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _archivedAtMeta = const VerificationMeta(
    'archivedAt',
  );
  @override
  late final GeneratedColumn<DateTime> archivedAt = GeneratedColumn<DateTime>(
    'archived_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _createdAtUtcMeta = const VerificationMeta(
    'createdAtUtc',
  );
  @override
  late final GeneratedColumn<DateTime> createdAtUtc = GeneratedColumn<DateTime>(
    'created_at_utc',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtUtcMeta = const VerificationMeta(
    'updatedAtUtc',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAtUtc = GeneratedColumn<DateTime>(
    'updated_at_utc',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    code,
    name,
    category,
    customCategoryId,
    purpose,
    status,
    description,
    isFavorite,
    isShortlisted,
    photoCount,
    archivedAt,
    createdAtUtc,
    updatedAtUtc,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'properties';
  @override
  VerificationContext validateIntegrity(
    Insertable<Property> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('code')) {
      context.handle(
        _codeMeta,
        code.isAcceptableOrUnknown(data['code']!, _codeMeta),
      );
    } else if (isInserting) {
      context.missing(_codeMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('category')) {
      context.handle(
        _categoryMeta,
        category.isAcceptableOrUnknown(data['category']!, _categoryMeta),
      );
    } else if (isInserting) {
      context.missing(_categoryMeta);
    }
    if (data.containsKey('custom_category_id')) {
      context.handle(
        _customCategoryIdMeta,
        customCategoryId.isAcceptableOrUnknown(
          data['custom_category_id']!,
          _customCategoryIdMeta,
        ),
      );
    }
    if (data.containsKey('purpose')) {
      context.handle(
        _purposeMeta,
        purpose.isAcceptableOrUnknown(data['purpose']!, _purposeMeta),
      );
    } else if (isInserting) {
      context.missing(_purposeMeta);
    }
    if (data.containsKey('status')) {
      context.handle(
        _statusMeta,
        status.isAcceptableOrUnknown(data['status']!, _statusMeta),
      );
    } else if (isInserting) {
      context.missing(_statusMeta);
    }
    if (data.containsKey('description')) {
      context.handle(
        _descriptionMeta,
        description.isAcceptableOrUnknown(
          data['description']!,
          _descriptionMeta,
        ),
      );
    }
    if (data.containsKey('is_favorite')) {
      context.handle(
        _isFavoriteMeta,
        isFavorite.isAcceptableOrUnknown(data['is_favorite']!, _isFavoriteMeta),
      );
    }
    if (data.containsKey('is_shortlisted')) {
      context.handle(
        _isShortlistedMeta,
        isShortlisted.isAcceptableOrUnknown(
          data['is_shortlisted']!,
          _isShortlistedMeta,
        ),
      );
    }
    if (data.containsKey('photo_count')) {
      context.handle(
        _photoCountMeta,
        photoCount.isAcceptableOrUnknown(data['photo_count']!, _photoCountMeta),
      );
    }
    if (data.containsKey('archived_at')) {
      context.handle(
        _archivedAtMeta,
        archivedAt.isAcceptableOrUnknown(data['archived_at']!, _archivedAtMeta),
      );
    }
    if (data.containsKey('created_at_utc')) {
      context.handle(
        _createdAtUtcMeta,
        createdAtUtc.isAcceptableOrUnknown(
          data['created_at_utc']!,
          _createdAtUtcMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_createdAtUtcMeta);
    }
    if (data.containsKey('updated_at_utc')) {
      context.handle(
        _updatedAtUtcMeta,
        updatedAtUtc.isAcceptableOrUnknown(
          data['updated_at_utc']!,
          _updatedAtUtcMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_updatedAtUtcMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Property map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Property(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      code: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}code'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      category: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}category'],
      )!,
      customCategoryId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}custom_category_id'],
      ),
      purpose: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}purpose'],
      )!,
      status: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}status'],
      )!,
      description: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}description'],
      )!,
      isFavorite: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_favorite'],
      )!,
      isShortlisted: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_shortlisted'],
      )!,
      photoCount: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}photo_count'],
      )!,
      archivedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}archived_at'],
      ),
      createdAtUtc: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at_utc'],
      )!,
      updatedAtUtc: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at_utc'],
      )!,
    );
  }

  @override
  $PropertiesTable createAlias(String alias) {
    return $PropertiesTable(attachedDatabase, alias);
  }
}

class Property extends DataClass implements Insertable<Property> {
  final String id;
  final String code;
  final String name;
  final String category;
  final String? customCategoryId;
  final String purpose;
  final String status;
  final String description;
  final bool isFavorite;
  final bool isShortlisted;
  final int photoCount;
  final DateTime? archivedAt;
  final DateTime createdAtUtc;
  final DateTime updatedAtUtc;
  const Property({
    required this.id,
    required this.code,
    required this.name,
    required this.category,
    this.customCategoryId,
    required this.purpose,
    required this.status,
    required this.description,
    required this.isFavorite,
    required this.isShortlisted,
    required this.photoCount,
    this.archivedAt,
    required this.createdAtUtc,
    required this.updatedAtUtc,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['code'] = Variable<String>(code);
    map['name'] = Variable<String>(name);
    map['category'] = Variable<String>(category);
    if (!nullToAbsent || customCategoryId != null) {
      map['custom_category_id'] = Variable<String>(customCategoryId);
    }
    map['purpose'] = Variable<String>(purpose);
    map['status'] = Variable<String>(status);
    map['description'] = Variable<String>(description);
    map['is_favorite'] = Variable<bool>(isFavorite);
    map['is_shortlisted'] = Variable<bool>(isShortlisted);
    map['photo_count'] = Variable<int>(photoCount);
    if (!nullToAbsent || archivedAt != null) {
      map['archived_at'] = Variable<DateTime>(archivedAt);
    }
    map['created_at_utc'] = Variable<DateTime>(createdAtUtc);
    map['updated_at_utc'] = Variable<DateTime>(updatedAtUtc);
    return map;
  }

  PropertiesCompanion toCompanion(bool nullToAbsent) {
    return PropertiesCompanion(
      id: Value(id),
      code: Value(code),
      name: Value(name),
      category: Value(category),
      customCategoryId: customCategoryId == null && nullToAbsent
          ? const Value.absent()
          : Value(customCategoryId),
      purpose: Value(purpose),
      status: Value(status),
      description: Value(description),
      isFavorite: Value(isFavorite),
      isShortlisted: Value(isShortlisted),
      photoCount: Value(photoCount),
      archivedAt: archivedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(archivedAt),
      createdAtUtc: Value(createdAtUtc),
      updatedAtUtc: Value(updatedAtUtc),
    );
  }

  factory Property.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Property(
      id: serializer.fromJson<String>(json['id']),
      code: serializer.fromJson<String>(json['code']),
      name: serializer.fromJson<String>(json['name']),
      category: serializer.fromJson<String>(json['category']),
      customCategoryId: serializer.fromJson<String?>(json['customCategoryId']),
      purpose: serializer.fromJson<String>(json['purpose']),
      status: serializer.fromJson<String>(json['status']),
      description: serializer.fromJson<String>(json['description']),
      isFavorite: serializer.fromJson<bool>(json['isFavorite']),
      isShortlisted: serializer.fromJson<bool>(json['isShortlisted']),
      photoCount: serializer.fromJson<int>(json['photoCount']),
      archivedAt: serializer.fromJson<DateTime?>(json['archivedAt']),
      createdAtUtc: serializer.fromJson<DateTime>(json['createdAtUtc']),
      updatedAtUtc: serializer.fromJson<DateTime>(json['updatedAtUtc']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'code': serializer.toJson<String>(code),
      'name': serializer.toJson<String>(name),
      'category': serializer.toJson<String>(category),
      'customCategoryId': serializer.toJson<String?>(customCategoryId),
      'purpose': serializer.toJson<String>(purpose),
      'status': serializer.toJson<String>(status),
      'description': serializer.toJson<String>(description),
      'isFavorite': serializer.toJson<bool>(isFavorite),
      'isShortlisted': serializer.toJson<bool>(isShortlisted),
      'photoCount': serializer.toJson<int>(photoCount),
      'archivedAt': serializer.toJson<DateTime?>(archivedAt),
      'createdAtUtc': serializer.toJson<DateTime>(createdAtUtc),
      'updatedAtUtc': serializer.toJson<DateTime>(updatedAtUtc),
    };
  }

  Property copyWith({
    String? id,
    String? code,
    String? name,
    String? category,
    Value<String?> customCategoryId = const Value.absent(),
    String? purpose,
    String? status,
    String? description,
    bool? isFavorite,
    bool? isShortlisted,
    int? photoCount,
    Value<DateTime?> archivedAt = const Value.absent(),
    DateTime? createdAtUtc,
    DateTime? updatedAtUtc,
  }) => Property(
    id: id ?? this.id,
    code: code ?? this.code,
    name: name ?? this.name,
    category: category ?? this.category,
    customCategoryId: customCategoryId.present
        ? customCategoryId.value
        : this.customCategoryId,
    purpose: purpose ?? this.purpose,
    status: status ?? this.status,
    description: description ?? this.description,
    isFavorite: isFavorite ?? this.isFavorite,
    isShortlisted: isShortlisted ?? this.isShortlisted,
    photoCount: photoCount ?? this.photoCount,
    archivedAt: archivedAt.present ? archivedAt.value : this.archivedAt,
    createdAtUtc: createdAtUtc ?? this.createdAtUtc,
    updatedAtUtc: updatedAtUtc ?? this.updatedAtUtc,
  );
  Property copyWithCompanion(PropertiesCompanion data) {
    return Property(
      id: data.id.present ? data.id.value : this.id,
      code: data.code.present ? data.code.value : this.code,
      name: data.name.present ? data.name.value : this.name,
      category: data.category.present ? data.category.value : this.category,
      customCategoryId: data.customCategoryId.present
          ? data.customCategoryId.value
          : this.customCategoryId,
      purpose: data.purpose.present ? data.purpose.value : this.purpose,
      status: data.status.present ? data.status.value : this.status,
      description: data.description.present
          ? data.description.value
          : this.description,
      isFavorite: data.isFavorite.present
          ? data.isFavorite.value
          : this.isFavorite,
      isShortlisted: data.isShortlisted.present
          ? data.isShortlisted.value
          : this.isShortlisted,
      photoCount: data.photoCount.present
          ? data.photoCount.value
          : this.photoCount,
      archivedAt: data.archivedAt.present
          ? data.archivedAt.value
          : this.archivedAt,
      createdAtUtc: data.createdAtUtc.present
          ? data.createdAtUtc.value
          : this.createdAtUtc,
      updatedAtUtc: data.updatedAtUtc.present
          ? data.updatedAtUtc.value
          : this.updatedAtUtc,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Property(')
          ..write('id: $id, ')
          ..write('code: $code, ')
          ..write('name: $name, ')
          ..write('category: $category, ')
          ..write('customCategoryId: $customCategoryId, ')
          ..write('purpose: $purpose, ')
          ..write('status: $status, ')
          ..write('description: $description, ')
          ..write('isFavorite: $isFavorite, ')
          ..write('isShortlisted: $isShortlisted, ')
          ..write('photoCount: $photoCount, ')
          ..write('archivedAt: $archivedAt, ')
          ..write('createdAtUtc: $createdAtUtc, ')
          ..write('updatedAtUtc: $updatedAtUtc')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    code,
    name,
    category,
    customCategoryId,
    purpose,
    status,
    description,
    isFavorite,
    isShortlisted,
    photoCount,
    archivedAt,
    createdAtUtc,
    updatedAtUtc,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Property &&
          other.id == this.id &&
          other.code == this.code &&
          other.name == this.name &&
          other.category == this.category &&
          other.customCategoryId == this.customCategoryId &&
          other.purpose == this.purpose &&
          other.status == this.status &&
          other.description == this.description &&
          other.isFavorite == this.isFavorite &&
          other.isShortlisted == this.isShortlisted &&
          other.photoCount == this.photoCount &&
          other.archivedAt == this.archivedAt &&
          other.createdAtUtc == this.createdAtUtc &&
          other.updatedAtUtc == this.updatedAtUtc);
}

class PropertiesCompanion extends UpdateCompanion<Property> {
  final Value<String> id;
  final Value<String> code;
  final Value<String> name;
  final Value<String> category;
  final Value<String?> customCategoryId;
  final Value<String> purpose;
  final Value<String> status;
  final Value<String> description;
  final Value<bool> isFavorite;
  final Value<bool> isShortlisted;
  final Value<int> photoCount;
  final Value<DateTime?> archivedAt;
  final Value<DateTime> createdAtUtc;
  final Value<DateTime> updatedAtUtc;
  final Value<int> rowid;
  const PropertiesCompanion({
    this.id = const Value.absent(),
    this.code = const Value.absent(),
    this.name = const Value.absent(),
    this.category = const Value.absent(),
    this.customCategoryId = const Value.absent(),
    this.purpose = const Value.absent(),
    this.status = const Value.absent(),
    this.description = const Value.absent(),
    this.isFavorite = const Value.absent(),
    this.isShortlisted = const Value.absent(),
    this.photoCount = const Value.absent(),
    this.archivedAt = const Value.absent(),
    this.createdAtUtc = const Value.absent(),
    this.updatedAtUtc = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  PropertiesCompanion.insert({
    required String id,
    required String code,
    required String name,
    required String category,
    this.customCategoryId = const Value.absent(),
    required String purpose,
    required String status,
    this.description = const Value.absent(),
    this.isFavorite = const Value.absent(),
    this.isShortlisted = const Value.absent(),
    this.photoCount = const Value.absent(),
    this.archivedAt = const Value.absent(),
    required DateTime createdAtUtc,
    required DateTime updatedAtUtc,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       code = Value(code),
       name = Value(name),
       category = Value(category),
       purpose = Value(purpose),
       status = Value(status),
       createdAtUtc = Value(createdAtUtc),
       updatedAtUtc = Value(updatedAtUtc);
  static Insertable<Property> custom({
    Expression<String>? id,
    Expression<String>? code,
    Expression<String>? name,
    Expression<String>? category,
    Expression<String>? customCategoryId,
    Expression<String>? purpose,
    Expression<String>? status,
    Expression<String>? description,
    Expression<bool>? isFavorite,
    Expression<bool>? isShortlisted,
    Expression<int>? photoCount,
    Expression<DateTime>? archivedAt,
    Expression<DateTime>? createdAtUtc,
    Expression<DateTime>? updatedAtUtc,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (code != null) 'code': code,
      if (name != null) 'name': name,
      if (category != null) 'category': category,
      if (customCategoryId != null) 'custom_category_id': customCategoryId,
      if (purpose != null) 'purpose': purpose,
      if (status != null) 'status': status,
      if (description != null) 'description': description,
      if (isFavorite != null) 'is_favorite': isFavorite,
      if (isShortlisted != null) 'is_shortlisted': isShortlisted,
      if (photoCount != null) 'photo_count': photoCount,
      if (archivedAt != null) 'archived_at': archivedAt,
      if (createdAtUtc != null) 'created_at_utc': createdAtUtc,
      if (updatedAtUtc != null) 'updated_at_utc': updatedAtUtc,
      if (rowid != null) 'rowid': rowid,
    });
  }

  PropertiesCompanion copyWith({
    Value<String>? id,
    Value<String>? code,
    Value<String>? name,
    Value<String>? category,
    Value<String?>? customCategoryId,
    Value<String>? purpose,
    Value<String>? status,
    Value<String>? description,
    Value<bool>? isFavorite,
    Value<bool>? isShortlisted,
    Value<int>? photoCount,
    Value<DateTime?>? archivedAt,
    Value<DateTime>? createdAtUtc,
    Value<DateTime>? updatedAtUtc,
    Value<int>? rowid,
  }) {
    return PropertiesCompanion(
      id: id ?? this.id,
      code: code ?? this.code,
      name: name ?? this.name,
      category: category ?? this.category,
      customCategoryId: customCategoryId ?? this.customCategoryId,
      purpose: purpose ?? this.purpose,
      status: status ?? this.status,
      description: description ?? this.description,
      isFavorite: isFavorite ?? this.isFavorite,
      isShortlisted: isShortlisted ?? this.isShortlisted,
      photoCount: photoCount ?? this.photoCount,
      archivedAt: archivedAt ?? this.archivedAt,
      createdAtUtc: createdAtUtc ?? this.createdAtUtc,
      updatedAtUtc: updatedAtUtc ?? this.updatedAtUtc,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (code.present) {
      map['code'] = Variable<String>(code.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (category.present) {
      map['category'] = Variable<String>(category.value);
    }
    if (customCategoryId.present) {
      map['custom_category_id'] = Variable<String>(customCategoryId.value);
    }
    if (purpose.present) {
      map['purpose'] = Variable<String>(purpose.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
    }
    if (description.present) {
      map['description'] = Variable<String>(description.value);
    }
    if (isFavorite.present) {
      map['is_favorite'] = Variable<bool>(isFavorite.value);
    }
    if (isShortlisted.present) {
      map['is_shortlisted'] = Variable<bool>(isShortlisted.value);
    }
    if (photoCount.present) {
      map['photo_count'] = Variable<int>(photoCount.value);
    }
    if (archivedAt.present) {
      map['archived_at'] = Variable<DateTime>(archivedAt.value);
    }
    if (createdAtUtc.present) {
      map['created_at_utc'] = Variable<DateTime>(createdAtUtc.value);
    }
    if (updatedAtUtc.present) {
      map['updated_at_utc'] = Variable<DateTime>(updatedAtUtc.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('PropertiesCompanion(')
          ..write('id: $id, ')
          ..write('code: $code, ')
          ..write('name: $name, ')
          ..write('category: $category, ')
          ..write('customCategoryId: $customCategoryId, ')
          ..write('purpose: $purpose, ')
          ..write('status: $status, ')
          ..write('description: $description, ')
          ..write('isFavorite: $isFavorite, ')
          ..write('isShortlisted: $isShortlisted, ')
          ..write('photoCount: $photoCount, ')
          ..write('archivedAt: $archivedAt, ')
          ..write('createdAtUtc: $createdAtUtc, ')
          ..write('updatedAtUtc: $updatedAtUtc, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $PropertyLocationsTable extends PropertyLocations
    with TableInfo<$PropertyLocationsTable, PropertyLocation> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $PropertyLocationsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _propertyIdMeta = const VerificationMeta(
    'propertyId',
  );
  @override
  late final GeneratedColumn<String> propertyId = GeneratedColumn<String>(
    'property_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'UNIQUE REFERENCES properties (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _stateNameMeta = const VerificationMeta(
    'stateName',
  );
  @override
  late final GeneratedColumn<String> stateName = GeneratedColumn<String>(
    'state_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('Tamil Nadu'),
  );
  static const VerificationMeta _districtMeta = const VerificationMeta(
    'district',
  );
  @override
  late final GeneratedColumn<String> district = GeneratedColumn<String>(
    'district',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _talukMeta = const VerificationMeta('taluk');
  @override
  late final GeneratedColumn<String> taluk = GeneratedColumn<String>(
    'taluk',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _cityMeta = const VerificationMeta('city');
  @override
  late final GeneratedColumn<String> city = GeneratedColumn<String>(
    'city',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _villageMeta = const VerificationMeta(
    'village',
  );
  @override
  late final GeneratedColumn<String> village = GeneratedColumn<String>(
    'village',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _streetAreaMeta = const VerificationMeta(
    'streetArea',
  );
  @override
  late final GeneratedColumn<String> streetArea = GeneratedColumn<String>(
    'street_area',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _pincodeMeta = const VerificationMeta(
    'pincode',
  );
  @override
  late final GeneratedColumn<String> pincode = GeneratedColumn<String>(
    'pincode',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _landmarkMeta = const VerificationMeta(
    'landmark',
  );
  @override
  late final GeneratedColumn<String> landmark = GeneratedColumn<String>(
    'landmark',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _surveyNumberMeta = const VerificationMeta(
    'surveyNumber',
  );
  @override
  late final GeneratedColumn<String> surveyNumber = GeneratedColumn<String>(
    'survey_number',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _gpsCoordinatesMeta = const VerificationMeta(
    'gpsCoordinates',
  );
  @override
  late final GeneratedColumn<String> gpsCoordinates = GeneratedColumn<String>(
    'gps_coordinates',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _latitudeMeta = const VerificationMeta(
    'latitude',
  );
  @override
  late final GeneratedColumn<double> latitude = GeneratedColumn<double>(
    'latitude',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _longitudeMeta = const VerificationMeta(
    'longitude',
  );
  @override
  late final GeneratedColumn<double> longitude = GeneratedColumn<double>(
    'longitude',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _mapLinkMeta = const VerificationMeta(
    'mapLink',
  );
  @override
  late final GeneratedColumn<String> mapLink = GeneratedColumn<String>(
    'map_link',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    propertyId,
    stateName,
    district,
    taluk,
    city,
    village,
    streetArea,
    pincode,
    landmark,
    surveyNumber,
    gpsCoordinates,
    latitude,
    longitude,
    mapLink,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'property_locations';
  @override
  VerificationContext validateIntegrity(
    Insertable<PropertyLocation> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('property_id')) {
      context.handle(
        _propertyIdMeta,
        propertyId.isAcceptableOrUnknown(data['property_id']!, _propertyIdMeta),
      );
    } else if (isInserting) {
      context.missing(_propertyIdMeta);
    }
    if (data.containsKey('state_name')) {
      context.handle(
        _stateNameMeta,
        stateName.isAcceptableOrUnknown(data['state_name']!, _stateNameMeta),
      );
    }
    if (data.containsKey('district')) {
      context.handle(
        _districtMeta,
        district.isAcceptableOrUnknown(data['district']!, _districtMeta),
      );
    }
    if (data.containsKey('taluk')) {
      context.handle(
        _talukMeta,
        taluk.isAcceptableOrUnknown(data['taluk']!, _talukMeta),
      );
    }
    if (data.containsKey('city')) {
      context.handle(
        _cityMeta,
        city.isAcceptableOrUnknown(data['city']!, _cityMeta),
      );
    }
    if (data.containsKey('village')) {
      context.handle(
        _villageMeta,
        village.isAcceptableOrUnknown(data['village']!, _villageMeta),
      );
    }
    if (data.containsKey('street_area')) {
      context.handle(
        _streetAreaMeta,
        streetArea.isAcceptableOrUnknown(data['street_area']!, _streetAreaMeta),
      );
    }
    if (data.containsKey('pincode')) {
      context.handle(
        _pincodeMeta,
        pincode.isAcceptableOrUnknown(data['pincode']!, _pincodeMeta),
      );
    }
    if (data.containsKey('landmark')) {
      context.handle(
        _landmarkMeta,
        landmark.isAcceptableOrUnknown(data['landmark']!, _landmarkMeta),
      );
    }
    if (data.containsKey('survey_number')) {
      context.handle(
        _surveyNumberMeta,
        surveyNumber.isAcceptableOrUnknown(
          data['survey_number']!,
          _surveyNumberMeta,
        ),
      );
    }
    if (data.containsKey('gps_coordinates')) {
      context.handle(
        _gpsCoordinatesMeta,
        gpsCoordinates.isAcceptableOrUnknown(
          data['gps_coordinates']!,
          _gpsCoordinatesMeta,
        ),
      );
    }
    if (data.containsKey('latitude')) {
      context.handle(
        _latitudeMeta,
        latitude.isAcceptableOrUnknown(data['latitude']!, _latitudeMeta),
      );
    }
    if (data.containsKey('longitude')) {
      context.handle(
        _longitudeMeta,
        longitude.isAcceptableOrUnknown(data['longitude']!, _longitudeMeta),
      );
    }
    if (data.containsKey('map_link')) {
      context.handle(
        _mapLinkMeta,
        mapLink.isAcceptableOrUnknown(data['map_link']!, _mapLinkMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  PropertyLocation map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return PropertyLocation(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      propertyId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}property_id'],
      )!,
      stateName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}state_name'],
      )!,
      district: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}district'],
      )!,
      taluk: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}taluk'],
      )!,
      city: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}city'],
      )!,
      village: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}village'],
      )!,
      streetArea: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}street_area'],
      )!,
      pincode: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}pincode'],
      )!,
      landmark: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}landmark'],
      )!,
      surveyNumber: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}survey_number'],
      )!,
      gpsCoordinates: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}gps_coordinates'],
      )!,
      latitude: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}latitude'],
      ),
      longitude: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}longitude'],
      ),
      mapLink: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}map_link'],
      )!,
    );
  }

  @override
  $PropertyLocationsTable createAlias(String alias) {
    return $PropertyLocationsTable(attachedDatabase, alias);
  }
}

class PropertyLocation extends DataClass
    implements Insertable<PropertyLocation> {
  final String id;
  final String propertyId;
  final String stateName;
  final String district;
  final String taluk;
  final String city;
  final String village;
  final String streetArea;
  final String pincode;
  final String landmark;
  final String surveyNumber;
  final String gpsCoordinates;
  final double? latitude;
  final double? longitude;
  final String mapLink;
  const PropertyLocation({
    required this.id,
    required this.propertyId,
    required this.stateName,
    required this.district,
    required this.taluk,
    required this.city,
    required this.village,
    required this.streetArea,
    required this.pincode,
    required this.landmark,
    required this.surveyNumber,
    required this.gpsCoordinates,
    this.latitude,
    this.longitude,
    required this.mapLink,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['property_id'] = Variable<String>(propertyId);
    map['state_name'] = Variable<String>(stateName);
    map['district'] = Variable<String>(district);
    map['taluk'] = Variable<String>(taluk);
    map['city'] = Variable<String>(city);
    map['village'] = Variable<String>(village);
    map['street_area'] = Variable<String>(streetArea);
    map['pincode'] = Variable<String>(pincode);
    map['landmark'] = Variable<String>(landmark);
    map['survey_number'] = Variable<String>(surveyNumber);
    map['gps_coordinates'] = Variable<String>(gpsCoordinates);
    if (!nullToAbsent || latitude != null) {
      map['latitude'] = Variable<double>(latitude);
    }
    if (!nullToAbsent || longitude != null) {
      map['longitude'] = Variable<double>(longitude);
    }
    map['map_link'] = Variable<String>(mapLink);
    return map;
  }

  PropertyLocationsCompanion toCompanion(bool nullToAbsent) {
    return PropertyLocationsCompanion(
      id: Value(id),
      propertyId: Value(propertyId),
      stateName: Value(stateName),
      district: Value(district),
      taluk: Value(taluk),
      city: Value(city),
      village: Value(village),
      streetArea: Value(streetArea),
      pincode: Value(pincode),
      landmark: Value(landmark),
      surveyNumber: Value(surveyNumber),
      gpsCoordinates: Value(gpsCoordinates),
      latitude: latitude == null && nullToAbsent
          ? const Value.absent()
          : Value(latitude),
      longitude: longitude == null && nullToAbsent
          ? const Value.absent()
          : Value(longitude),
      mapLink: Value(mapLink),
    );
  }

  factory PropertyLocation.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return PropertyLocation(
      id: serializer.fromJson<String>(json['id']),
      propertyId: serializer.fromJson<String>(json['propertyId']),
      stateName: serializer.fromJson<String>(json['stateName']),
      district: serializer.fromJson<String>(json['district']),
      taluk: serializer.fromJson<String>(json['taluk']),
      city: serializer.fromJson<String>(json['city']),
      village: serializer.fromJson<String>(json['village']),
      streetArea: serializer.fromJson<String>(json['streetArea']),
      pincode: serializer.fromJson<String>(json['pincode']),
      landmark: serializer.fromJson<String>(json['landmark']),
      surveyNumber: serializer.fromJson<String>(json['surveyNumber']),
      gpsCoordinates: serializer.fromJson<String>(json['gpsCoordinates']),
      latitude: serializer.fromJson<double?>(json['latitude']),
      longitude: serializer.fromJson<double?>(json['longitude']),
      mapLink: serializer.fromJson<String>(json['mapLink']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'propertyId': serializer.toJson<String>(propertyId),
      'stateName': serializer.toJson<String>(stateName),
      'district': serializer.toJson<String>(district),
      'taluk': serializer.toJson<String>(taluk),
      'city': serializer.toJson<String>(city),
      'village': serializer.toJson<String>(village),
      'streetArea': serializer.toJson<String>(streetArea),
      'pincode': serializer.toJson<String>(pincode),
      'landmark': serializer.toJson<String>(landmark),
      'surveyNumber': serializer.toJson<String>(surveyNumber),
      'gpsCoordinates': serializer.toJson<String>(gpsCoordinates),
      'latitude': serializer.toJson<double?>(latitude),
      'longitude': serializer.toJson<double?>(longitude),
      'mapLink': serializer.toJson<String>(mapLink),
    };
  }

  PropertyLocation copyWith({
    String? id,
    String? propertyId,
    String? stateName,
    String? district,
    String? taluk,
    String? city,
    String? village,
    String? streetArea,
    String? pincode,
    String? landmark,
    String? surveyNumber,
    String? gpsCoordinates,
    Value<double?> latitude = const Value.absent(),
    Value<double?> longitude = const Value.absent(),
    String? mapLink,
  }) => PropertyLocation(
    id: id ?? this.id,
    propertyId: propertyId ?? this.propertyId,
    stateName: stateName ?? this.stateName,
    district: district ?? this.district,
    taluk: taluk ?? this.taluk,
    city: city ?? this.city,
    village: village ?? this.village,
    streetArea: streetArea ?? this.streetArea,
    pincode: pincode ?? this.pincode,
    landmark: landmark ?? this.landmark,
    surveyNumber: surveyNumber ?? this.surveyNumber,
    gpsCoordinates: gpsCoordinates ?? this.gpsCoordinates,
    latitude: latitude.present ? latitude.value : this.latitude,
    longitude: longitude.present ? longitude.value : this.longitude,
    mapLink: mapLink ?? this.mapLink,
  );
  PropertyLocation copyWithCompanion(PropertyLocationsCompanion data) {
    return PropertyLocation(
      id: data.id.present ? data.id.value : this.id,
      propertyId: data.propertyId.present
          ? data.propertyId.value
          : this.propertyId,
      stateName: data.stateName.present ? data.stateName.value : this.stateName,
      district: data.district.present ? data.district.value : this.district,
      taluk: data.taluk.present ? data.taluk.value : this.taluk,
      city: data.city.present ? data.city.value : this.city,
      village: data.village.present ? data.village.value : this.village,
      streetArea: data.streetArea.present
          ? data.streetArea.value
          : this.streetArea,
      pincode: data.pincode.present ? data.pincode.value : this.pincode,
      landmark: data.landmark.present ? data.landmark.value : this.landmark,
      surveyNumber: data.surveyNumber.present
          ? data.surveyNumber.value
          : this.surveyNumber,
      gpsCoordinates: data.gpsCoordinates.present
          ? data.gpsCoordinates.value
          : this.gpsCoordinates,
      latitude: data.latitude.present ? data.latitude.value : this.latitude,
      longitude: data.longitude.present ? data.longitude.value : this.longitude,
      mapLink: data.mapLink.present ? data.mapLink.value : this.mapLink,
    );
  }

  @override
  String toString() {
    return (StringBuffer('PropertyLocation(')
          ..write('id: $id, ')
          ..write('propertyId: $propertyId, ')
          ..write('stateName: $stateName, ')
          ..write('district: $district, ')
          ..write('taluk: $taluk, ')
          ..write('city: $city, ')
          ..write('village: $village, ')
          ..write('streetArea: $streetArea, ')
          ..write('pincode: $pincode, ')
          ..write('landmark: $landmark, ')
          ..write('surveyNumber: $surveyNumber, ')
          ..write('gpsCoordinates: $gpsCoordinates, ')
          ..write('latitude: $latitude, ')
          ..write('longitude: $longitude, ')
          ..write('mapLink: $mapLink')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    propertyId,
    stateName,
    district,
    taluk,
    city,
    village,
    streetArea,
    pincode,
    landmark,
    surveyNumber,
    gpsCoordinates,
    latitude,
    longitude,
    mapLink,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is PropertyLocation &&
          other.id == this.id &&
          other.propertyId == this.propertyId &&
          other.stateName == this.stateName &&
          other.district == this.district &&
          other.taluk == this.taluk &&
          other.city == this.city &&
          other.village == this.village &&
          other.streetArea == this.streetArea &&
          other.pincode == this.pincode &&
          other.landmark == this.landmark &&
          other.surveyNumber == this.surveyNumber &&
          other.gpsCoordinates == this.gpsCoordinates &&
          other.latitude == this.latitude &&
          other.longitude == this.longitude &&
          other.mapLink == this.mapLink);
}

class PropertyLocationsCompanion extends UpdateCompanion<PropertyLocation> {
  final Value<String> id;
  final Value<String> propertyId;
  final Value<String> stateName;
  final Value<String> district;
  final Value<String> taluk;
  final Value<String> city;
  final Value<String> village;
  final Value<String> streetArea;
  final Value<String> pincode;
  final Value<String> landmark;
  final Value<String> surveyNumber;
  final Value<String> gpsCoordinates;
  final Value<double?> latitude;
  final Value<double?> longitude;
  final Value<String> mapLink;
  final Value<int> rowid;
  const PropertyLocationsCompanion({
    this.id = const Value.absent(),
    this.propertyId = const Value.absent(),
    this.stateName = const Value.absent(),
    this.district = const Value.absent(),
    this.taluk = const Value.absent(),
    this.city = const Value.absent(),
    this.village = const Value.absent(),
    this.streetArea = const Value.absent(),
    this.pincode = const Value.absent(),
    this.landmark = const Value.absent(),
    this.surveyNumber = const Value.absent(),
    this.gpsCoordinates = const Value.absent(),
    this.latitude = const Value.absent(),
    this.longitude = const Value.absent(),
    this.mapLink = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  PropertyLocationsCompanion.insert({
    required String id,
    required String propertyId,
    this.stateName = const Value.absent(),
    this.district = const Value.absent(),
    this.taluk = const Value.absent(),
    this.city = const Value.absent(),
    this.village = const Value.absent(),
    this.streetArea = const Value.absent(),
    this.pincode = const Value.absent(),
    this.landmark = const Value.absent(),
    this.surveyNumber = const Value.absent(),
    this.gpsCoordinates = const Value.absent(),
    this.latitude = const Value.absent(),
    this.longitude = const Value.absent(),
    this.mapLink = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       propertyId = Value(propertyId);
  static Insertable<PropertyLocation> custom({
    Expression<String>? id,
    Expression<String>? propertyId,
    Expression<String>? stateName,
    Expression<String>? district,
    Expression<String>? taluk,
    Expression<String>? city,
    Expression<String>? village,
    Expression<String>? streetArea,
    Expression<String>? pincode,
    Expression<String>? landmark,
    Expression<String>? surveyNumber,
    Expression<String>? gpsCoordinates,
    Expression<double>? latitude,
    Expression<double>? longitude,
    Expression<String>? mapLink,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (propertyId != null) 'property_id': propertyId,
      if (stateName != null) 'state_name': stateName,
      if (district != null) 'district': district,
      if (taluk != null) 'taluk': taluk,
      if (city != null) 'city': city,
      if (village != null) 'village': village,
      if (streetArea != null) 'street_area': streetArea,
      if (pincode != null) 'pincode': pincode,
      if (landmark != null) 'landmark': landmark,
      if (surveyNumber != null) 'survey_number': surveyNumber,
      if (gpsCoordinates != null) 'gps_coordinates': gpsCoordinates,
      if (latitude != null) 'latitude': latitude,
      if (longitude != null) 'longitude': longitude,
      if (mapLink != null) 'map_link': mapLink,
      if (rowid != null) 'rowid': rowid,
    });
  }

  PropertyLocationsCompanion copyWith({
    Value<String>? id,
    Value<String>? propertyId,
    Value<String>? stateName,
    Value<String>? district,
    Value<String>? taluk,
    Value<String>? city,
    Value<String>? village,
    Value<String>? streetArea,
    Value<String>? pincode,
    Value<String>? landmark,
    Value<String>? surveyNumber,
    Value<String>? gpsCoordinates,
    Value<double?>? latitude,
    Value<double?>? longitude,
    Value<String>? mapLink,
    Value<int>? rowid,
  }) {
    return PropertyLocationsCompanion(
      id: id ?? this.id,
      propertyId: propertyId ?? this.propertyId,
      stateName: stateName ?? this.stateName,
      district: district ?? this.district,
      taluk: taluk ?? this.taluk,
      city: city ?? this.city,
      village: village ?? this.village,
      streetArea: streetArea ?? this.streetArea,
      pincode: pincode ?? this.pincode,
      landmark: landmark ?? this.landmark,
      surveyNumber: surveyNumber ?? this.surveyNumber,
      gpsCoordinates: gpsCoordinates ?? this.gpsCoordinates,
      latitude: latitude ?? this.latitude,
      longitude: longitude ?? this.longitude,
      mapLink: mapLink ?? this.mapLink,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (propertyId.present) {
      map['property_id'] = Variable<String>(propertyId.value);
    }
    if (stateName.present) {
      map['state_name'] = Variable<String>(stateName.value);
    }
    if (district.present) {
      map['district'] = Variable<String>(district.value);
    }
    if (taluk.present) {
      map['taluk'] = Variable<String>(taluk.value);
    }
    if (city.present) {
      map['city'] = Variable<String>(city.value);
    }
    if (village.present) {
      map['village'] = Variable<String>(village.value);
    }
    if (streetArea.present) {
      map['street_area'] = Variable<String>(streetArea.value);
    }
    if (pincode.present) {
      map['pincode'] = Variable<String>(pincode.value);
    }
    if (landmark.present) {
      map['landmark'] = Variable<String>(landmark.value);
    }
    if (surveyNumber.present) {
      map['survey_number'] = Variable<String>(surveyNumber.value);
    }
    if (gpsCoordinates.present) {
      map['gps_coordinates'] = Variable<String>(gpsCoordinates.value);
    }
    if (latitude.present) {
      map['latitude'] = Variable<double>(latitude.value);
    }
    if (longitude.present) {
      map['longitude'] = Variable<double>(longitude.value);
    }
    if (mapLink.present) {
      map['map_link'] = Variable<String>(mapLink.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('PropertyLocationsCompanion(')
          ..write('id: $id, ')
          ..write('propertyId: $propertyId, ')
          ..write('stateName: $stateName, ')
          ..write('district: $district, ')
          ..write('taluk: $taluk, ')
          ..write('city: $city, ')
          ..write('village: $village, ')
          ..write('streetArea: $streetArea, ')
          ..write('pincode: $pincode, ')
          ..write('landmark: $landmark, ')
          ..write('surveyNumber: $surveyNumber, ')
          ..write('gpsCoordinates: $gpsCoordinates, ')
          ..write('latitude: $latitude, ')
          ..write('longitude: $longitude, ')
          ..write('mapLink: $mapLink, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $PropertyMeasurementsTable extends PropertyMeasurements
    with TableInfo<$PropertyMeasurementsTable, PropertyMeasurement> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $PropertyMeasurementsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _propertyIdMeta = const VerificationMeta(
    'propertyId',
  );
  @override
  late final GeneratedColumn<String> propertyId = GeneratedColumn<String>(
    'property_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'UNIQUE REFERENCES properties (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _primaryUnitMeta = const VerificationMeta(
    'primaryUnit',
  );
  @override
  late final GeneratedColumn<String> primaryUnit = GeneratedColumn<String>(
    'primary_unit',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _areaSqFtX100Meta = const VerificationMeta(
    'areaSqFtX100',
  );
  @override
  late final GeneratedColumn<int> areaSqFtX100 = GeneratedColumn<int>(
    'area_sq_ft_x100',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _builtUpSqFtX100Meta = const VerificationMeta(
    'builtUpSqFtX100',
  );
  @override
  late final GeneratedColumn<int> builtUpSqFtX100 = GeneratedColumn<int>(
    'built_up_sq_ft_x100',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _carpetSqFtX100Meta = const VerificationMeta(
    'carpetSqFtX100',
  );
  @override
  late final GeneratedColumn<int> carpetSqFtX100 = GeneratedColumn<int>(
    'carpet_sq_ft_x100',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _udsSqFtX100Meta = const VerificationMeta(
    'udsSqFtX100',
  );
  @override
  late final GeneratedColumn<int> udsSqFtX100 = GeneratedColumn<int>(
    'uds_sq_ft_x100',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _landAreaCentsMeta = const VerificationMeta(
    'landAreaCents',
  );
  @override
  late final GeneratedColumn<double> landAreaCents = GeneratedColumn<double>(
    'land_area_cents',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _frontageFtMeta = const VerificationMeta(
    'frontageFt',
  );
  @override
  late final GeneratedColumn<double> frontageFt = GeneratedColumn<double>(
    'frontage_ft',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _dimensionsMeta = const VerificationMeta(
    'dimensions',
  );
  @override
  late final GeneratedColumn<String> dimensions = GeneratedColumn<String>(
    'dimensions',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _facingMeta = const VerificationMeta('facing');
  @override
  late final GeneratedColumn<String> facing = GeneratedColumn<String>(
    'facing',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _roadWidthFtMeta = const VerificationMeta(
    'roadWidthFt',
  );
  @override
  late final GeneratedColumn<String> roadWidthFt = GeneratedColumn<String>(
    'road_width_ft',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _roadAccessMeta = const VerificationMeta(
    'roadAccess',
  );
  @override
  late final GeneratedColumn<String> roadAccess = GeneratedColumn<String>(
    'road_access',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _landShapeMeta = const VerificationMeta(
    'landShape',
  );
  @override
  late final GeneratedColumn<String> landShape = GeneratedColumn<String>(
    'land_shape',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _bedroomsMeta = const VerificationMeta(
    'bedrooms',
  );
  @override
  late final GeneratedColumn<String> bedrooms = GeneratedColumn<String>(
    'bedrooms',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _bathroomsMeta = const VerificationMeta(
    'bathrooms',
  );
  @override
  late final GeneratedColumn<String> bathrooms = GeneratedColumn<String>(
    'bathrooms',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _bhkMeta = const VerificationMeta('bhk');
  @override
  late final GeneratedColumn<String> bhk = GeneratedColumn<String>(
    'bhk',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _floorsMeta = const VerificationMeta('floors');
  @override
  late final GeneratedColumn<String> floors = GeneratedColumn<String>(
    'floors',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _floorNumberMeta = const VerificationMeta(
    'floorNumber',
  );
  @override
  late final GeneratedColumn<String> floorNumber = GeneratedColumn<String>(
    'floor_number',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _totalFloorsMeta = const VerificationMeta(
    'totalFloors',
  );
  @override
  late final GeneratedColumn<String> totalFloors = GeneratedColumn<String>(
    'total_floors',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _buildingAgeYearsMeta = const VerificationMeta(
    'buildingAgeYears',
  );
  @override
  late final GeneratedColumn<String> buildingAgeYears = GeneratedColumn<String>(
    'building_age_years',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _parkingMeta = const VerificationMeta(
    'parking',
  );
  @override
  late final GeneratedColumn<String> parking = GeneratedColumn<String>(
    'parking',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _furnishingMeta = const VerificationMeta(
    'furnishing',
  );
  @override
  late final GeneratedColumn<String> furnishing = GeneratedColumn<String>(
    'furnishing',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _preferredTenantMeta = const VerificationMeta(
    'preferredTenant',
  );
  @override
  late final GeneratedColumn<String> preferredTenant = GeneratedColumn<String>(
    'preferred_tenant',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _commercialTypeMeta = const VerificationMeta(
    'commercialType',
  );
  @override
  late final GeneratedColumn<String> commercialType = GeneratedColumn<String>(
    'commercial_type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _projectNameMeta = const VerificationMeta(
    'projectName',
  );
  @override
  late final GeneratedColumn<String> projectName = GeneratedColumn<String>(
    'project_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _plotNumberMeta = const VerificationMeta(
    'plotNumber',
  );
  @override
  late final GeneratedColumn<String> plotNumber = GeneratedColumn<String>(
    'plot_number',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _layoutNameMeta = const VerificationMeta(
    'layoutName',
  );
  @override
  late final GeneratedColumn<String> layoutName = GeneratedColumn<String>(
    'layout_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _flatNumberMeta = const VerificationMeta(
    'flatNumber',
  );
  @override
  late final GeneratedColumn<String> flatNumber = GeneratedColumn<String>(
    'flat_number',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _builderNameMeta = const VerificationMeta(
    'builderName',
  );
  @override
  late final GeneratedColumn<String> builderName = GeneratedColumn<String>(
    'builder_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _reraNumberMeta = const VerificationMeta(
    'reraNumber',
  );
  @override
  late final GeneratedColumn<String> reraNumber = GeneratedColumn<String>(
    'rera_number',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _leaseDurationMeta = const VerificationMeta(
    'leaseDuration',
  );
  @override
  late final GeneratedColumn<String> leaseDuration = GeneratedColumn<String>(
    'lease_duration',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    propertyId,
    primaryUnit,
    areaSqFtX100,
    builtUpSqFtX100,
    carpetSqFtX100,
    udsSqFtX100,
    landAreaCents,
    frontageFt,
    dimensions,
    facing,
    roadWidthFt,
    roadAccess,
    landShape,
    bedrooms,
    bathrooms,
    bhk,
    floors,
    floorNumber,
    totalFloors,
    buildingAgeYears,
    parking,
    furnishing,
    preferredTenant,
    commercialType,
    projectName,
    plotNumber,
    layoutName,
    flatNumber,
    builderName,
    reraNumber,
    leaseDuration,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'property_measurements';
  @override
  VerificationContext validateIntegrity(
    Insertable<PropertyMeasurement> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('property_id')) {
      context.handle(
        _propertyIdMeta,
        propertyId.isAcceptableOrUnknown(data['property_id']!, _propertyIdMeta),
      );
    } else if (isInserting) {
      context.missing(_propertyIdMeta);
    }
    if (data.containsKey('primary_unit')) {
      context.handle(
        _primaryUnitMeta,
        primaryUnit.isAcceptableOrUnknown(
          data['primary_unit']!,
          _primaryUnitMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_primaryUnitMeta);
    }
    if (data.containsKey('area_sq_ft_x100')) {
      context.handle(
        _areaSqFtX100Meta,
        areaSqFtX100.isAcceptableOrUnknown(
          data['area_sq_ft_x100']!,
          _areaSqFtX100Meta,
        ),
      );
    }
    if (data.containsKey('built_up_sq_ft_x100')) {
      context.handle(
        _builtUpSqFtX100Meta,
        builtUpSqFtX100.isAcceptableOrUnknown(
          data['built_up_sq_ft_x100']!,
          _builtUpSqFtX100Meta,
        ),
      );
    }
    if (data.containsKey('carpet_sq_ft_x100')) {
      context.handle(
        _carpetSqFtX100Meta,
        carpetSqFtX100.isAcceptableOrUnknown(
          data['carpet_sq_ft_x100']!,
          _carpetSqFtX100Meta,
        ),
      );
    }
    if (data.containsKey('uds_sq_ft_x100')) {
      context.handle(
        _udsSqFtX100Meta,
        udsSqFtX100.isAcceptableOrUnknown(
          data['uds_sq_ft_x100']!,
          _udsSqFtX100Meta,
        ),
      );
    }
    if (data.containsKey('land_area_cents')) {
      context.handle(
        _landAreaCentsMeta,
        landAreaCents.isAcceptableOrUnknown(
          data['land_area_cents']!,
          _landAreaCentsMeta,
        ),
      );
    }
    if (data.containsKey('frontage_ft')) {
      context.handle(
        _frontageFtMeta,
        frontageFt.isAcceptableOrUnknown(data['frontage_ft']!, _frontageFtMeta),
      );
    }
    if (data.containsKey('dimensions')) {
      context.handle(
        _dimensionsMeta,
        dimensions.isAcceptableOrUnknown(data['dimensions']!, _dimensionsMeta),
      );
    }
    if (data.containsKey('facing')) {
      context.handle(
        _facingMeta,
        facing.isAcceptableOrUnknown(data['facing']!, _facingMeta),
      );
    }
    if (data.containsKey('road_width_ft')) {
      context.handle(
        _roadWidthFtMeta,
        roadWidthFt.isAcceptableOrUnknown(
          data['road_width_ft']!,
          _roadWidthFtMeta,
        ),
      );
    }
    if (data.containsKey('road_access')) {
      context.handle(
        _roadAccessMeta,
        roadAccess.isAcceptableOrUnknown(data['road_access']!, _roadAccessMeta),
      );
    }
    if (data.containsKey('land_shape')) {
      context.handle(
        _landShapeMeta,
        landShape.isAcceptableOrUnknown(data['land_shape']!, _landShapeMeta),
      );
    }
    if (data.containsKey('bedrooms')) {
      context.handle(
        _bedroomsMeta,
        bedrooms.isAcceptableOrUnknown(data['bedrooms']!, _bedroomsMeta),
      );
    }
    if (data.containsKey('bathrooms')) {
      context.handle(
        _bathroomsMeta,
        bathrooms.isAcceptableOrUnknown(data['bathrooms']!, _bathroomsMeta),
      );
    }
    if (data.containsKey('bhk')) {
      context.handle(
        _bhkMeta,
        bhk.isAcceptableOrUnknown(data['bhk']!, _bhkMeta),
      );
    }
    if (data.containsKey('floors')) {
      context.handle(
        _floorsMeta,
        floors.isAcceptableOrUnknown(data['floors']!, _floorsMeta),
      );
    }
    if (data.containsKey('floor_number')) {
      context.handle(
        _floorNumberMeta,
        floorNumber.isAcceptableOrUnknown(
          data['floor_number']!,
          _floorNumberMeta,
        ),
      );
    }
    if (data.containsKey('total_floors')) {
      context.handle(
        _totalFloorsMeta,
        totalFloors.isAcceptableOrUnknown(
          data['total_floors']!,
          _totalFloorsMeta,
        ),
      );
    }
    if (data.containsKey('building_age_years')) {
      context.handle(
        _buildingAgeYearsMeta,
        buildingAgeYears.isAcceptableOrUnknown(
          data['building_age_years']!,
          _buildingAgeYearsMeta,
        ),
      );
    }
    if (data.containsKey('parking')) {
      context.handle(
        _parkingMeta,
        parking.isAcceptableOrUnknown(data['parking']!, _parkingMeta),
      );
    }
    if (data.containsKey('furnishing')) {
      context.handle(
        _furnishingMeta,
        furnishing.isAcceptableOrUnknown(data['furnishing']!, _furnishingMeta),
      );
    }
    if (data.containsKey('preferred_tenant')) {
      context.handle(
        _preferredTenantMeta,
        preferredTenant.isAcceptableOrUnknown(
          data['preferred_tenant']!,
          _preferredTenantMeta,
        ),
      );
    }
    if (data.containsKey('commercial_type')) {
      context.handle(
        _commercialTypeMeta,
        commercialType.isAcceptableOrUnknown(
          data['commercial_type']!,
          _commercialTypeMeta,
        ),
      );
    }
    if (data.containsKey('project_name')) {
      context.handle(
        _projectNameMeta,
        projectName.isAcceptableOrUnknown(
          data['project_name']!,
          _projectNameMeta,
        ),
      );
    }
    if (data.containsKey('plot_number')) {
      context.handle(
        _plotNumberMeta,
        plotNumber.isAcceptableOrUnknown(data['plot_number']!, _plotNumberMeta),
      );
    }
    if (data.containsKey('layout_name')) {
      context.handle(
        _layoutNameMeta,
        layoutName.isAcceptableOrUnknown(data['layout_name']!, _layoutNameMeta),
      );
    }
    if (data.containsKey('flat_number')) {
      context.handle(
        _flatNumberMeta,
        flatNumber.isAcceptableOrUnknown(data['flat_number']!, _flatNumberMeta),
      );
    }
    if (data.containsKey('builder_name')) {
      context.handle(
        _builderNameMeta,
        builderName.isAcceptableOrUnknown(
          data['builder_name']!,
          _builderNameMeta,
        ),
      );
    }
    if (data.containsKey('rera_number')) {
      context.handle(
        _reraNumberMeta,
        reraNumber.isAcceptableOrUnknown(data['rera_number']!, _reraNumberMeta),
      );
    }
    if (data.containsKey('lease_duration')) {
      context.handle(
        _leaseDurationMeta,
        leaseDuration.isAcceptableOrUnknown(
          data['lease_duration']!,
          _leaseDurationMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  PropertyMeasurement map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return PropertyMeasurement(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      propertyId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}property_id'],
      )!,
      primaryUnit: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}primary_unit'],
      )!,
      areaSqFtX100: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}area_sq_ft_x100'],
      )!,
      builtUpSqFtX100: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}built_up_sq_ft_x100'],
      ),
      carpetSqFtX100: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}carpet_sq_ft_x100'],
      ),
      udsSqFtX100: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}uds_sq_ft_x100'],
      ),
      landAreaCents: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}land_area_cents'],
      )!,
      frontageFt: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}frontage_ft'],
      ),
      dimensions: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}dimensions'],
      )!,
      facing: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}facing'],
      ),
      roadWidthFt: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}road_width_ft'],
      )!,
      roadAccess: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}road_access'],
      )!,
      landShape: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}land_shape'],
      )!,
      bedrooms: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}bedrooms'],
      )!,
      bathrooms: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}bathrooms'],
      )!,
      bhk: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}bhk'],
      )!,
      floors: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}floors'],
      )!,
      floorNumber: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}floor_number'],
      )!,
      totalFloors: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}total_floors'],
      )!,
      buildingAgeYears: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}building_age_years'],
      )!,
      parking: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}parking'],
      )!,
      furnishing: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}furnishing'],
      )!,
      preferredTenant: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}preferred_tenant'],
      )!,
      commercialType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}commercial_type'],
      )!,
      projectName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}project_name'],
      )!,
      plotNumber: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}plot_number'],
      )!,
      layoutName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}layout_name'],
      )!,
      flatNumber: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}flat_number'],
      )!,
      builderName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}builder_name'],
      )!,
      reraNumber: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}rera_number'],
      )!,
      leaseDuration: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}lease_duration'],
      )!,
    );
  }

  @override
  $PropertyMeasurementsTable createAlias(String alias) {
    return $PropertyMeasurementsTable(attachedDatabase, alias);
  }
}

class PropertyMeasurement extends DataClass
    implements Insertable<PropertyMeasurement> {
  final String id;
  final String propertyId;
  final String primaryUnit;
  final int areaSqFtX100;
  final int? builtUpSqFtX100;
  final int? carpetSqFtX100;
  final int? udsSqFtX100;
  final double landAreaCents;
  final double? frontageFt;
  final String dimensions;
  final String? facing;
  final String roadWidthFt;
  final String roadAccess;
  final String landShape;
  final String bedrooms;
  final String bathrooms;
  final String bhk;
  final String floors;
  final String floorNumber;
  final String totalFloors;
  final String buildingAgeYears;
  final String parking;
  final String furnishing;
  final String preferredTenant;
  final String commercialType;
  final String projectName;
  final String plotNumber;
  final String layoutName;
  final String flatNumber;
  final String builderName;
  final String reraNumber;
  final String leaseDuration;
  const PropertyMeasurement({
    required this.id,
    required this.propertyId,
    required this.primaryUnit,
    required this.areaSqFtX100,
    this.builtUpSqFtX100,
    this.carpetSqFtX100,
    this.udsSqFtX100,
    required this.landAreaCents,
    this.frontageFt,
    required this.dimensions,
    this.facing,
    required this.roadWidthFt,
    required this.roadAccess,
    required this.landShape,
    required this.bedrooms,
    required this.bathrooms,
    required this.bhk,
    required this.floors,
    required this.floorNumber,
    required this.totalFloors,
    required this.buildingAgeYears,
    required this.parking,
    required this.furnishing,
    required this.preferredTenant,
    required this.commercialType,
    required this.projectName,
    required this.plotNumber,
    required this.layoutName,
    required this.flatNumber,
    required this.builderName,
    required this.reraNumber,
    required this.leaseDuration,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['property_id'] = Variable<String>(propertyId);
    map['primary_unit'] = Variable<String>(primaryUnit);
    map['area_sq_ft_x100'] = Variable<int>(areaSqFtX100);
    if (!nullToAbsent || builtUpSqFtX100 != null) {
      map['built_up_sq_ft_x100'] = Variable<int>(builtUpSqFtX100);
    }
    if (!nullToAbsent || carpetSqFtX100 != null) {
      map['carpet_sq_ft_x100'] = Variable<int>(carpetSqFtX100);
    }
    if (!nullToAbsent || udsSqFtX100 != null) {
      map['uds_sq_ft_x100'] = Variable<int>(udsSqFtX100);
    }
    map['land_area_cents'] = Variable<double>(landAreaCents);
    if (!nullToAbsent || frontageFt != null) {
      map['frontage_ft'] = Variable<double>(frontageFt);
    }
    map['dimensions'] = Variable<String>(dimensions);
    if (!nullToAbsent || facing != null) {
      map['facing'] = Variable<String>(facing);
    }
    map['road_width_ft'] = Variable<String>(roadWidthFt);
    map['road_access'] = Variable<String>(roadAccess);
    map['land_shape'] = Variable<String>(landShape);
    map['bedrooms'] = Variable<String>(bedrooms);
    map['bathrooms'] = Variable<String>(bathrooms);
    map['bhk'] = Variable<String>(bhk);
    map['floors'] = Variable<String>(floors);
    map['floor_number'] = Variable<String>(floorNumber);
    map['total_floors'] = Variable<String>(totalFloors);
    map['building_age_years'] = Variable<String>(buildingAgeYears);
    map['parking'] = Variable<String>(parking);
    map['furnishing'] = Variable<String>(furnishing);
    map['preferred_tenant'] = Variable<String>(preferredTenant);
    map['commercial_type'] = Variable<String>(commercialType);
    map['project_name'] = Variable<String>(projectName);
    map['plot_number'] = Variable<String>(plotNumber);
    map['layout_name'] = Variable<String>(layoutName);
    map['flat_number'] = Variable<String>(flatNumber);
    map['builder_name'] = Variable<String>(builderName);
    map['rera_number'] = Variable<String>(reraNumber);
    map['lease_duration'] = Variable<String>(leaseDuration);
    return map;
  }

  PropertyMeasurementsCompanion toCompanion(bool nullToAbsent) {
    return PropertyMeasurementsCompanion(
      id: Value(id),
      propertyId: Value(propertyId),
      primaryUnit: Value(primaryUnit),
      areaSqFtX100: Value(areaSqFtX100),
      builtUpSqFtX100: builtUpSqFtX100 == null && nullToAbsent
          ? const Value.absent()
          : Value(builtUpSqFtX100),
      carpetSqFtX100: carpetSqFtX100 == null && nullToAbsent
          ? const Value.absent()
          : Value(carpetSqFtX100),
      udsSqFtX100: udsSqFtX100 == null && nullToAbsent
          ? const Value.absent()
          : Value(udsSqFtX100),
      landAreaCents: Value(landAreaCents),
      frontageFt: frontageFt == null && nullToAbsent
          ? const Value.absent()
          : Value(frontageFt),
      dimensions: Value(dimensions),
      facing: facing == null && nullToAbsent
          ? const Value.absent()
          : Value(facing),
      roadWidthFt: Value(roadWidthFt),
      roadAccess: Value(roadAccess),
      landShape: Value(landShape),
      bedrooms: Value(bedrooms),
      bathrooms: Value(bathrooms),
      bhk: Value(bhk),
      floors: Value(floors),
      floorNumber: Value(floorNumber),
      totalFloors: Value(totalFloors),
      buildingAgeYears: Value(buildingAgeYears),
      parking: Value(parking),
      furnishing: Value(furnishing),
      preferredTenant: Value(preferredTenant),
      commercialType: Value(commercialType),
      projectName: Value(projectName),
      plotNumber: Value(plotNumber),
      layoutName: Value(layoutName),
      flatNumber: Value(flatNumber),
      builderName: Value(builderName),
      reraNumber: Value(reraNumber),
      leaseDuration: Value(leaseDuration),
    );
  }

  factory PropertyMeasurement.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return PropertyMeasurement(
      id: serializer.fromJson<String>(json['id']),
      propertyId: serializer.fromJson<String>(json['propertyId']),
      primaryUnit: serializer.fromJson<String>(json['primaryUnit']),
      areaSqFtX100: serializer.fromJson<int>(json['areaSqFtX100']),
      builtUpSqFtX100: serializer.fromJson<int?>(json['builtUpSqFtX100']),
      carpetSqFtX100: serializer.fromJson<int?>(json['carpetSqFtX100']),
      udsSqFtX100: serializer.fromJson<int?>(json['udsSqFtX100']),
      landAreaCents: serializer.fromJson<double>(json['landAreaCents']),
      frontageFt: serializer.fromJson<double?>(json['frontageFt']),
      dimensions: serializer.fromJson<String>(json['dimensions']),
      facing: serializer.fromJson<String?>(json['facing']),
      roadWidthFt: serializer.fromJson<String>(json['roadWidthFt']),
      roadAccess: serializer.fromJson<String>(json['roadAccess']),
      landShape: serializer.fromJson<String>(json['landShape']),
      bedrooms: serializer.fromJson<String>(json['bedrooms']),
      bathrooms: serializer.fromJson<String>(json['bathrooms']),
      bhk: serializer.fromJson<String>(json['bhk']),
      floors: serializer.fromJson<String>(json['floors']),
      floorNumber: serializer.fromJson<String>(json['floorNumber']),
      totalFloors: serializer.fromJson<String>(json['totalFloors']),
      buildingAgeYears: serializer.fromJson<String>(json['buildingAgeYears']),
      parking: serializer.fromJson<String>(json['parking']),
      furnishing: serializer.fromJson<String>(json['furnishing']),
      preferredTenant: serializer.fromJson<String>(json['preferredTenant']),
      commercialType: serializer.fromJson<String>(json['commercialType']),
      projectName: serializer.fromJson<String>(json['projectName']),
      plotNumber: serializer.fromJson<String>(json['plotNumber']),
      layoutName: serializer.fromJson<String>(json['layoutName']),
      flatNumber: serializer.fromJson<String>(json['flatNumber']),
      builderName: serializer.fromJson<String>(json['builderName']),
      reraNumber: serializer.fromJson<String>(json['reraNumber']),
      leaseDuration: serializer.fromJson<String>(json['leaseDuration']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'propertyId': serializer.toJson<String>(propertyId),
      'primaryUnit': serializer.toJson<String>(primaryUnit),
      'areaSqFtX100': serializer.toJson<int>(areaSqFtX100),
      'builtUpSqFtX100': serializer.toJson<int?>(builtUpSqFtX100),
      'carpetSqFtX100': serializer.toJson<int?>(carpetSqFtX100),
      'udsSqFtX100': serializer.toJson<int?>(udsSqFtX100),
      'landAreaCents': serializer.toJson<double>(landAreaCents),
      'frontageFt': serializer.toJson<double?>(frontageFt),
      'dimensions': serializer.toJson<String>(dimensions),
      'facing': serializer.toJson<String?>(facing),
      'roadWidthFt': serializer.toJson<String>(roadWidthFt),
      'roadAccess': serializer.toJson<String>(roadAccess),
      'landShape': serializer.toJson<String>(landShape),
      'bedrooms': serializer.toJson<String>(bedrooms),
      'bathrooms': serializer.toJson<String>(bathrooms),
      'bhk': serializer.toJson<String>(bhk),
      'floors': serializer.toJson<String>(floors),
      'floorNumber': serializer.toJson<String>(floorNumber),
      'totalFloors': serializer.toJson<String>(totalFloors),
      'buildingAgeYears': serializer.toJson<String>(buildingAgeYears),
      'parking': serializer.toJson<String>(parking),
      'furnishing': serializer.toJson<String>(furnishing),
      'preferredTenant': serializer.toJson<String>(preferredTenant),
      'commercialType': serializer.toJson<String>(commercialType),
      'projectName': serializer.toJson<String>(projectName),
      'plotNumber': serializer.toJson<String>(plotNumber),
      'layoutName': serializer.toJson<String>(layoutName),
      'flatNumber': serializer.toJson<String>(flatNumber),
      'builderName': serializer.toJson<String>(builderName),
      'reraNumber': serializer.toJson<String>(reraNumber),
      'leaseDuration': serializer.toJson<String>(leaseDuration),
    };
  }

  PropertyMeasurement copyWith({
    String? id,
    String? propertyId,
    String? primaryUnit,
    int? areaSqFtX100,
    Value<int?> builtUpSqFtX100 = const Value.absent(),
    Value<int?> carpetSqFtX100 = const Value.absent(),
    Value<int?> udsSqFtX100 = const Value.absent(),
    double? landAreaCents,
    Value<double?> frontageFt = const Value.absent(),
    String? dimensions,
    Value<String?> facing = const Value.absent(),
    String? roadWidthFt,
    String? roadAccess,
    String? landShape,
    String? bedrooms,
    String? bathrooms,
    String? bhk,
    String? floors,
    String? floorNumber,
    String? totalFloors,
    String? buildingAgeYears,
    String? parking,
    String? furnishing,
    String? preferredTenant,
    String? commercialType,
    String? projectName,
    String? plotNumber,
    String? layoutName,
    String? flatNumber,
    String? builderName,
    String? reraNumber,
    String? leaseDuration,
  }) => PropertyMeasurement(
    id: id ?? this.id,
    propertyId: propertyId ?? this.propertyId,
    primaryUnit: primaryUnit ?? this.primaryUnit,
    areaSqFtX100: areaSqFtX100 ?? this.areaSqFtX100,
    builtUpSqFtX100: builtUpSqFtX100.present
        ? builtUpSqFtX100.value
        : this.builtUpSqFtX100,
    carpetSqFtX100: carpetSqFtX100.present
        ? carpetSqFtX100.value
        : this.carpetSqFtX100,
    udsSqFtX100: udsSqFtX100.present ? udsSqFtX100.value : this.udsSqFtX100,
    landAreaCents: landAreaCents ?? this.landAreaCents,
    frontageFt: frontageFt.present ? frontageFt.value : this.frontageFt,
    dimensions: dimensions ?? this.dimensions,
    facing: facing.present ? facing.value : this.facing,
    roadWidthFt: roadWidthFt ?? this.roadWidthFt,
    roadAccess: roadAccess ?? this.roadAccess,
    landShape: landShape ?? this.landShape,
    bedrooms: bedrooms ?? this.bedrooms,
    bathrooms: bathrooms ?? this.bathrooms,
    bhk: bhk ?? this.bhk,
    floors: floors ?? this.floors,
    floorNumber: floorNumber ?? this.floorNumber,
    totalFloors: totalFloors ?? this.totalFloors,
    buildingAgeYears: buildingAgeYears ?? this.buildingAgeYears,
    parking: parking ?? this.parking,
    furnishing: furnishing ?? this.furnishing,
    preferredTenant: preferredTenant ?? this.preferredTenant,
    commercialType: commercialType ?? this.commercialType,
    projectName: projectName ?? this.projectName,
    plotNumber: plotNumber ?? this.plotNumber,
    layoutName: layoutName ?? this.layoutName,
    flatNumber: flatNumber ?? this.flatNumber,
    builderName: builderName ?? this.builderName,
    reraNumber: reraNumber ?? this.reraNumber,
    leaseDuration: leaseDuration ?? this.leaseDuration,
  );
  PropertyMeasurement copyWithCompanion(PropertyMeasurementsCompanion data) {
    return PropertyMeasurement(
      id: data.id.present ? data.id.value : this.id,
      propertyId: data.propertyId.present
          ? data.propertyId.value
          : this.propertyId,
      primaryUnit: data.primaryUnit.present
          ? data.primaryUnit.value
          : this.primaryUnit,
      areaSqFtX100: data.areaSqFtX100.present
          ? data.areaSqFtX100.value
          : this.areaSqFtX100,
      builtUpSqFtX100: data.builtUpSqFtX100.present
          ? data.builtUpSqFtX100.value
          : this.builtUpSqFtX100,
      carpetSqFtX100: data.carpetSqFtX100.present
          ? data.carpetSqFtX100.value
          : this.carpetSqFtX100,
      udsSqFtX100: data.udsSqFtX100.present
          ? data.udsSqFtX100.value
          : this.udsSqFtX100,
      landAreaCents: data.landAreaCents.present
          ? data.landAreaCents.value
          : this.landAreaCents,
      frontageFt: data.frontageFt.present
          ? data.frontageFt.value
          : this.frontageFt,
      dimensions: data.dimensions.present
          ? data.dimensions.value
          : this.dimensions,
      facing: data.facing.present ? data.facing.value : this.facing,
      roadWidthFt: data.roadWidthFt.present
          ? data.roadWidthFt.value
          : this.roadWidthFt,
      roadAccess: data.roadAccess.present
          ? data.roadAccess.value
          : this.roadAccess,
      landShape: data.landShape.present ? data.landShape.value : this.landShape,
      bedrooms: data.bedrooms.present ? data.bedrooms.value : this.bedrooms,
      bathrooms: data.bathrooms.present ? data.bathrooms.value : this.bathrooms,
      bhk: data.bhk.present ? data.bhk.value : this.bhk,
      floors: data.floors.present ? data.floors.value : this.floors,
      floorNumber: data.floorNumber.present
          ? data.floorNumber.value
          : this.floorNumber,
      totalFloors: data.totalFloors.present
          ? data.totalFloors.value
          : this.totalFloors,
      buildingAgeYears: data.buildingAgeYears.present
          ? data.buildingAgeYears.value
          : this.buildingAgeYears,
      parking: data.parking.present ? data.parking.value : this.parking,
      furnishing: data.furnishing.present
          ? data.furnishing.value
          : this.furnishing,
      preferredTenant: data.preferredTenant.present
          ? data.preferredTenant.value
          : this.preferredTenant,
      commercialType: data.commercialType.present
          ? data.commercialType.value
          : this.commercialType,
      projectName: data.projectName.present
          ? data.projectName.value
          : this.projectName,
      plotNumber: data.plotNumber.present
          ? data.plotNumber.value
          : this.plotNumber,
      layoutName: data.layoutName.present
          ? data.layoutName.value
          : this.layoutName,
      flatNumber: data.flatNumber.present
          ? data.flatNumber.value
          : this.flatNumber,
      builderName: data.builderName.present
          ? data.builderName.value
          : this.builderName,
      reraNumber: data.reraNumber.present
          ? data.reraNumber.value
          : this.reraNumber,
      leaseDuration: data.leaseDuration.present
          ? data.leaseDuration.value
          : this.leaseDuration,
    );
  }

  @override
  String toString() {
    return (StringBuffer('PropertyMeasurement(')
          ..write('id: $id, ')
          ..write('propertyId: $propertyId, ')
          ..write('primaryUnit: $primaryUnit, ')
          ..write('areaSqFtX100: $areaSqFtX100, ')
          ..write('builtUpSqFtX100: $builtUpSqFtX100, ')
          ..write('carpetSqFtX100: $carpetSqFtX100, ')
          ..write('udsSqFtX100: $udsSqFtX100, ')
          ..write('landAreaCents: $landAreaCents, ')
          ..write('frontageFt: $frontageFt, ')
          ..write('dimensions: $dimensions, ')
          ..write('facing: $facing, ')
          ..write('roadWidthFt: $roadWidthFt, ')
          ..write('roadAccess: $roadAccess, ')
          ..write('landShape: $landShape, ')
          ..write('bedrooms: $bedrooms, ')
          ..write('bathrooms: $bathrooms, ')
          ..write('bhk: $bhk, ')
          ..write('floors: $floors, ')
          ..write('floorNumber: $floorNumber, ')
          ..write('totalFloors: $totalFloors, ')
          ..write('buildingAgeYears: $buildingAgeYears, ')
          ..write('parking: $parking, ')
          ..write('furnishing: $furnishing, ')
          ..write('preferredTenant: $preferredTenant, ')
          ..write('commercialType: $commercialType, ')
          ..write('projectName: $projectName, ')
          ..write('plotNumber: $plotNumber, ')
          ..write('layoutName: $layoutName, ')
          ..write('flatNumber: $flatNumber, ')
          ..write('builderName: $builderName, ')
          ..write('reraNumber: $reraNumber, ')
          ..write('leaseDuration: $leaseDuration')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hashAll([
    id,
    propertyId,
    primaryUnit,
    areaSqFtX100,
    builtUpSqFtX100,
    carpetSqFtX100,
    udsSqFtX100,
    landAreaCents,
    frontageFt,
    dimensions,
    facing,
    roadWidthFt,
    roadAccess,
    landShape,
    bedrooms,
    bathrooms,
    bhk,
    floors,
    floorNumber,
    totalFloors,
    buildingAgeYears,
    parking,
    furnishing,
    preferredTenant,
    commercialType,
    projectName,
    plotNumber,
    layoutName,
    flatNumber,
    builderName,
    reraNumber,
    leaseDuration,
  ]);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is PropertyMeasurement &&
          other.id == this.id &&
          other.propertyId == this.propertyId &&
          other.primaryUnit == this.primaryUnit &&
          other.areaSqFtX100 == this.areaSqFtX100 &&
          other.builtUpSqFtX100 == this.builtUpSqFtX100 &&
          other.carpetSqFtX100 == this.carpetSqFtX100 &&
          other.udsSqFtX100 == this.udsSqFtX100 &&
          other.landAreaCents == this.landAreaCents &&
          other.frontageFt == this.frontageFt &&
          other.dimensions == this.dimensions &&
          other.facing == this.facing &&
          other.roadWidthFt == this.roadWidthFt &&
          other.roadAccess == this.roadAccess &&
          other.landShape == this.landShape &&
          other.bedrooms == this.bedrooms &&
          other.bathrooms == this.bathrooms &&
          other.bhk == this.bhk &&
          other.floors == this.floors &&
          other.floorNumber == this.floorNumber &&
          other.totalFloors == this.totalFloors &&
          other.buildingAgeYears == this.buildingAgeYears &&
          other.parking == this.parking &&
          other.furnishing == this.furnishing &&
          other.preferredTenant == this.preferredTenant &&
          other.commercialType == this.commercialType &&
          other.projectName == this.projectName &&
          other.plotNumber == this.plotNumber &&
          other.layoutName == this.layoutName &&
          other.flatNumber == this.flatNumber &&
          other.builderName == this.builderName &&
          other.reraNumber == this.reraNumber &&
          other.leaseDuration == this.leaseDuration);
}

class PropertyMeasurementsCompanion
    extends UpdateCompanion<PropertyMeasurement> {
  final Value<String> id;
  final Value<String> propertyId;
  final Value<String> primaryUnit;
  final Value<int> areaSqFtX100;
  final Value<int?> builtUpSqFtX100;
  final Value<int?> carpetSqFtX100;
  final Value<int?> udsSqFtX100;
  final Value<double> landAreaCents;
  final Value<double?> frontageFt;
  final Value<String> dimensions;
  final Value<String?> facing;
  final Value<String> roadWidthFt;
  final Value<String> roadAccess;
  final Value<String> landShape;
  final Value<String> bedrooms;
  final Value<String> bathrooms;
  final Value<String> bhk;
  final Value<String> floors;
  final Value<String> floorNumber;
  final Value<String> totalFloors;
  final Value<String> buildingAgeYears;
  final Value<String> parking;
  final Value<String> furnishing;
  final Value<String> preferredTenant;
  final Value<String> commercialType;
  final Value<String> projectName;
  final Value<String> plotNumber;
  final Value<String> layoutName;
  final Value<String> flatNumber;
  final Value<String> builderName;
  final Value<String> reraNumber;
  final Value<String> leaseDuration;
  final Value<int> rowid;
  const PropertyMeasurementsCompanion({
    this.id = const Value.absent(),
    this.propertyId = const Value.absent(),
    this.primaryUnit = const Value.absent(),
    this.areaSqFtX100 = const Value.absent(),
    this.builtUpSqFtX100 = const Value.absent(),
    this.carpetSqFtX100 = const Value.absent(),
    this.udsSqFtX100 = const Value.absent(),
    this.landAreaCents = const Value.absent(),
    this.frontageFt = const Value.absent(),
    this.dimensions = const Value.absent(),
    this.facing = const Value.absent(),
    this.roadWidthFt = const Value.absent(),
    this.roadAccess = const Value.absent(),
    this.landShape = const Value.absent(),
    this.bedrooms = const Value.absent(),
    this.bathrooms = const Value.absent(),
    this.bhk = const Value.absent(),
    this.floors = const Value.absent(),
    this.floorNumber = const Value.absent(),
    this.totalFloors = const Value.absent(),
    this.buildingAgeYears = const Value.absent(),
    this.parking = const Value.absent(),
    this.furnishing = const Value.absent(),
    this.preferredTenant = const Value.absent(),
    this.commercialType = const Value.absent(),
    this.projectName = const Value.absent(),
    this.plotNumber = const Value.absent(),
    this.layoutName = const Value.absent(),
    this.flatNumber = const Value.absent(),
    this.builderName = const Value.absent(),
    this.reraNumber = const Value.absent(),
    this.leaseDuration = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  PropertyMeasurementsCompanion.insert({
    required String id,
    required String propertyId,
    required String primaryUnit,
    this.areaSqFtX100 = const Value.absent(),
    this.builtUpSqFtX100 = const Value.absent(),
    this.carpetSqFtX100 = const Value.absent(),
    this.udsSqFtX100 = const Value.absent(),
    this.landAreaCents = const Value.absent(),
    this.frontageFt = const Value.absent(),
    this.dimensions = const Value.absent(),
    this.facing = const Value.absent(),
    this.roadWidthFt = const Value.absent(),
    this.roadAccess = const Value.absent(),
    this.landShape = const Value.absent(),
    this.bedrooms = const Value.absent(),
    this.bathrooms = const Value.absent(),
    this.bhk = const Value.absent(),
    this.floors = const Value.absent(),
    this.floorNumber = const Value.absent(),
    this.totalFloors = const Value.absent(),
    this.buildingAgeYears = const Value.absent(),
    this.parking = const Value.absent(),
    this.furnishing = const Value.absent(),
    this.preferredTenant = const Value.absent(),
    this.commercialType = const Value.absent(),
    this.projectName = const Value.absent(),
    this.plotNumber = const Value.absent(),
    this.layoutName = const Value.absent(),
    this.flatNumber = const Value.absent(),
    this.builderName = const Value.absent(),
    this.reraNumber = const Value.absent(),
    this.leaseDuration = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       propertyId = Value(propertyId),
       primaryUnit = Value(primaryUnit);
  static Insertable<PropertyMeasurement> custom({
    Expression<String>? id,
    Expression<String>? propertyId,
    Expression<String>? primaryUnit,
    Expression<int>? areaSqFtX100,
    Expression<int>? builtUpSqFtX100,
    Expression<int>? carpetSqFtX100,
    Expression<int>? udsSqFtX100,
    Expression<double>? landAreaCents,
    Expression<double>? frontageFt,
    Expression<String>? dimensions,
    Expression<String>? facing,
    Expression<String>? roadWidthFt,
    Expression<String>? roadAccess,
    Expression<String>? landShape,
    Expression<String>? bedrooms,
    Expression<String>? bathrooms,
    Expression<String>? bhk,
    Expression<String>? floors,
    Expression<String>? floorNumber,
    Expression<String>? totalFloors,
    Expression<String>? buildingAgeYears,
    Expression<String>? parking,
    Expression<String>? furnishing,
    Expression<String>? preferredTenant,
    Expression<String>? commercialType,
    Expression<String>? projectName,
    Expression<String>? plotNumber,
    Expression<String>? layoutName,
    Expression<String>? flatNumber,
    Expression<String>? builderName,
    Expression<String>? reraNumber,
    Expression<String>? leaseDuration,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (propertyId != null) 'property_id': propertyId,
      if (primaryUnit != null) 'primary_unit': primaryUnit,
      if (areaSqFtX100 != null) 'area_sq_ft_x100': areaSqFtX100,
      if (builtUpSqFtX100 != null) 'built_up_sq_ft_x100': builtUpSqFtX100,
      if (carpetSqFtX100 != null) 'carpet_sq_ft_x100': carpetSqFtX100,
      if (udsSqFtX100 != null) 'uds_sq_ft_x100': udsSqFtX100,
      if (landAreaCents != null) 'land_area_cents': landAreaCents,
      if (frontageFt != null) 'frontage_ft': frontageFt,
      if (dimensions != null) 'dimensions': dimensions,
      if (facing != null) 'facing': facing,
      if (roadWidthFt != null) 'road_width_ft': roadWidthFt,
      if (roadAccess != null) 'road_access': roadAccess,
      if (landShape != null) 'land_shape': landShape,
      if (bedrooms != null) 'bedrooms': bedrooms,
      if (bathrooms != null) 'bathrooms': bathrooms,
      if (bhk != null) 'bhk': bhk,
      if (floors != null) 'floors': floors,
      if (floorNumber != null) 'floor_number': floorNumber,
      if (totalFloors != null) 'total_floors': totalFloors,
      if (buildingAgeYears != null) 'building_age_years': buildingAgeYears,
      if (parking != null) 'parking': parking,
      if (furnishing != null) 'furnishing': furnishing,
      if (preferredTenant != null) 'preferred_tenant': preferredTenant,
      if (commercialType != null) 'commercial_type': commercialType,
      if (projectName != null) 'project_name': projectName,
      if (plotNumber != null) 'plot_number': plotNumber,
      if (layoutName != null) 'layout_name': layoutName,
      if (flatNumber != null) 'flat_number': flatNumber,
      if (builderName != null) 'builder_name': builderName,
      if (reraNumber != null) 'rera_number': reraNumber,
      if (leaseDuration != null) 'lease_duration': leaseDuration,
      if (rowid != null) 'rowid': rowid,
    });
  }

  PropertyMeasurementsCompanion copyWith({
    Value<String>? id,
    Value<String>? propertyId,
    Value<String>? primaryUnit,
    Value<int>? areaSqFtX100,
    Value<int?>? builtUpSqFtX100,
    Value<int?>? carpetSqFtX100,
    Value<int?>? udsSqFtX100,
    Value<double>? landAreaCents,
    Value<double?>? frontageFt,
    Value<String>? dimensions,
    Value<String?>? facing,
    Value<String>? roadWidthFt,
    Value<String>? roadAccess,
    Value<String>? landShape,
    Value<String>? bedrooms,
    Value<String>? bathrooms,
    Value<String>? bhk,
    Value<String>? floors,
    Value<String>? floorNumber,
    Value<String>? totalFloors,
    Value<String>? buildingAgeYears,
    Value<String>? parking,
    Value<String>? furnishing,
    Value<String>? preferredTenant,
    Value<String>? commercialType,
    Value<String>? projectName,
    Value<String>? plotNumber,
    Value<String>? layoutName,
    Value<String>? flatNumber,
    Value<String>? builderName,
    Value<String>? reraNumber,
    Value<String>? leaseDuration,
    Value<int>? rowid,
  }) {
    return PropertyMeasurementsCompanion(
      id: id ?? this.id,
      propertyId: propertyId ?? this.propertyId,
      primaryUnit: primaryUnit ?? this.primaryUnit,
      areaSqFtX100: areaSqFtX100 ?? this.areaSqFtX100,
      builtUpSqFtX100: builtUpSqFtX100 ?? this.builtUpSqFtX100,
      carpetSqFtX100: carpetSqFtX100 ?? this.carpetSqFtX100,
      udsSqFtX100: udsSqFtX100 ?? this.udsSqFtX100,
      landAreaCents: landAreaCents ?? this.landAreaCents,
      frontageFt: frontageFt ?? this.frontageFt,
      dimensions: dimensions ?? this.dimensions,
      facing: facing ?? this.facing,
      roadWidthFt: roadWidthFt ?? this.roadWidthFt,
      roadAccess: roadAccess ?? this.roadAccess,
      landShape: landShape ?? this.landShape,
      bedrooms: bedrooms ?? this.bedrooms,
      bathrooms: bathrooms ?? this.bathrooms,
      bhk: bhk ?? this.bhk,
      floors: floors ?? this.floors,
      floorNumber: floorNumber ?? this.floorNumber,
      totalFloors: totalFloors ?? this.totalFloors,
      buildingAgeYears: buildingAgeYears ?? this.buildingAgeYears,
      parking: parking ?? this.parking,
      furnishing: furnishing ?? this.furnishing,
      preferredTenant: preferredTenant ?? this.preferredTenant,
      commercialType: commercialType ?? this.commercialType,
      projectName: projectName ?? this.projectName,
      plotNumber: plotNumber ?? this.plotNumber,
      layoutName: layoutName ?? this.layoutName,
      flatNumber: flatNumber ?? this.flatNumber,
      builderName: builderName ?? this.builderName,
      reraNumber: reraNumber ?? this.reraNumber,
      leaseDuration: leaseDuration ?? this.leaseDuration,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (propertyId.present) {
      map['property_id'] = Variable<String>(propertyId.value);
    }
    if (primaryUnit.present) {
      map['primary_unit'] = Variable<String>(primaryUnit.value);
    }
    if (areaSqFtX100.present) {
      map['area_sq_ft_x100'] = Variable<int>(areaSqFtX100.value);
    }
    if (builtUpSqFtX100.present) {
      map['built_up_sq_ft_x100'] = Variable<int>(builtUpSqFtX100.value);
    }
    if (carpetSqFtX100.present) {
      map['carpet_sq_ft_x100'] = Variable<int>(carpetSqFtX100.value);
    }
    if (udsSqFtX100.present) {
      map['uds_sq_ft_x100'] = Variable<int>(udsSqFtX100.value);
    }
    if (landAreaCents.present) {
      map['land_area_cents'] = Variable<double>(landAreaCents.value);
    }
    if (frontageFt.present) {
      map['frontage_ft'] = Variable<double>(frontageFt.value);
    }
    if (dimensions.present) {
      map['dimensions'] = Variable<String>(dimensions.value);
    }
    if (facing.present) {
      map['facing'] = Variable<String>(facing.value);
    }
    if (roadWidthFt.present) {
      map['road_width_ft'] = Variable<String>(roadWidthFt.value);
    }
    if (roadAccess.present) {
      map['road_access'] = Variable<String>(roadAccess.value);
    }
    if (landShape.present) {
      map['land_shape'] = Variable<String>(landShape.value);
    }
    if (bedrooms.present) {
      map['bedrooms'] = Variable<String>(bedrooms.value);
    }
    if (bathrooms.present) {
      map['bathrooms'] = Variable<String>(bathrooms.value);
    }
    if (bhk.present) {
      map['bhk'] = Variable<String>(bhk.value);
    }
    if (floors.present) {
      map['floors'] = Variable<String>(floors.value);
    }
    if (floorNumber.present) {
      map['floor_number'] = Variable<String>(floorNumber.value);
    }
    if (totalFloors.present) {
      map['total_floors'] = Variable<String>(totalFloors.value);
    }
    if (buildingAgeYears.present) {
      map['building_age_years'] = Variable<String>(buildingAgeYears.value);
    }
    if (parking.present) {
      map['parking'] = Variable<String>(parking.value);
    }
    if (furnishing.present) {
      map['furnishing'] = Variable<String>(furnishing.value);
    }
    if (preferredTenant.present) {
      map['preferred_tenant'] = Variable<String>(preferredTenant.value);
    }
    if (commercialType.present) {
      map['commercial_type'] = Variable<String>(commercialType.value);
    }
    if (projectName.present) {
      map['project_name'] = Variable<String>(projectName.value);
    }
    if (plotNumber.present) {
      map['plot_number'] = Variable<String>(plotNumber.value);
    }
    if (layoutName.present) {
      map['layout_name'] = Variable<String>(layoutName.value);
    }
    if (flatNumber.present) {
      map['flat_number'] = Variable<String>(flatNumber.value);
    }
    if (builderName.present) {
      map['builder_name'] = Variable<String>(builderName.value);
    }
    if (reraNumber.present) {
      map['rera_number'] = Variable<String>(reraNumber.value);
    }
    if (leaseDuration.present) {
      map['lease_duration'] = Variable<String>(leaseDuration.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('PropertyMeasurementsCompanion(')
          ..write('id: $id, ')
          ..write('propertyId: $propertyId, ')
          ..write('primaryUnit: $primaryUnit, ')
          ..write('areaSqFtX100: $areaSqFtX100, ')
          ..write('builtUpSqFtX100: $builtUpSqFtX100, ')
          ..write('carpetSqFtX100: $carpetSqFtX100, ')
          ..write('udsSqFtX100: $udsSqFtX100, ')
          ..write('landAreaCents: $landAreaCents, ')
          ..write('frontageFt: $frontageFt, ')
          ..write('dimensions: $dimensions, ')
          ..write('facing: $facing, ')
          ..write('roadWidthFt: $roadWidthFt, ')
          ..write('roadAccess: $roadAccess, ')
          ..write('landShape: $landShape, ')
          ..write('bedrooms: $bedrooms, ')
          ..write('bathrooms: $bathrooms, ')
          ..write('bhk: $bhk, ')
          ..write('floors: $floors, ')
          ..write('floorNumber: $floorNumber, ')
          ..write('totalFloors: $totalFloors, ')
          ..write('buildingAgeYears: $buildingAgeYears, ')
          ..write('parking: $parking, ')
          ..write('furnishing: $furnishing, ')
          ..write('preferredTenant: $preferredTenant, ')
          ..write('commercialType: $commercialType, ')
          ..write('projectName: $projectName, ')
          ..write('plotNumber: $plotNumber, ')
          ..write('layoutName: $layoutName, ')
          ..write('flatNumber: $flatNumber, ')
          ..write('builderName: $builderName, ')
          ..write('reraNumber: $reraNumber, ')
          ..write('leaseDuration: $leaseDuration, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $PropertyPricesTable extends PropertyPrices
    with TableInfo<$PropertyPricesTable, PropertyPrice> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $PropertyPricesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _propertyIdMeta = const VerificationMeta(
    'propertyId',
  );
  @override
  late final GeneratedColumn<String> propertyId = GeneratedColumn<String>(
    'property_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'UNIQUE REFERENCES properties (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _askingPricePaiseMeta = const VerificationMeta(
    'askingPricePaise',
  );
  @override
  late final GeneratedColumn<int> askingPricePaise = GeneratedColumn<int>(
    'asking_price_paise',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _negotiationPricePaiseMeta =
      const VerificationMeta('negotiationPricePaise');
  @override
  late final GeneratedColumn<int> negotiationPricePaise = GeneratedColumn<int>(
    'negotiation_price_paise',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _guidelineValuePaiseMeta =
      const VerificationMeta('guidelineValuePaise');
  @override
  late final GeneratedColumn<int> guidelineValuePaise = GeneratedColumn<int>(
    'guideline_value_paise',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _marketValuePaiseMeta = const VerificationMeta(
    'marketValuePaise',
  );
  @override
  late final GeneratedColumn<int> marketValuePaise = GeneratedColumn<int>(
    'market_value_paise',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _advancePaiseMeta = const VerificationMeta(
    'advancePaise',
  );
  @override
  late final GeneratedColumn<int> advancePaise = GeneratedColumn<int>(
    'advance_paise',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _maintenancePaiseMeta = const VerificationMeta(
    'maintenancePaise',
  );
  @override
  late final GeneratedColumn<int> maintenancePaise = GeneratedColumn<int>(
    'maintenance_paise',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _securityDepositPaiseMeta =
      const VerificationMeta('securityDepositPaise');
  @override
  late final GeneratedColumn<int> securityDepositPaise = GeneratedColumn<int>(
    'security_deposit_paise',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _expectedRentPaiseMeta = const VerificationMeta(
    'expectedRentPaise',
  );
  @override
  late final GeneratedColumn<int> expectedRentPaise = GeneratedColumn<int>(
    'expected_rent_paise',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _brokeragePercentMeta = const VerificationMeta(
    'brokeragePercent',
  );
  @override
  late final GeneratedColumn<double> brokeragePercent = GeneratedColumn<double>(
    'brokerage_percent',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _bankLoanAvailableMeta = const VerificationMeta(
    'bankLoanAvailable',
  );
  @override
  late final GeneratedColumn<bool> bankLoanAvailable = GeneratedColumn<bool>(
    'bank_loan_available',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("bank_loan_available" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _bankNameMeta = const VerificationMeta(
    'bankName',
  );
  @override
  late final GeneratedColumn<String> bankName = GeneratedColumn<String>(
    'bank_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _loanNotesMeta = const VerificationMeta(
    'loanNotes',
  );
  @override
  late final GeneratedColumn<String> loanNotes = GeneratedColumn<String>(
    'loan_notes',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    propertyId,
    askingPricePaise,
    negotiationPricePaise,
    guidelineValuePaise,
    marketValuePaise,
    advancePaise,
    maintenancePaise,
    securityDepositPaise,
    expectedRentPaise,
    brokeragePercent,
    bankLoanAvailable,
    bankName,
    loanNotes,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'property_prices';
  @override
  VerificationContext validateIntegrity(
    Insertable<PropertyPrice> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('property_id')) {
      context.handle(
        _propertyIdMeta,
        propertyId.isAcceptableOrUnknown(data['property_id']!, _propertyIdMeta),
      );
    } else if (isInserting) {
      context.missing(_propertyIdMeta);
    }
    if (data.containsKey('asking_price_paise')) {
      context.handle(
        _askingPricePaiseMeta,
        askingPricePaise.isAcceptableOrUnknown(
          data['asking_price_paise']!,
          _askingPricePaiseMeta,
        ),
      );
    }
    if (data.containsKey('negotiation_price_paise')) {
      context.handle(
        _negotiationPricePaiseMeta,
        negotiationPricePaise.isAcceptableOrUnknown(
          data['negotiation_price_paise']!,
          _negotiationPricePaiseMeta,
        ),
      );
    }
    if (data.containsKey('guideline_value_paise')) {
      context.handle(
        _guidelineValuePaiseMeta,
        guidelineValuePaise.isAcceptableOrUnknown(
          data['guideline_value_paise']!,
          _guidelineValuePaiseMeta,
        ),
      );
    }
    if (data.containsKey('market_value_paise')) {
      context.handle(
        _marketValuePaiseMeta,
        marketValuePaise.isAcceptableOrUnknown(
          data['market_value_paise']!,
          _marketValuePaiseMeta,
        ),
      );
    }
    if (data.containsKey('advance_paise')) {
      context.handle(
        _advancePaiseMeta,
        advancePaise.isAcceptableOrUnknown(
          data['advance_paise']!,
          _advancePaiseMeta,
        ),
      );
    }
    if (data.containsKey('maintenance_paise')) {
      context.handle(
        _maintenancePaiseMeta,
        maintenancePaise.isAcceptableOrUnknown(
          data['maintenance_paise']!,
          _maintenancePaiseMeta,
        ),
      );
    }
    if (data.containsKey('security_deposit_paise')) {
      context.handle(
        _securityDepositPaiseMeta,
        securityDepositPaise.isAcceptableOrUnknown(
          data['security_deposit_paise']!,
          _securityDepositPaiseMeta,
        ),
      );
    }
    if (data.containsKey('expected_rent_paise')) {
      context.handle(
        _expectedRentPaiseMeta,
        expectedRentPaise.isAcceptableOrUnknown(
          data['expected_rent_paise']!,
          _expectedRentPaiseMeta,
        ),
      );
    }
    if (data.containsKey('brokerage_percent')) {
      context.handle(
        _brokeragePercentMeta,
        brokeragePercent.isAcceptableOrUnknown(
          data['brokerage_percent']!,
          _brokeragePercentMeta,
        ),
      );
    }
    if (data.containsKey('bank_loan_available')) {
      context.handle(
        _bankLoanAvailableMeta,
        bankLoanAvailable.isAcceptableOrUnknown(
          data['bank_loan_available']!,
          _bankLoanAvailableMeta,
        ),
      );
    }
    if (data.containsKey('bank_name')) {
      context.handle(
        _bankNameMeta,
        bankName.isAcceptableOrUnknown(data['bank_name']!, _bankNameMeta),
      );
    }
    if (data.containsKey('loan_notes')) {
      context.handle(
        _loanNotesMeta,
        loanNotes.isAcceptableOrUnknown(data['loan_notes']!, _loanNotesMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  PropertyPrice map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return PropertyPrice(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      propertyId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}property_id'],
      )!,
      askingPricePaise: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}asking_price_paise'],
      )!,
      negotiationPricePaise: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}negotiation_price_paise'],
      )!,
      guidelineValuePaise: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}guideline_value_paise'],
      )!,
      marketValuePaise: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}market_value_paise'],
      )!,
      advancePaise: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}advance_paise'],
      )!,
      maintenancePaise: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}maintenance_paise'],
      )!,
      securityDepositPaise: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}security_deposit_paise'],
      )!,
      expectedRentPaise: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}expected_rent_paise'],
      )!,
      brokeragePercent: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}brokerage_percent'],
      )!,
      bankLoanAvailable: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}bank_loan_available'],
      )!,
      bankName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}bank_name'],
      )!,
      loanNotes: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}loan_notes'],
      )!,
    );
  }

  @override
  $PropertyPricesTable createAlias(String alias) {
    return $PropertyPricesTable(attachedDatabase, alias);
  }
}

class PropertyPrice extends DataClass implements Insertable<PropertyPrice> {
  final String id;
  final String propertyId;
  final int askingPricePaise;
  final int negotiationPricePaise;
  final int guidelineValuePaise;
  final int marketValuePaise;
  final int advancePaise;
  final int maintenancePaise;
  final int securityDepositPaise;
  final int expectedRentPaise;
  final double brokeragePercent;
  final bool bankLoanAvailable;
  final String bankName;
  final String loanNotes;
  const PropertyPrice({
    required this.id,
    required this.propertyId,
    required this.askingPricePaise,
    required this.negotiationPricePaise,
    required this.guidelineValuePaise,
    required this.marketValuePaise,
    required this.advancePaise,
    required this.maintenancePaise,
    required this.securityDepositPaise,
    required this.expectedRentPaise,
    required this.brokeragePercent,
    required this.bankLoanAvailable,
    required this.bankName,
    required this.loanNotes,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['property_id'] = Variable<String>(propertyId);
    map['asking_price_paise'] = Variable<int>(askingPricePaise);
    map['negotiation_price_paise'] = Variable<int>(negotiationPricePaise);
    map['guideline_value_paise'] = Variable<int>(guidelineValuePaise);
    map['market_value_paise'] = Variable<int>(marketValuePaise);
    map['advance_paise'] = Variable<int>(advancePaise);
    map['maintenance_paise'] = Variable<int>(maintenancePaise);
    map['security_deposit_paise'] = Variable<int>(securityDepositPaise);
    map['expected_rent_paise'] = Variable<int>(expectedRentPaise);
    map['brokerage_percent'] = Variable<double>(brokeragePercent);
    map['bank_loan_available'] = Variable<bool>(bankLoanAvailable);
    map['bank_name'] = Variable<String>(bankName);
    map['loan_notes'] = Variable<String>(loanNotes);
    return map;
  }

  PropertyPricesCompanion toCompanion(bool nullToAbsent) {
    return PropertyPricesCompanion(
      id: Value(id),
      propertyId: Value(propertyId),
      askingPricePaise: Value(askingPricePaise),
      negotiationPricePaise: Value(negotiationPricePaise),
      guidelineValuePaise: Value(guidelineValuePaise),
      marketValuePaise: Value(marketValuePaise),
      advancePaise: Value(advancePaise),
      maintenancePaise: Value(maintenancePaise),
      securityDepositPaise: Value(securityDepositPaise),
      expectedRentPaise: Value(expectedRentPaise),
      brokeragePercent: Value(brokeragePercent),
      bankLoanAvailable: Value(bankLoanAvailable),
      bankName: Value(bankName),
      loanNotes: Value(loanNotes),
    );
  }

  factory PropertyPrice.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return PropertyPrice(
      id: serializer.fromJson<String>(json['id']),
      propertyId: serializer.fromJson<String>(json['propertyId']),
      askingPricePaise: serializer.fromJson<int>(json['askingPricePaise']),
      negotiationPricePaise: serializer.fromJson<int>(
        json['negotiationPricePaise'],
      ),
      guidelineValuePaise: serializer.fromJson<int>(
        json['guidelineValuePaise'],
      ),
      marketValuePaise: serializer.fromJson<int>(json['marketValuePaise']),
      advancePaise: serializer.fromJson<int>(json['advancePaise']),
      maintenancePaise: serializer.fromJson<int>(json['maintenancePaise']),
      securityDepositPaise: serializer.fromJson<int>(
        json['securityDepositPaise'],
      ),
      expectedRentPaise: serializer.fromJson<int>(json['expectedRentPaise']),
      brokeragePercent: serializer.fromJson<double>(json['brokeragePercent']),
      bankLoanAvailable: serializer.fromJson<bool>(json['bankLoanAvailable']),
      bankName: serializer.fromJson<String>(json['bankName']),
      loanNotes: serializer.fromJson<String>(json['loanNotes']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'propertyId': serializer.toJson<String>(propertyId),
      'askingPricePaise': serializer.toJson<int>(askingPricePaise),
      'negotiationPricePaise': serializer.toJson<int>(negotiationPricePaise),
      'guidelineValuePaise': serializer.toJson<int>(guidelineValuePaise),
      'marketValuePaise': serializer.toJson<int>(marketValuePaise),
      'advancePaise': serializer.toJson<int>(advancePaise),
      'maintenancePaise': serializer.toJson<int>(maintenancePaise),
      'securityDepositPaise': serializer.toJson<int>(securityDepositPaise),
      'expectedRentPaise': serializer.toJson<int>(expectedRentPaise),
      'brokeragePercent': serializer.toJson<double>(brokeragePercent),
      'bankLoanAvailable': serializer.toJson<bool>(bankLoanAvailable),
      'bankName': serializer.toJson<String>(bankName),
      'loanNotes': serializer.toJson<String>(loanNotes),
    };
  }

  PropertyPrice copyWith({
    String? id,
    String? propertyId,
    int? askingPricePaise,
    int? negotiationPricePaise,
    int? guidelineValuePaise,
    int? marketValuePaise,
    int? advancePaise,
    int? maintenancePaise,
    int? securityDepositPaise,
    int? expectedRentPaise,
    double? brokeragePercent,
    bool? bankLoanAvailable,
    String? bankName,
    String? loanNotes,
  }) => PropertyPrice(
    id: id ?? this.id,
    propertyId: propertyId ?? this.propertyId,
    askingPricePaise: askingPricePaise ?? this.askingPricePaise,
    negotiationPricePaise: negotiationPricePaise ?? this.negotiationPricePaise,
    guidelineValuePaise: guidelineValuePaise ?? this.guidelineValuePaise,
    marketValuePaise: marketValuePaise ?? this.marketValuePaise,
    advancePaise: advancePaise ?? this.advancePaise,
    maintenancePaise: maintenancePaise ?? this.maintenancePaise,
    securityDepositPaise: securityDepositPaise ?? this.securityDepositPaise,
    expectedRentPaise: expectedRentPaise ?? this.expectedRentPaise,
    brokeragePercent: brokeragePercent ?? this.brokeragePercent,
    bankLoanAvailable: bankLoanAvailable ?? this.bankLoanAvailable,
    bankName: bankName ?? this.bankName,
    loanNotes: loanNotes ?? this.loanNotes,
  );
  PropertyPrice copyWithCompanion(PropertyPricesCompanion data) {
    return PropertyPrice(
      id: data.id.present ? data.id.value : this.id,
      propertyId: data.propertyId.present
          ? data.propertyId.value
          : this.propertyId,
      askingPricePaise: data.askingPricePaise.present
          ? data.askingPricePaise.value
          : this.askingPricePaise,
      negotiationPricePaise: data.negotiationPricePaise.present
          ? data.negotiationPricePaise.value
          : this.negotiationPricePaise,
      guidelineValuePaise: data.guidelineValuePaise.present
          ? data.guidelineValuePaise.value
          : this.guidelineValuePaise,
      marketValuePaise: data.marketValuePaise.present
          ? data.marketValuePaise.value
          : this.marketValuePaise,
      advancePaise: data.advancePaise.present
          ? data.advancePaise.value
          : this.advancePaise,
      maintenancePaise: data.maintenancePaise.present
          ? data.maintenancePaise.value
          : this.maintenancePaise,
      securityDepositPaise: data.securityDepositPaise.present
          ? data.securityDepositPaise.value
          : this.securityDepositPaise,
      expectedRentPaise: data.expectedRentPaise.present
          ? data.expectedRentPaise.value
          : this.expectedRentPaise,
      brokeragePercent: data.brokeragePercent.present
          ? data.brokeragePercent.value
          : this.brokeragePercent,
      bankLoanAvailable: data.bankLoanAvailable.present
          ? data.bankLoanAvailable.value
          : this.bankLoanAvailable,
      bankName: data.bankName.present ? data.bankName.value : this.bankName,
      loanNotes: data.loanNotes.present ? data.loanNotes.value : this.loanNotes,
    );
  }

  @override
  String toString() {
    return (StringBuffer('PropertyPrice(')
          ..write('id: $id, ')
          ..write('propertyId: $propertyId, ')
          ..write('askingPricePaise: $askingPricePaise, ')
          ..write('negotiationPricePaise: $negotiationPricePaise, ')
          ..write('guidelineValuePaise: $guidelineValuePaise, ')
          ..write('marketValuePaise: $marketValuePaise, ')
          ..write('advancePaise: $advancePaise, ')
          ..write('maintenancePaise: $maintenancePaise, ')
          ..write('securityDepositPaise: $securityDepositPaise, ')
          ..write('expectedRentPaise: $expectedRentPaise, ')
          ..write('brokeragePercent: $brokeragePercent, ')
          ..write('bankLoanAvailable: $bankLoanAvailable, ')
          ..write('bankName: $bankName, ')
          ..write('loanNotes: $loanNotes')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    propertyId,
    askingPricePaise,
    negotiationPricePaise,
    guidelineValuePaise,
    marketValuePaise,
    advancePaise,
    maintenancePaise,
    securityDepositPaise,
    expectedRentPaise,
    brokeragePercent,
    bankLoanAvailable,
    bankName,
    loanNotes,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is PropertyPrice &&
          other.id == this.id &&
          other.propertyId == this.propertyId &&
          other.askingPricePaise == this.askingPricePaise &&
          other.negotiationPricePaise == this.negotiationPricePaise &&
          other.guidelineValuePaise == this.guidelineValuePaise &&
          other.marketValuePaise == this.marketValuePaise &&
          other.advancePaise == this.advancePaise &&
          other.maintenancePaise == this.maintenancePaise &&
          other.securityDepositPaise == this.securityDepositPaise &&
          other.expectedRentPaise == this.expectedRentPaise &&
          other.brokeragePercent == this.brokeragePercent &&
          other.bankLoanAvailable == this.bankLoanAvailable &&
          other.bankName == this.bankName &&
          other.loanNotes == this.loanNotes);
}

class PropertyPricesCompanion extends UpdateCompanion<PropertyPrice> {
  final Value<String> id;
  final Value<String> propertyId;
  final Value<int> askingPricePaise;
  final Value<int> negotiationPricePaise;
  final Value<int> guidelineValuePaise;
  final Value<int> marketValuePaise;
  final Value<int> advancePaise;
  final Value<int> maintenancePaise;
  final Value<int> securityDepositPaise;
  final Value<int> expectedRentPaise;
  final Value<double> brokeragePercent;
  final Value<bool> bankLoanAvailable;
  final Value<String> bankName;
  final Value<String> loanNotes;
  final Value<int> rowid;
  const PropertyPricesCompanion({
    this.id = const Value.absent(),
    this.propertyId = const Value.absent(),
    this.askingPricePaise = const Value.absent(),
    this.negotiationPricePaise = const Value.absent(),
    this.guidelineValuePaise = const Value.absent(),
    this.marketValuePaise = const Value.absent(),
    this.advancePaise = const Value.absent(),
    this.maintenancePaise = const Value.absent(),
    this.securityDepositPaise = const Value.absent(),
    this.expectedRentPaise = const Value.absent(),
    this.brokeragePercent = const Value.absent(),
    this.bankLoanAvailable = const Value.absent(),
    this.bankName = const Value.absent(),
    this.loanNotes = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  PropertyPricesCompanion.insert({
    required String id,
    required String propertyId,
    this.askingPricePaise = const Value.absent(),
    this.negotiationPricePaise = const Value.absent(),
    this.guidelineValuePaise = const Value.absent(),
    this.marketValuePaise = const Value.absent(),
    this.advancePaise = const Value.absent(),
    this.maintenancePaise = const Value.absent(),
    this.securityDepositPaise = const Value.absent(),
    this.expectedRentPaise = const Value.absent(),
    this.brokeragePercent = const Value.absent(),
    this.bankLoanAvailable = const Value.absent(),
    this.bankName = const Value.absent(),
    this.loanNotes = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       propertyId = Value(propertyId);
  static Insertable<PropertyPrice> custom({
    Expression<String>? id,
    Expression<String>? propertyId,
    Expression<int>? askingPricePaise,
    Expression<int>? negotiationPricePaise,
    Expression<int>? guidelineValuePaise,
    Expression<int>? marketValuePaise,
    Expression<int>? advancePaise,
    Expression<int>? maintenancePaise,
    Expression<int>? securityDepositPaise,
    Expression<int>? expectedRentPaise,
    Expression<double>? brokeragePercent,
    Expression<bool>? bankLoanAvailable,
    Expression<String>? bankName,
    Expression<String>? loanNotes,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (propertyId != null) 'property_id': propertyId,
      if (askingPricePaise != null) 'asking_price_paise': askingPricePaise,
      if (negotiationPricePaise != null)
        'negotiation_price_paise': negotiationPricePaise,
      if (guidelineValuePaise != null)
        'guideline_value_paise': guidelineValuePaise,
      if (marketValuePaise != null) 'market_value_paise': marketValuePaise,
      if (advancePaise != null) 'advance_paise': advancePaise,
      if (maintenancePaise != null) 'maintenance_paise': maintenancePaise,
      if (securityDepositPaise != null)
        'security_deposit_paise': securityDepositPaise,
      if (expectedRentPaise != null) 'expected_rent_paise': expectedRentPaise,
      if (brokeragePercent != null) 'brokerage_percent': brokeragePercent,
      if (bankLoanAvailable != null) 'bank_loan_available': bankLoanAvailable,
      if (bankName != null) 'bank_name': bankName,
      if (loanNotes != null) 'loan_notes': loanNotes,
      if (rowid != null) 'rowid': rowid,
    });
  }

  PropertyPricesCompanion copyWith({
    Value<String>? id,
    Value<String>? propertyId,
    Value<int>? askingPricePaise,
    Value<int>? negotiationPricePaise,
    Value<int>? guidelineValuePaise,
    Value<int>? marketValuePaise,
    Value<int>? advancePaise,
    Value<int>? maintenancePaise,
    Value<int>? securityDepositPaise,
    Value<int>? expectedRentPaise,
    Value<double>? brokeragePercent,
    Value<bool>? bankLoanAvailable,
    Value<String>? bankName,
    Value<String>? loanNotes,
    Value<int>? rowid,
  }) {
    return PropertyPricesCompanion(
      id: id ?? this.id,
      propertyId: propertyId ?? this.propertyId,
      askingPricePaise: askingPricePaise ?? this.askingPricePaise,
      negotiationPricePaise:
          negotiationPricePaise ?? this.negotiationPricePaise,
      guidelineValuePaise: guidelineValuePaise ?? this.guidelineValuePaise,
      marketValuePaise: marketValuePaise ?? this.marketValuePaise,
      advancePaise: advancePaise ?? this.advancePaise,
      maintenancePaise: maintenancePaise ?? this.maintenancePaise,
      securityDepositPaise: securityDepositPaise ?? this.securityDepositPaise,
      expectedRentPaise: expectedRentPaise ?? this.expectedRentPaise,
      brokeragePercent: brokeragePercent ?? this.brokeragePercent,
      bankLoanAvailable: bankLoanAvailable ?? this.bankLoanAvailable,
      bankName: bankName ?? this.bankName,
      loanNotes: loanNotes ?? this.loanNotes,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (propertyId.present) {
      map['property_id'] = Variable<String>(propertyId.value);
    }
    if (askingPricePaise.present) {
      map['asking_price_paise'] = Variable<int>(askingPricePaise.value);
    }
    if (negotiationPricePaise.present) {
      map['negotiation_price_paise'] = Variable<int>(
        negotiationPricePaise.value,
      );
    }
    if (guidelineValuePaise.present) {
      map['guideline_value_paise'] = Variable<int>(guidelineValuePaise.value);
    }
    if (marketValuePaise.present) {
      map['market_value_paise'] = Variable<int>(marketValuePaise.value);
    }
    if (advancePaise.present) {
      map['advance_paise'] = Variable<int>(advancePaise.value);
    }
    if (maintenancePaise.present) {
      map['maintenance_paise'] = Variable<int>(maintenancePaise.value);
    }
    if (securityDepositPaise.present) {
      map['security_deposit_paise'] = Variable<int>(securityDepositPaise.value);
    }
    if (expectedRentPaise.present) {
      map['expected_rent_paise'] = Variable<int>(expectedRentPaise.value);
    }
    if (brokeragePercent.present) {
      map['brokerage_percent'] = Variable<double>(brokeragePercent.value);
    }
    if (bankLoanAvailable.present) {
      map['bank_loan_available'] = Variable<bool>(bankLoanAvailable.value);
    }
    if (bankName.present) {
      map['bank_name'] = Variable<String>(bankName.value);
    }
    if (loanNotes.present) {
      map['loan_notes'] = Variable<String>(loanNotes.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('PropertyPricesCompanion(')
          ..write('id: $id, ')
          ..write('propertyId: $propertyId, ')
          ..write('askingPricePaise: $askingPricePaise, ')
          ..write('negotiationPricePaise: $negotiationPricePaise, ')
          ..write('guidelineValuePaise: $guidelineValuePaise, ')
          ..write('marketValuePaise: $marketValuePaise, ')
          ..write('advancePaise: $advancePaise, ')
          ..write('maintenancePaise: $maintenancePaise, ')
          ..write('securityDepositPaise: $securityDepositPaise, ')
          ..write('expectedRentPaise: $expectedRentPaise, ')
          ..write('brokeragePercent: $brokeragePercent, ')
          ..write('bankLoanAvailable: $bankLoanAvailable, ')
          ..write('bankName: $bankName, ')
          ..write('loanNotes: $loanNotes, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $PropertyOwnersTable extends PropertyOwners
    with TableInfo<$PropertyOwnersTable, PropertyOwner> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $PropertyOwnersTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _phoneMeta = const VerificationMeta('phone');
  @override
  late final GeneratedColumn<String> phone = GeneratedColumn<String>(
    'phone',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _whatsappMeta = const VerificationMeta(
    'whatsapp',
  );
  @override
  late final GeneratedColumn<String> whatsapp = GeneratedColumn<String>(
    'whatsapp',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _alternatePhoneMeta = const VerificationMeta(
    'alternatePhone',
  );
  @override
  late final GeneratedColumn<String> alternatePhone = GeneratedColumn<String>(
    'alternate_phone',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _addressMeta = const VerificationMeta(
    'address',
  );
  @override
  late final GeneratedColumn<String> address = GeneratedColumn<String>(
    'address',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _villageOrAreaMeta = const VerificationMeta(
    'villageOrArea',
  );
  @override
  late final GeneratedColumn<String> villageOrArea = GeneratedColumn<String>(
    'village_or_area',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _districtMeta = const VerificationMeta(
    'district',
  );
  @override
  late final GeneratedColumn<String> district = GeneratedColumn<String>(
    'district',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _notesMeta = const VerificationMeta('notes');
  @override
  late final GeneratedColumn<String> notes = GeneratedColumn<String>(
    'notes',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _createdAtUtcMeta = const VerificationMeta(
    'createdAtUtc',
  );
  @override
  late final GeneratedColumn<DateTime> createdAtUtc = GeneratedColumn<DateTime>(
    'created_at_utc',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtUtcMeta = const VerificationMeta(
    'updatedAtUtc',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAtUtc = GeneratedColumn<DateTime>(
    'updated_at_utc',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    name,
    phone,
    whatsapp,
    alternatePhone,
    address,
    villageOrArea,
    district,
    notes,
    createdAtUtc,
    updatedAtUtc,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'property_owners';
  @override
  VerificationContext validateIntegrity(
    Insertable<PropertyOwner> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('phone')) {
      context.handle(
        _phoneMeta,
        phone.isAcceptableOrUnknown(data['phone']!, _phoneMeta),
      );
    }
    if (data.containsKey('whatsapp')) {
      context.handle(
        _whatsappMeta,
        whatsapp.isAcceptableOrUnknown(data['whatsapp']!, _whatsappMeta),
      );
    }
    if (data.containsKey('alternate_phone')) {
      context.handle(
        _alternatePhoneMeta,
        alternatePhone.isAcceptableOrUnknown(
          data['alternate_phone']!,
          _alternatePhoneMeta,
        ),
      );
    }
    if (data.containsKey('address')) {
      context.handle(
        _addressMeta,
        address.isAcceptableOrUnknown(data['address']!, _addressMeta),
      );
    }
    if (data.containsKey('village_or_area')) {
      context.handle(
        _villageOrAreaMeta,
        villageOrArea.isAcceptableOrUnknown(
          data['village_or_area']!,
          _villageOrAreaMeta,
        ),
      );
    }
    if (data.containsKey('district')) {
      context.handle(
        _districtMeta,
        district.isAcceptableOrUnknown(data['district']!, _districtMeta),
      );
    }
    if (data.containsKey('notes')) {
      context.handle(
        _notesMeta,
        notes.isAcceptableOrUnknown(data['notes']!, _notesMeta),
      );
    }
    if (data.containsKey('created_at_utc')) {
      context.handle(
        _createdAtUtcMeta,
        createdAtUtc.isAcceptableOrUnknown(
          data['created_at_utc']!,
          _createdAtUtcMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_createdAtUtcMeta);
    }
    if (data.containsKey('updated_at_utc')) {
      context.handle(
        _updatedAtUtcMeta,
        updatedAtUtc.isAcceptableOrUnknown(
          data['updated_at_utc']!,
          _updatedAtUtcMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_updatedAtUtcMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  PropertyOwner map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return PropertyOwner(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      phone: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}phone'],
      )!,
      whatsapp: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}whatsapp'],
      )!,
      alternatePhone: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}alternate_phone'],
      )!,
      address: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}address'],
      )!,
      villageOrArea: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}village_or_area'],
      )!,
      district: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}district'],
      )!,
      notes: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}notes'],
      )!,
      createdAtUtc: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at_utc'],
      )!,
      updatedAtUtc: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at_utc'],
      )!,
    );
  }

  @override
  $PropertyOwnersTable createAlias(String alias) {
    return $PropertyOwnersTable(attachedDatabase, alias);
  }
}

class PropertyOwner extends DataClass implements Insertable<PropertyOwner> {
  final String id;
  final String name;
  final String phone;
  final String whatsapp;
  final String alternatePhone;
  final String address;
  final String villageOrArea;
  final String district;
  final String notes;
  final DateTime createdAtUtc;
  final DateTime updatedAtUtc;
  const PropertyOwner({
    required this.id,
    required this.name,
    required this.phone,
    required this.whatsapp,
    required this.alternatePhone,
    required this.address,
    required this.villageOrArea,
    required this.district,
    required this.notes,
    required this.createdAtUtc,
    required this.updatedAtUtc,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['name'] = Variable<String>(name);
    map['phone'] = Variable<String>(phone);
    map['whatsapp'] = Variable<String>(whatsapp);
    map['alternate_phone'] = Variable<String>(alternatePhone);
    map['address'] = Variable<String>(address);
    map['village_or_area'] = Variable<String>(villageOrArea);
    map['district'] = Variable<String>(district);
    map['notes'] = Variable<String>(notes);
    map['created_at_utc'] = Variable<DateTime>(createdAtUtc);
    map['updated_at_utc'] = Variable<DateTime>(updatedAtUtc);
    return map;
  }

  PropertyOwnersCompanion toCompanion(bool nullToAbsent) {
    return PropertyOwnersCompanion(
      id: Value(id),
      name: Value(name),
      phone: Value(phone),
      whatsapp: Value(whatsapp),
      alternatePhone: Value(alternatePhone),
      address: Value(address),
      villageOrArea: Value(villageOrArea),
      district: Value(district),
      notes: Value(notes),
      createdAtUtc: Value(createdAtUtc),
      updatedAtUtc: Value(updatedAtUtc),
    );
  }

  factory PropertyOwner.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return PropertyOwner(
      id: serializer.fromJson<String>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      phone: serializer.fromJson<String>(json['phone']),
      whatsapp: serializer.fromJson<String>(json['whatsapp']),
      alternatePhone: serializer.fromJson<String>(json['alternatePhone']),
      address: serializer.fromJson<String>(json['address']),
      villageOrArea: serializer.fromJson<String>(json['villageOrArea']),
      district: serializer.fromJson<String>(json['district']),
      notes: serializer.fromJson<String>(json['notes']),
      createdAtUtc: serializer.fromJson<DateTime>(json['createdAtUtc']),
      updatedAtUtc: serializer.fromJson<DateTime>(json['updatedAtUtc']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'name': serializer.toJson<String>(name),
      'phone': serializer.toJson<String>(phone),
      'whatsapp': serializer.toJson<String>(whatsapp),
      'alternatePhone': serializer.toJson<String>(alternatePhone),
      'address': serializer.toJson<String>(address),
      'villageOrArea': serializer.toJson<String>(villageOrArea),
      'district': serializer.toJson<String>(district),
      'notes': serializer.toJson<String>(notes),
      'createdAtUtc': serializer.toJson<DateTime>(createdAtUtc),
      'updatedAtUtc': serializer.toJson<DateTime>(updatedAtUtc),
    };
  }

  PropertyOwner copyWith({
    String? id,
    String? name,
    String? phone,
    String? whatsapp,
    String? alternatePhone,
    String? address,
    String? villageOrArea,
    String? district,
    String? notes,
    DateTime? createdAtUtc,
    DateTime? updatedAtUtc,
  }) => PropertyOwner(
    id: id ?? this.id,
    name: name ?? this.name,
    phone: phone ?? this.phone,
    whatsapp: whatsapp ?? this.whatsapp,
    alternatePhone: alternatePhone ?? this.alternatePhone,
    address: address ?? this.address,
    villageOrArea: villageOrArea ?? this.villageOrArea,
    district: district ?? this.district,
    notes: notes ?? this.notes,
    createdAtUtc: createdAtUtc ?? this.createdAtUtc,
    updatedAtUtc: updatedAtUtc ?? this.updatedAtUtc,
  );
  PropertyOwner copyWithCompanion(PropertyOwnersCompanion data) {
    return PropertyOwner(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      phone: data.phone.present ? data.phone.value : this.phone,
      whatsapp: data.whatsapp.present ? data.whatsapp.value : this.whatsapp,
      alternatePhone: data.alternatePhone.present
          ? data.alternatePhone.value
          : this.alternatePhone,
      address: data.address.present ? data.address.value : this.address,
      villageOrArea: data.villageOrArea.present
          ? data.villageOrArea.value
          : this.villageOrArea,
      district: data.district.present ? data.district.value : this.district,
      notes: data.notes.present ? data.notes.value : this.notes,
      createdAtUtc: data.createdAtUtc.present
          ? data.createdAtUtc.value
          : this.createdAtUtc,
      updatedAtUtc: data.updatedAtUtc.present
          ? data.updatedAtUtc.value
          : this.updatedAtUtc,
    );
  }

  @override
  String toString() {
    return (StringBuffer('PropertyOwner(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('phone: $phone, ')
          ..write('whatsapp: $whatsapp, ')
          ..write('alternatePhone: $alternatePhone, ')
          ..write('address: $address, ')
          ..write('villageOrArea: $villageOrArea, ')
          ..write('district: $district, ')
          ..write('notes: $notes, ')
          ..write('createdAtUtc: $createdAtUtc, ')
          ..write('updatedAtUtc: $updatedAtUtc')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    name,
    phone,
    whatsapp,
    alternatePhone,
    address,
    villageOrArea,
    district,
    notes,
    createdAtUtc,
    updatedAtUtc,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is PropertyOwner &&
          other.id == this.id &&
          other.name == this.name &&
          other.phone == this.phone &&
          other.whatsapp == this.whatsapp &&
          other.alternatePhone == this.alternatePhone &&
          other.address == this.address &&
          other.villageOrArea == this.villageOrArea &&
          other.district == this.district &&
          other.notes == this.notes &&
          other.createdAtUtc == this.createdAtUtc &&
          other.updatedAtUtc == this.updatedAtUtc);
}

class PropertyOwnersCompanion extends UpdateCompanion<PropertyOwner> {
  final Value<String> id;
  final Value<String> name;
  final Value<String> phone;
  final Value<String> whatsapp;
  final Value<String> alternatePhone;
  final Value<String> address;
  final Value<String> villageOrArea;
  final Value<String> district;
  final Value<String> notes;
  final Value<DateTime> createdAtUtc;
  final Value<DateTime> updatedAtUtc;
  final Value<int> rowid;
  const PropertyOwnersCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.phone = const Value.absent(),
    this.whatsapp = const Value.absent(),
    this.alternatePhone = const Value.absent(),
    this.address = const Value.absent(),
    this.villageOrArea = const Value.absent(),
    this.district = const Value.absent(),
    this.notes = const Value.absent(),
    this.createdAtUtc = const Value.absent(),
    this.updatedAtUtc = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  PropertyOwnersCompanion.insert({
    required String id,
    required String name,
    this.phone = const Value.absent(),
    this.whatsapp = const Value.absent(),
    this.alternatePhone = const Value.absent(),
    this.address = const Value.absent(),
    this.villageOrArea = const Value.absent(),
    this.district = const Value.absent(),
    this.notes = const Value.absent(),
    required DateTime createdAtUtc,
    required DateTime updatedAtUtc,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       name = Value(name),
       createdAtUtc = Value(createdAtUtc),
       updatedAtUtc = Value(updatedAtUtc);
  static Insertable<PropertyOwner> custom({
    Expression<String>? id,
    Expression<String>? name,
    Expression<String>? phone,
    Expression<String>? whatsapp,
    Expression<String>? alternatePhone,
    Expression<String>? address,
    Expression<String>? villageOrArea,
    Expression<String>? district,
    Expression<String>? notes,
    Expression<DateTime>? createdAtUtc,
    Expression<DateTime>? updatedAtUtc,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (phone != null) 'phone': phone,
      if (whatsapp != null) 'whatsapp': whatsapp,
      if (alternatePhone != null) 'alternate_phone': alternatePhone,
      if (address != null) 'address': address,
      if (villageOrArea != null) 'village_or_area': villageOrArea,
      if (district != null) 'district': district,
      if (notes != null) 'notes': notes,
      if (createdAtUtc != null) 'created_at_utc': createdAtUtc,
      if (updatedAtUtc != null) 'updated_at_utc': updatedAtUtc,
      if (rowid != null) 'rowid': rowid,
    });
  }

  PropertyOwnersCompanion copyWith({
    Value<String>? id,
    Value<String>? name,
    Value<String>? phone,
    Value<String>? whatsapp,
    Value<String>? alternatePhone,
    Value<String>? address,
    Value<String>? villageOrArea,
    Value<String>? district,
    Value<String>? notes,
    Value<DateTime>? createdAtUtc,
    Value<DateTime>? updatedAtUtc,
    Value<int>? rowid,
  }) {
    return PropertyOwnersCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      phone: phone ?? this.phone,
      whatsapp: whatsapp ?? this.whatsapp,
      alternatePhone: alternatePhone ?? this.alternatePhone,
      address: address ?? this.address,
      villageOrArea: villageOrArea ?? this.villageOrArea,
      district: district ?? this.district,
      notes: notes ?? this.notes,
      createdAtUtc: createdAtUtc ?? this.createdAtUtc,
      updatedAtUtc: updatedAtUtc ?? this.updatedAtUtc,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (phone.present) {
      map['phone'] = Variable<String>(phone.value);
    }
    if (whatsapp.present) {
      map['whatsapp'] = Variable<String>(whatsapp.value);
    }
    if (alternatePhone.present) {
      map['alternate_phone'] = Variable<String>(alternatePhone.value);
    }
    if (address.present) {
      map['address'] = Variable<String>(address.value);
    }
    if (villageOrArea.present) {
      map['village_or_area'] = Variable<String>(villageOrArea.value);
    }
    if (district.present) {
      map['district'] = Variable<String>(district.value);
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    if (createdAtUtc.present) {
      map['created_at_utc'] = Variable<DateTime>(createdAtUtc.value);
    }
    if (updatedAtUtc.present) {
      map['updated_at_utc'] = Variable<DateTime>(updatedAtUtc.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('PropertyOwnersCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('phone: $phone, ')
          ..write('whatsapp: $whatsapp, ')
          ..write('alternatePhone: $alternatePhone, ')
          ..write('address: $address, ')
          ..write('villageOrArea: $villageOrArea, ')
          ..write('district: $district, ')
          ..write('notes: $notes, ')
          ..write('createdAtUtc: $createdAtUtc, ')
          ..write('updatedAtUtc: $updatedAtUtc, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $PropertyOwnerLinksTable extends PropertyOwnerLinks
    with TableInfo<$PropertyOwnerLinksTable, PropertyOwnerLink> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $PropertyOwnerLinksTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _propertyIdMeta = const VerificationMeta(
    'propertyId',
  );
  @override
  late final GeneratedColumn<String> propertyId = GeneratedColumn<String>(
    'property_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES properties (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _ownerIdMeta = const VerificationMeta(
    'ownerId',
  );
  @override
  late final GeneratedColumn<String> ownerId = GeneratedColumn<String>(
    'owner_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES property_owners (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _isPrimaryMeta = const VerificationMeta(
    'isPrimary',
  );
  @override
  late final GeneratedColumn<bool> isPrimary = GeneratedColumn<bool>(
    'is_primary',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_primary" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  @override
  List<GeneratedColumn> get $columns => [id, propertyId, ownerId, isPrimary];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'property_owner_links';
  @override
  VerificationContext validateIntegrity(
    Insertable<PropertyOwnerLink> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('property_id')) {
      context.handle(
        _propertyIdMeta,
        propertyId.isAcceptableOrUnknown(data['property_id']!, _propertyIdMeta),
      );
    } else if (isInserting) {
      context.missing(_propertyIdMeta);
    }
    if (data.containsKey('owner_id')) {
      context.handle(
        _ownerIdMeta,
        ownerId.isAcceptableOrUnknown(data['owner_id']!, _ownerIdMeta),
      );
    } else if (isInserting) {
      context.missing(_ownerIdMeta);
    }
    if (data.containsKey('is_primary')) {
      context.handle(
        _isPrimaryMeta,
        isPrimary.isAcceptableOrUnknown(data['is_primary']!, _isPrimaryMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  List<Set<GeneratedColumn>> get uniqueKeys => [
    {propertyId, ownerId},
  ];
  @override
  PropertyOwnerLink map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return PropertyOwnerLink(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      propertyId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}property_id'],
      )!,
      ownerId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}owner_id'],
      )!,
      isPrimary: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_primary'],
      )!,
    );
  }

  @override
  $PropertyOwnerLinksTable createAlias(String alias) {
    return $PropertyOwnerLinksTable(attachedDatabase, alias);
  }
}

class PropertyOwnerLink extends DataClass
    implements Insertable<PropertyOwnerLink> {
  final String id;
  final String propertyId;
  final String ownerId;
  final bool isPrimary;
  const PropertyOwnerLink({
    required this.id,
    required this.propertyId,
    required this.ownerId,
    required this.isPrimary,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['property_id'] = Variable<String>(propertyId);
    map['owner_id'] = Variable<String>(ownerId);
    map['is_primary'] = Variable<bool>(isPrimary);
    return map;
  }

  PropertyOwnerLinksCompanion toCompanion(bool nullToAbsent) {
    return PropertyOwnerLinksCompanion(
      id: Value(id),
      propertyId: Value(propertyId),
      ownerId: Value(ownerId),
      isPrimary: Value(isPrimary),
    );
  }

  factory PropertyOwnerLink.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return PropertyOwnerLink(
      id: serializer.fromJson<String>(json['id']),
      propertyId: serializer.fromJson<String>(json['propertyId']),
      ownerId: serializer.fromJson<String>(json['ownerId']),
      isPrimary: serializer.fromJson<bool>(json['isPrimary']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'propertyId': serializer.toJson<String>(propertyId),
      'ownerId': serializer.toJson<String>(ownerId),
      'isPrimary': serializer.toJson<bool>(isPrimary),
    };
  }

  PropertyOwnerLink copyWith({
    String? id,
    String? propertyId,
    String? ownerId,
    bool? isPrimary,
  }) => PropertyOwnerLink(
    id: id ?? this.id,
    propertyId: propertyId ?? this.propertyId,
    ownerId: ownerId ?? this.ownerId,
    isPrimary: isPrimary ?? this.isPrimary,
  );
  PropertyOwnerLink copyWithCompanion(PropertyOwnerLinksCompanion data) {
    return PropertyOwnerLink(
      id: data.id.present ? data.id.value : this.id,
      propertyId: data.propertyId.present
          ? data.propertyId.value
          : this.propertyId,
      ownerId: data.ownerId.present ? data.ownerId.value : this.ownerId,
      isPrimary: data.isPrimary.present ? data.isPrimary.value : this.isPrimary,
    );
  }

  @override
  String toString() {
    return (StringBuffer('PropertyOwnerLink(')
          ..write('id: $id, ')
          ..write('propertyId: $propertyId, ')
          ..write('ownerId: $ownerId, ')
          ..write('isPrimary: $isPrimary')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, propertyId, ownerId, isPrimary);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is PropertyOwnerLink &&
          other.id == this.id &&
          other.propertyId == this.propertyId &&
          other.ownerId == this.ownerId &&
          other.isPrimary == this.isPrimary);
}

class PropertyOwnerLinksCompanion extends UpdateCompanion<PropertyOwnerLink> {
  final Value<String> id;
  final Value<String> propertyId;
  final Value<String> ownerId;
  final Value<bool> isPrimary;
  final Value<int> rowid;
  const PropertyOwnerLinksCompanion({
    this.id = const Value.absent(),
    this.propertyId = const Value.absent(),
    this.ownerId = const Value.absent(),
    this.isPrimary = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  PropertyOwnerLinksCompanion.insert({
    required String id,
    required String propertyId,
    required String ownerId,
    this.isPrimary = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       propertyId = Value(propertyId),
       ownerId = Value(ownerId);
  static Insertable<PropertyOwnerLink> custom({
    Expression<String>? id,
    Expression<String>? propertyId,
    Expression<String>? ownerId,
    Expression<bool>? isPrimary,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (propertyId != null) 'property_id': propertyId,
      if (ownerId != null) 'owner_id': ownerId,
      if (isPrimary != null) 'is_primary': isPrimary,
      if (rowid != null) 'rowid': rowid,
    });
  }

  PropertyOwnerLinksCompanion copyWith({
    Value<String>? id,
    Value<String>? propertyId,
    Value<String>? ownerId,
    Value<bool>? isPrimary,
    Value<int>? rowid,
  }) {
    return PropertyOwnerLinksCompanion(
      id: id ?? this.id,
      propertyId: propertyId ?? this.propertyId,
      ownerId: ownerId ?? this.ownerId,
      isPrimary: isPrimary ?? this.isPrimary,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (propertyId.present) {
      map['property_id'] = Variable<String>(propertyId.value);
    }
    if (ownerId.present) {
      map['owner_id'] = Variable<String>(ownerId.value);
    }
    if (isPrimary.present) {
      map['is_primary'] = Variable<bool>(isPrimary.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('PropertyOwnerLinksCompanion(')
          ..write('id: $id, ')
          ..write('propertyId: $propertyId, ')
          ..write('ownerId: $ownerId, ')
          ..write('isPrimary: $isPrimary, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $PropertyMediaTable extends PropertyMedia
    with TableInfo<$PropertyMediaTable, PropertyMediaData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $PropertyMediaTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _propertyIdMeta = const VerificationMeta(
    'propertyId',
  );
  @override
  late final GeneratedColumn<String> propertyId = GeneratedColumn<String>(
    'property_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES properties (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _mediaTypeMeta = const VerificationMeta(
    'mediaType',
  );
  @override
  late final GeneratedColumn<String> mediaType = GeneratedColumn<String>(
    'media_type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _relativePathMeta = const VerificationMeta(
    'relativePath',
  );
  @override
  late final GeneratedColumn<String> relativePath = GeneratedColumn<String>(
    'relative_path',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _thumbnailPathMeta = const VerificationMeta(
    'thumbnailPath',
  );
  @override
  late final GeneratedColumn<String> thumbnailPath = GeneratedColumn<String>(
    'thumbnail_path',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _fileNameMeta = const VerificationMeta(
    'fileName',
  );
  @override
  late final GeneratedColumn<String> fileName = GeneratedColumn<String>(
    'file_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _mimeTypeMeta = const VerificationMeta(
    'mimeType',
  );
  @override
  late final GeneratedColumn<String> mimeType = GeneratedColumn<String>(
    'mime_type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _documentTypeLabelMeta = const VerificationMeta(
    'documentTypeLabel',
  );
  @override
  late final GeneratedColumn<String> documentTypeLabel =
      GeneratedColumn<String>(
        'document_type_label',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
        defaultValue: const Constant(''),
      );
  static const VerificationMeta _captionMeta = const VerificationMeta(
    'caption',
  );
  @override
  late final GeneratedColumn<String> caption = GeneratedColumn<String>(
    'caption',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _sizeBytesMeta = const VerificationMeta(
    'sizeBytes',
  );
  @override
  late final GeneratedColumn<int> sizeBytes = GeneratedColumn<int>(
    'size_bytes',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _durationMsMeta = const VerificationMeta(
    'durationMs',
  );
  @override
  late final GeneratedColumn<int> durationMs = GeneratedColumn<int>(
    'duration_ms',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _sortOrderMeta = const VerificationMeta(
    'sortOrder',
  );
  @override
  late final GeneratedColumn<int> sortOrder = GeneratedColumn<int>(
    'sort_order',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _isCoverMeta = const VerificationMeta(
    'isCover',
  );
  @override
  late final GeneratedColumn<bool> isCover = GeneratedColumn<bool>(
    'is_cover',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_cover" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _createdAtUtcMeta = const VerificationMeta(
    'createdAtUtc',
  );
  @override
  late final GeneratedColumn<DateTime> createdAtUtc = GeneratedColumn<DateTime>(
    'created_at_utc',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    propertyId,
    mediaType,
    relativePath,
    thumbnailPath,
    fileName,
    mimeType,
    documentTypeLabel,
    caption,
    sizeBytes,
    durationMs,
    sortOrder,
    isCover,
    createdAtUtc,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'property_media';
  @override
  VerificationContext validateIntegrity(
    Insertable<PropertyMediaData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('property_id')) {
      context.handle(
        _propertyIdMeta,
        propertyId.isAcceptableOrUnknown(data['property_id']!, _propertyIdMeta),
      );
    } else if (isInserting) {
      context.missing(_propertyIdMeta);
    }
    if (data.containsKey('media_type')) {
      context.handle(
        _mediaTypeMeta,
        mediaType.isAcceptableOrUnknown(data['media_type']!, _mediaTypeMeta),
      );
    } else if (isInserting) {
      context.missing(_mediaTypeMeta);
    }
    if (data.containsKey('relative_path')) {
      context.handle(
        _relativePathMeta,
        relativePath.isAcceptableOrUnknown(
          data['relative_path']!,
          _relativePathMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_relativePathMeta);
    }
    if (data.containsKey('thumbnail_path')) {
      context.handle(
        _thumbnailPathMeta,
        thumbnailPath.isAcceptableOrUnknown(
          data['thumbnail_path']!,
          _thumbnailPathMeta,
        ),
      );
    }
    if (data.containsKey('file_name')) {
      context.handle(
        _fileNameMeta,
        fileName.isAcceptableOrUnknown(data['file_name']!, _fileNameMeta),
      );
    } else if (isInserting) {
      context.missing(_fileNameMeta);
    }
    if (data.containsKey('mime_type')) {
      context.handle(
        _mimeTypeMeta,
        mimeType.isAcceptableOrUnknown(data['mime_type']!, _mimeTypeMeta),
      );
    } else if (isInserting) {
      context.missing(_mimeTypeMeta);
    }
    if (data.containsKey('document_type_label')) {
      context.handle(
        _documentTypeLabelMeta,
        documentTypeLabel.isAcceptableOrUnknown(
          data['document_type_label']!,
          _documentTypeLabelMeta,
        ),
      );
    }
    if (data.containsKey('caption')) {
      context.handle(
        _captionMeta,
        caption.isAcceptableOrUnknown(data['caption']!, _captionMeta),
      );
    }
    if (data.containsKey('size_bytes')) {
      context.handle(
        _sizeBytesMeta,
        sizeBytes.isAcceptableOrUnknown(data['size_bytes']!, _sizeBytesMeta),
      );
    }
    if (data.containsKey('duration_ms')) {
      context.handle(
        _durationMsMeta,
        durationMs.isAcceptableOrUnknown(data['duration_ms']!, _durationMsMeta),
      );
    }
    if (data.containsKey('sort_order')) {
      context.handle(
        _sortOrderMeta,
        sortOrder.isAcceptableOrUnknown(data['sort_order']!, _sortOrderMeta),
      );
    }
    if (data.containsKey('is_cover')) {
      context.handle(
        _isCoverMeta,
        isCover.isAcceptableOrUnknown(data['is_cover']!, _isCoverMeta),
      );
    }
    if (data.containsKey('created_at_utc')) {
      context.handle(
        _createdAtUtcMeta,
        createdAtUtc.isAcceptableOrUnknown(
          data['created_at_utc']!,
          _createdAtUtcMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_createdAtUtcMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  PropertyMediaData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return PropertyMediaData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      propertyId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}property_id'],
      )!,
      mediaType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}media_type'],
      )!,
      relativePath: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}relative_path'],
      )!,
      thumbnailPath: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}thumbnail_path'],
      )!,
      fileName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}file_name'],
      )!,
      mimeType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}mime_type'],
      )!,
      documentTypeLabel: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}document_type_label'],
      )!,
      caption: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}caption'],
      )!,
      sizeBytes: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}size_bytes'],
      )!,
      durationMs: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}duration_ms'],
      )!,
      sortOrder: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}sort_order'],
      )!,
      isCover: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_cover'],
      )!,
      createdAtUtc: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at_utc'],
      )!,
    );
  }

  @override
  $PropertyMediaTable createAlias(String alias) {
    return $PropertyMediaTable(attachedDatabase, alias);
  }
}

class PropertyMediaData extends DataClass
    implements Insertable<PropertyMediaData> {
  final String id;
  final String propertyId;
  final String mediaType;
  final String relativePath;
  final String thumbnailPath;
  final String fileName;
  final String mimeType;
  final String documentTypeLabel;
  final String caption;
  final int sizeBytes;
  final int durationMs;
  final int sortOrder;
  final bool isCover;
  final DateTime createdAtUtc;
  const PropertyMediaData({
    required this.id,
    required this.propertyId,
    required this.mediaType,
    required this.relativePath,
    required this.thumbnailPath,
    required this.fileName,
    required this.mimeType,
    required this.documentTypeLabel,
    required this.caption,
    required this.sizeBytes,
    required this.durationMs,
    required this.sortOrder,
    required this.isCover,
    required this.createdAtUtc,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['property_id'] = Variable<String>(propertyId);
    map['media_type'] = Variable<String>(mediaType);
    map['relative_path'] = Variable<String>(relativePath);
    map['thumbnail_path'] = Variable<String>(thumbnailPath);
    map['file_name'] = Variable<String>(fileName);
    map['mime_type'] = Variable<String>(mimeType);
    map['document_type_label'] = Variable<String>(documentTypeLabel);
    map['caption'] = Variable<String>(caption);
    map['size_bytes'] = Variable<int>(sizeBytes);
    map['duration_ms'] = Variable<int>(durationMs);
    map['sort_order'] = Variable<int>(sortOrder);
    map['is_cover'] = Variable<bool>(isCover);
    map['created_at_utc'] = Variable<DateTime>(createdAtUtc);
    return map;
  }

  PropertyMediaCompanion toCompanion(bool nullToAbsent) {
    return PropertyMediaCompanion(
      id: Value(id),
      propertyId: Value(propertyId),
      mediaType: Value(mediaType),
      relativePath: Value(relativePath),
      thumbnailPath: Value(thumbnailPath),
      fileName: Value(fileName),
      mimeType: Value(mimeType),
      documentTypeLabel: Value(documentTypeLabel),
      caption: Value(caption),
      sizeBytes: Value(sizeBytes),
      durationMs: Value(durationMs),
      sortOrder: Value(sortOrder),
      isCover: Value(isCover),
      createdAtUtc: Value(createdAtUtc),
    );
  }

  factory PropertyMediaData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return PropertyMediaData(
      id: serializer.fromJson<String>(json['id']),
      propertyId: serializer.fromJson<String>(json['propertyId']),
      mediaType: serializer.fromJson<String>(json['mediaType']),
      relativePath: serializer.fromJson<String>(json['relativePath']),
      thumbnailPath: serializer.fromJson<String>(json['thumbnailPath']),
      fileName: serializer.fromJson<String>(json['fileName']),
      mimeType: serializer.fromJson<String>(json['mimeType']),
      documentTypeLabel: serializer.fromJson<String>(json['documentTypeLabel']),
      caption: serializer.fromJson<String>(json['caption']),
      sizeBytes: serializer.fromJson<int>(json['sizeBytes']),
      durationMs: serializer.fromJson<int>(json['durationMs']),
      sortOrder: serializer.fromJson<int>(json['sortOrder']),
      isCover: serializer.fromJson<bool>(json['isCover']),
      createdAtUtc: serializer.fromJson<DateTime>(json['createdAtUtc']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'propertyId': serializer.toJson<String>(propertyId),
      'mediaType': serializer.toJson<String>(mediaType),
      'relativePath': serializer.toJson<String>(relativePath),
      'thumbnailPath': serializer.toJson<String>(thumbnailPath),
      'fileName': serializer.toJson<String>(fileName),
      'mimeType': serializer.toJson<String>(mimeType),
      'documentTypeLabel': serializer.toJson<String>(documentTypeLabel),
      'caption': serializer.toJson<String>(caption),
      'sizeBytes': serializer.toJson<int>(sizeBytes),
      'durationMs': serializer.toJson<int>(durationMs),
      'sortOrder': serializer.toJson<int>(sortOrder),
      'isCover': serializer.toJson<bool>(isCover),
      'createdAtUtc': serializer.toJson<DateTime>(createdAtUtc),
    };
  }

  PropertyMediaData copyWith({
    String? id,
    String? propertyId,
    String? mediaType,
    String? relativePath,
    String? thumbnailPath,
    String? fileName,
    String? mimeType,
    String? documentTypeLabel,
    String? caption,
    int? sizeBytes,
    int? durationMs,
    int? sortOrder,
    bool? isCover,
    DateTime? createdAtUtc,
  }) => PropertyMediaData(
    id: id ?? this.id,
    propertyId: propertyId ?? this.propertyId,
    mediaType: mediaType ?? this.mediaType,
    relativePath: relativePath ?? this.relativePath,
    thumbnailPath: thumbnailPath ?? this.thumbnailPath,
    fileName: fileName ?? this.fileName,
    mimeType: mimeType ?? this.mimeType,
    documentTypeLabel: documentTypeLabel ?? this.documentTypeLabel,
    caption: caption ?? this.caption,
    sizeBytes: sizeBytes ?? this.sizeBytes,
    durationMs: durationMs ?? this.durationMs,
    sortOrder: sortOrder ?? this.sortOrder,
    isCover: isCover ?? this.isCover,
    createdAtUtc: createdAtUtc ?? this.createdAtUtc,
  );
  PropertyMediaData copyWithCompanion(PropertyMediaCompanion data) {
    return PropertyMediaData(
      id: data.id.present ? data.id.value : this.id,
      propertyId: data.propertyId.present
          ? data.propertyId.value
          : this.propertyId,
      mediaType: data.mediaType.present ? data.mediaType.value : this.mediaType,
      relativePath: data.relativePath.present
          ? data.relativePath.value
          : this.relativePath,
      thumbnailPath: data.thumbnailPath.present
          ? data.thumbnailPath.value
          : this.thumbnailPath,
      fileName: data.fileName.present ? data.fileName.value : this.fileName,
      mimeType: data.mimeType.present ? data.mimeType.value : this.mimeType,
      documentTypeLabel: data.documentTypeLabel.present
          ? data.documentTypeLabel.value
          : this.documentTypeLabel,
      caption: data.caption.present ? data.caption.value : this.caption,
      sizeBytes: data.sizeBytes.present ? data.sizeBytes.value : this.sizeBytes,
      durationMs: data.durationMs.present
          ? data.durationMs.value
          : this.durationMs,
      sortOrder: data.sortOrder.present ? data.sortOrder.value : this.sortOrder,
      isCover: data.isCover.present ? data.isCover.value : this.isCover,
      createdAtUtc: data.createdAtUtc.present
          ? data.createdAtUtc.value
          : this.createdAtUtc,
    );
  }

  @override
  String toString() {
    return (StringBuffer('PropertyMediaData(')
          ..write('id: $id, ')
          ..write('propertyId: $propertyId, ')
          ..write('mediaType: $mediaType, ')
          ..write('relativePath: $relativePath, ')
          ..write('thumbnailPath: $thumbnailPath, ')
          ..write('fileName: $fileName, ')
          ..write('mimeType: $mimeType, ')
          ..write('documentTypeLabel: $documentTypeLabel, ')
          ..write('caption: $caption, ')
          ..write('sizeBytes: $sizeBytes, ')
          ..write('durationMs: $durationMs, ')
          ..write('sortOrder: $sortOrder, ')
          ..write('isCover: $isCover, ')
          ..write('createdAtUtc: $createdAtUtc')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    propertyId,
    mediaType,
    relativePath,
    thumbnailPath,
    fileName,
    mimeType,
    documentTypeLabel,
    caption,
    sizeBytes,
    durationMs,
    sortOrder,
    isCover,
    createdAtUtc,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is PropertyMediaData &&
          other.id == this.id &&
          other.propertyId == this.propertyId &&
          other.mediaType == this.mediaType &&
          other.relativePath == this.relativePath &&
          other.thumbnailPath == this.thumbnailPath &&
          other.fileName == this.fileName &&
          other.mimeType == this.mimeType &&
          other.documentTypeLabel == this.documentTypeLabel &&
          other.caption == this.caption &&
          other.sizeBytes == this.sizeBytes &&
          other.durationMs == this.durationMs &&
          other.sortOrder == this.sortOrder &&
          other.isCover == this.isCover &&
          other.createdAtUtc == this.createdAtUtc);
}

class PropertyMediaCompanion extends UpdateCompanion<PropertyMediaData> {
  final Value<String> id;
  final Value<String> propertyId;
  final Value<String> mediaType;
  final Value<String> relativePath;
  final Value<String> thumbnailPath;
  final Value<String> fileName;
  final Value<String> mimeType;
  final Value<String> documentTypeLabel;
  final Value<String> caption;
  final Value<int> sizeBytes;
  final Value<int> durationMs;
  final Value<int> sortOrder;
  final Value<bool> isCover;
  final Value<DateTime> createdAtUtc;
  final Value<int> rowid;
  const PropertyMediaCompanion({
    this.id = const Value.absent(),
    this.propertyId = const Value.absent(),
    this.mediaType = const Value.absent(),
    this.relativePath = const Value.absent(),
    this.thumbnailPath = const Value.absent(),
    this.fileName = const Value.absent(),
    this.mimeType = const Value.absent(),
    this.documentTypeLabel = const Value.absent(),
    this.caption = const Value.absent(),
    this.sizeBytes = const Value.absent(),
    this.durationMs = const Value.absent(),
    this.sortOrder = const Value.absent(),
    this.isCover = const Value.absent(),
    this.createdAtUtc = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  PropertyMediaCompanion.insert({
    required String id,
    required String propertyId,
    required String mediaType,
    required String relativePath,
    this.thumbnailPath = const Value.absent(),
    required String fileName,
    required String mimeType,
    this.documentTypeLabel = const Value.absent(),
    this.caption = const Value.absent(),
    this.sizeBytes = const Value.absent(),
    this.durationMs = const Value.absent(),
    this.sortOrder = const Value.absent(),
    this.isCover = const Value.absent(),
    required DateTime createdAtUtc,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       propertyId = Value(propertyId),
       mediaType = Value(mediaType),
       relativePath = Value(relativePath),
       fileName = Value(fileName),
       mimeType = Value(mimeType),
       createdAtUtc = Value(createdAtUtc);
  static Insertable<PropertyMediaData> custom({
    Expression<String>? id,
    Expression<String>? propertyId,
    Expression<String>? mediaType,
    Expression<String>? relativePath,
    Expression<String>? thumbnailPath,
    Expression<String>? fileName,
    Expression<String>? mimeType,
    Expression<String>? documentTypeLabel,
    Expression<String>? caption,
    Expression<int>? sizeBytes,
    Expression<int>? durationMs,
    Expression<int>? sortOrder,
    Expression<bool>? isCover,
    Expression<DateTime>? createdAtUtc,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (propertyId != null) 'property_id': propertyId,
      if (mediaType != null) 'media_type': mediaType,
      if (relativePath != null) 'relative_path': relativePath,
      if (thumbnailPath != null) 'thumbnail_path': thumbnailPath,
      if (fileName != null) 'file_name': fileName,
      if (mimeType != null) 'mime_type': mimeType,
      if (documentTypeLabel != null) 'document_type_label': documentTypeLabel,
      if (caption != null) 'caption': caption,
      if (sizeBytes != null) 'size_bytes': sizeBytes,
      if (durationMs != null) 'duration_ms': durationMs,
      if (sortOrder != null) 'sort_order': sortOrder,
      if (isCover != null) 'is_cover': isCover,
      if (createdAtUtc != null) 'created_at_utc': createdAtUtc,
      if (rowid != null) 'rowid': rowid,
    });
  }

  PropertyMediaCompanion copyWith({
    Value<String>? id,
    Value<String>? propertyId,
    Value<String>? mediaType,
    Value<String>? relativePath,
    Value<String>? thumbnailPath,
    Value<String>? fileName,
    Value<String>? mimeType,
    Value<String>? documentTypeLabel,
    Value<String>? caption,
    Value<int>? sizeBytes,
    Value<int>? durationMs,
    Value<int>? sortOrder,
    Value<bool>? isCover,
    Value<DateTime>? createdAtUtc,
    Value<int>? rowid,
  }) {
    return PropertyMediaCompanion(
      id: id ?? this.id,
      propertyId: propertyId ?? this.propertyId,
      mediaType: mediaType ?? this.mediaType,
      relativePath: relativePath ?? this.relativePath,
      thumbnailPath: thumbnailPath ?? this.thumbnailPath,
      fileName: fileName ?? this.fileName,
      mimeType: mimeType ?? this.mimeType,
      documentTypeLabel: documentTypeLabel ?? this.documentTypeLabel,
      caption: caption ?? this.caption,
      sizeBytes: sizeBytes ?? this.sizeBytes,
      durationMs: durationMs ?? this.durationMs,
      sortOrder: sortOrder ?? this.sortOrder,
      isCover: isCover ?? this.isCover,
      createdAtUtc: createdAtUtc ?? this.createdAtUtc,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (propertyId.present) {
      map['property_id'] = Variable<String>(propertyId.value);
    }
    if (mediaType.present) {
      map['media_type'] = Variable<String>(mediaType.value);
    }
    if (relativePath.present) {
      map['relative_path'] = Variable<String>(relativePath.value);
    }
    if (thumbnailPath.present) {
      map['thumbnail_path'] = Variable<String>(thumbnailPath.value);
    }
    if (fileName.present) {
      map['file_name'] = Variable<String>(fileName.value);
    }
    if (mimeType.present) {
      map['mime_type'] = Variable<String>(mimeType.value);
    }
    if (documentTypeLabel.present) {
      map['document_type_label'] = Variable<String>(documentTypeLabel.value);
    }
    if (caption.present) {
      map['caption'] = Variable<String>(caption.value);
    }
    if (sizeBytes.present) {
      map['size_bytes'] = Variable<int>(sizeBytes.value);
    }
    if (durationMs.present) {
      map['duration_ms'] = Variable<int>(durationMs.value);
    }
    if (sortOrder.present) {
      map['sort_order'] = Variable<int>(sortOrder.value);
    }
    if (isCover.present) {
      map['is_cover'] = Variable<bool>(isCover.value);
    }
    if (createdAtUtc.present) {
      map['created_at_utc'] = Variable<DateTime>(createdAtUtc.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('PropertyMediaCompanion(')
          ..write('id: $id, ')
          ..write('propertyId: $propertyId, ')
          ..write('mediaType: $mediaType, ')
          ..write('relativePath: $relativePath, ')
          ..write('thumbnailPath: $thumbnailPath, ')
          ..write('fileName: $fileName, ')
          ..write('mimeType: $mimeType, ')
          ..write('documentTypeLabel: $documentTypeLabel, ')
          ..write('caption: $caption, ')
          ..write('sizeBytes: $sizeBytes, ')
          ..write('durationMs: $durationMs, ')
          ..write('sortOrder: $sortOrder, ')
          ..write('isCover: $isCover, ')
          ..write('createdAtUtc: $createdAtUtc, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $PropertyDocumentsTable extends PropertyDocuments
    with TableInfo<$PropertyDocumentsTable, PropertyDocument> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $PropertyDocumentsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _propertyIdMeta = const VerificationMeta(
    'propertyId',
  );
  @override
  late final GeneratedColumn<String> propertyId = GeneratedColumn<String>(
    'property_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES properties (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _docNameMeta = const VerificationMeta(
    'docName',
  );
  @override
  late final GeneratedColumn<String> docName = GeneratedColumn<String>(
    'doc_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _statusMeta = const VerificationMeta('status');
  @override
  late final GeneratedColumn<String> status = GeneratedColumn<String>(
    'status',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _notesMeta = const VerificationMeta('notes');
  @override
  late final GeneratedColumn<String> notes = GeneratedColumn<String>(
    'notes',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _legalVerificationStatusMeta =
      const VerificationMeta('legalVerificationStatus');
  @override
  late final GeneratedColumn<String> legalVerificationStatus =
      GeneratedColumn<String>(
        'legal_verification_status',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
        defaultValue: const Constant('not_checked'),
      );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    propertyId,
    docName,
    status,
    notes,
    legalVerificationStatus,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'property_documents';
  @override
  VerificationContext validateIntegrity(
    Insertable<PropertyDocument> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('property_id')) {
      context.handle(
        _propertyIdMeta,
        propertyId.isAcceptableOrUnknown(data['property_id']!, _propertyIdMeta),
      );
    } else if (isInserting) {
      context.missing(_propertyIdMeta);
    }
    if (data.containsKey('doc_name')) {
      context.handle(
        _docNameMeta,
        docName.isAcceptableOrUnknown(data['doc_name']!, _docNameMeta),
      );
    } else if (isInserting) {
      context.missing(_docNameMeta);
    }
    if (data.containsKey('status')) {
      context.handle(
        _statusMeta,
        status.isAcceptableOrUnknown(data['status']!, _statusMeta),
      );
    } else if (isInserting) {
      context.missing(_statusMeta);
    }
    if (data.containsKey('notes')) {
      context.handle(
        _notesMeta,
        notes.isAcceptableOrUnknown(data['notes']!, _notesMeta),
      );
    }
    if (data.containsKey('legal_verification_status')) {
      context.handle(
        _legalVerificationStatusMeta,
        legalVerificationStatus.isAcceptableOrUnknown(
          data['legal_verification_status']!,
          _legalVerificationStatusMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  List<Set<GeneratedColumn>> get uniqueKeys => [
    {propertyId, docName},
  ];
  @override
  PropertyDocument map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return PropertyDocument(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      propertyId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}property_id'],
      )!,
      docName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}doc_name'],
      )!,
      status: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}status'],
      )!,
      notes: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}notes'],
      )!,
      legalVerificationStatus: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}legal_verification_status'],
      )!,
    );
  }

  @override
  $PropertyDocumentsTable createAlias(String alias) {
    return $PropertyDocumentsTable(attachedDatabase, alias);
  }
}

class PropertyDocument extends DataClass
    implements Insertable<PropertyDocument> {
  final String id;
  final String propertyId;
  final String docName;
  final String status;
  final String notes;
  final String legalVerificationStatus;
  const PropertyDocument({
    required this.id,
    required this.propertyId,
    required this.docName,
    required this.status,
    required this.notes,
    required this.legalVerificationStatus,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['property_id'] = Variable<String>(propertyId);
    map['doc_name'] = Variable<String>(docName);
    map['status'] = Variable<String>(status);
    map['notes'] = Variable<String>(notes);
    map['legal_verification_status'] = Variable<String>(
      legalVerificationStatus,
    );
    return map;
  }

  PropertyDocumentsCompanion toCompanion(bool nullToAbsent) {
    return PropertyDocumentsCompanion(
      id: Value(id),
      propertyId: Value(propertyId),
      docName: Value(docName),
      status: Value(status),
      notes: Value(notes),
      legalVerificationStatus: Value(legalVerificationStatus),
    );
  }

  factory PropertyDocument.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return PropertyDocument(
      id: serializer.fromJson<String>(json['id']),
      propertyId: serializer.fromJson<String>(json['propertyId']),
      docName: serializer.fromJson<String>(json['docName']),
      status: serializer.fromJson<String>(json['status']),
      notes: serializer.fromJson<String>(json['notes']),
      legalVerificationStatus: serializer.fromJson<String>(
        json['legalVerificationStatus'],
      ),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'propertyId': serializer.toJson<String>(propertyId),
      'docName': serializer.toJson<String>(docName),
      'status': serializer.toJson<String>(status),
      'notes': serializer.toJson<String>(notes),
      'legalVerificationStatus': serializer.toJson<String>(
        legalVerificationStatus,
      ),
    };
  }

  PropertyDocument copyWith({
    String? id,
    String? propertyId,
    String? docName,
    String? status,
    String? notes,
    String? legalVerificationStatus,
  }) => PropertyDocument(
    id: id ?? this.id,
    propertyId: propertyId ?? this.propertyId,
    docName: docName ?? this.docName,
    status: status ?? this.status,
    notes: notes ?? this.notes,
    legalVerificationStatus:
        legalVerificationStatus ?? this.legalVerificationStatus,
  );
  PropertyDocument copyWithCompanion(PropertyDocumentsCompanion data) {
    return PropertyDocument(
      id: data.id.present ? data.id.value : this.id,
      propertyId: data.propertyId.present
          ? data.propertyId.value
          : this.propertyId,
      docName: data.docName.present ? data.docName.value : this.docName,
      status: data.status.present ? data.status.value : this.status,
      notes: data.notes.present ? data.notes.value : this.notes,
      legalVerificationStatus: data.legalVerificationStatus.present
          ? data.legalVerificationStatus.value
          : this.legalVerificationStatus,
    );
  }

  @override
  String toString() {
    return (StringBuffer('PropertyDocument(')
          ..write('id: $id, ')
          ..write('propertyId: $propertyId, ')
          ..write('docName: $docName, ')
          ..write('status: $status, ')
          ..write('notes: $notes, ')
          ..write('legalVerificationStatus: $legalVerificationStatus')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    propertyId,
    docName,
    status,
    notes,
    legalVerificationStatus,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is PropertyDocument &&
          other.id == this.id &&
          other.propertyId == this.propertyId &&
          other.docName == this.docName &&
          other.status == this.status &&
          other.notes == this.notes &&
          other.legalVerificationStatus == this.legalVerificationStatus);
}

class PropertyDocumentsCompanion extends UpdateCompanion<PropertyDocument> {
  final Value<String> id;
  final Value<String> propertyId;
  final Value<String> docName;
  final Value<String> status;
  final Value<String> notes;
  final Value<String> legalVerificationStatus;
  final Value<int> rowid;
  const PropertyDocumentsCompanion({
    this.id = const Value.absent(),
    this.propertyId = const Value.absent(),
    this.docName = const Value.absent(),
    this.status = const Value.absent(),
    this.notes = const Value.absent(),
    this.legalVerificationStatus = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  PropertyDocumentsCompanion.insert({
    required String id,
    required String propertyId,
    required String docName,
    required String status,
    this.notes = const Value.absent(),
    this.legalVerificationStatus = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       propertyId = Value(propertyId),
       docName = Value(docName),
       status = Value(status);
  static Insertable<PropertyDocument> custom({
    Expression<String>? id,
    Expression<String>? propertyId,
    Expression<String>? docName,
    Expression<String>? status,
    Expression<String>? notes,
    Expression<String>? legalVerificationStatus,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (propertyId != null) 'property_id': propertyId,
      if (docName != null) 'doc_name': docName,
      if (status != null) 'status': status,
      if (notes != null) 'notes': notes,
      if (legalVerificationStatus != null)
        'legal_verification_status': legalVerificationStatus,
      if (rowid != null) 'rowid': rowid,
    });
  }

  PropertyDocumentsCompanion copyWith({
    Value<String>? id,
    Value<String>? propertyId,
    Value<String>? docName,
    Value<String>? status,
    Value<String>? notes,
    Value<String>? legalVerificationStatus,
    Value<int>? rowid,
  }) {
    return PropertyDocumentsCompanion(
      id: id ?? this.id,
      propertyId: propertyId ?? this.propertyId,
      docName: docName ?? this.docName,
      status: status ?? this.status,
      notes: notes ?? this.notes,
      legalVerificationStatus:
          legalVerificationStatus ?? this.legalVerificationStatus,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (propertyId.present) {
      map['property_id'] = Variable<String>(propertyId.value);
    }
    if (docName.present) {
      map['doc_name'] = Variable<String>(docName.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    if (legalVerificationStatus.present) {
      map['legal_verification_status'] = Variable<String>(
        legalVerificationStatus.value,
      );
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('PropertyDocumentsCompanion(')
          ..write('id: $id, ')
          ..write('propertyId: $propertyId, ')
          ..write('docName: $docName, ')
          ..write('status: $status, ')
          ..write('notes: $notes, ')
          ..write('legalVerificationStatus: $legalVerificationStatus, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $PropertyFeaturesTable extends PropertyFeatures
    with TableInfo<$PropertyFeaturesTable, PropertyFeature> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $PropertyFeaturesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _propertyIdMeta = const VerificationMeta(
    'propertyId',
  );
  @override
  late final GeneratedColumn<String> propertyId = GeneratedColumn<String>(
    'property_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES properties (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _featureNameMeta = const VerificationMeta(
    'featureName',
  );
  @override
  late final GeneratedColumn<String> featureName = GeneratedColumn<String>(
    'feature_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _featureValueMeta = const VerificationMeta(
    'featureValue',
  );
  @override
  late final GeneratedColumn<String> featureValue = GeneratedColumn<String>(
    'feature_value',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    propertyId,
    featureName,
    featureValue,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'property_features';
  @override
  VerificationContext validateIntegrity(
    Insertable<PropertyFeature> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('property_id')) {
      context.handle(
        _propertyIdMeta,
        propertyId.isAcceptableOrUnknown(data['property_id']!, _propertyIdMeta),
      );
    } else if (isInserting) {
      context.missing(_propertyIdMeta);
    }
    if (data.containsKey('feature_name')) {
      context.handle(
        _featureNameMeta,
        featureName.isAcceptableOrUnknown(
          data['feature_name']!,
          _featureNameMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_featureNameMeta);
    }
    if (data.containsKey('feature_value')) {
      context.handle(
        _featureValueMeta,
        featureValue.isAcceptableOrUnknown(
          data['feature_value']!,
          _featureValueMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  List<Set<GeneratedColumn>> get uniqueKeys => [
    {propertyId, featureName},
  ];
  @override
  PropertyFeature map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return PropertyFeature(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      propertyId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}property_id'],
      )!,
      featureName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}feature_name'],
      )!,
      featureValue: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}feature_value'],
      )!,
    );
  }

  @override
  $PropertyFeaturesTable createAlias(String alias) {
    return $PropertyFeaturesTable(attachedDatabase, alias);
  }
}

class PropertyFeature extends DataClass implements Insertable<PropertyFeature> {
  final String id;
  final String propertyId;
  final String featureName;
  final String featureValue;
  const PropertyFeature({
    required this.id,
    required this.propertyId,
    required this.featureName,
    required this.featureValue,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['property_id'] = Variable<String>(propertyId);
    map['feature_name'] = Variable<String>(featureName);
    map['feature_value'] = Variable<String>(featureValue);
    return map;
  }

  PropertyFeaturesCompanion toCompanion(bool nullToAbsent) {
    return PropertyFeaturesCompanion(
      id: Value(id),
      propertyId: Value(propertyId),
      featureName: Value(featureName),
      featureValue: Value(featureValue),
    );
  }

  factory PropertyFeature.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return PropertyFeature(
      id: serializer.fromJson<String>(json['id']),
      propertyId: serializer.fromJson<String>(json['propertyId']),
      featureName: serializer.fromJson<String>(json['featureName']),
      featureValue: serializer.fromJson<String>(json['featureValue']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'propertyId': serializer.toJson<String>(propertyId),
      'featureName': serializer.toJson<String>(featureName),
      'featureValue': serializer.toJson<String>(featureValue),
    };
  }

  PropertyFeature copyWith({
    String? id,
    String? propertyId,
    String? featureName,
    String? featureValue,
  }) => PropertyFeature(
    id: id ?? this.id,
    propertyId: propertyId ?? this.propertyId,
    featureName: featureName ?? this.featureName,
    featureValue: featureValue ?? this.featureValue,
  );
  PropertyFeature copyWithCompanion(PropertyFeaturesCompanion data) {
    return PropertyFeature(
      id: data.id.present ? data.id.value : this.id,
      propertyId: data.propertyId.present
          ? data.propertyId.value
          : this.propertyId,
      featureName: data.featureName.present
          ? data.featureName.value
          : this.featureName,
      featureValue: data.featureValue.present
          ? data.featureValue.value
          : this.featureValue,
    );
  }

  @override
  String toString() {
    return (StringBuffer('PropertyFeature(')
          ..write('id: $id, ')
          ..write('propertyId: $propertyId, ')
          ..write('featureName: $featureName, ')
          ..write('featureValue: $featureValue')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, propertyId, featureName, featureValue);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is PropertyFeature &&
          other.id == this.id &&
          other.propertyId == this.propertyId &&
          other.featureName == this.featureName &&
          other.featureValue == this.featureValue);
}

class PropertyFeaturesCompanion extends UpdateCompanion<PropertyFeature> {
  final Value<String> id;
  final Value<String> propertyId;
  final Value<String> featureName;
  final Value<String> featureValue;
  final Value<int> rowid;
  const PropertyFeaturesCompanion({
    this.id = const Value.absent(),
    this.propertyId = const Value.absent(),
    this.featureName = const Value.absent(),
    this.featureValue = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  PropertyFeaturesCompanion.insert({
    required String id,
    required String propertyId,
    required String featureName,
    this.featureValue = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       propertyId = Value(propertyId),
       featureName = Value(featureName);
  static Insertable<PropertyFeature> custom({
    Expression<String>? id,
    Expression<String>? propertyId,
    Expression<String>? featureName,
    Expression<String>? featureValue,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (propertyId != null) 'property_id': propertyId,
      if (featureName != null) 'feature_name': featureName,
      if (featureValue != null) 'feature_value': featureValue,
      if (rowid != null) 'rowid': rowid,
    });
  }

  PropertyFeaturesCompanion copyWith({
    Value<String>? id,
    Value<String>? propertyId,
    Value<String>? featureName,
    Value<String>? featureValue,
    Value<int>? rowid,
  }) {
    return PropertyFeaturesCompanion(
      id: id ?? this.id,
      propertyId: propertyId ?? this.propertyId,
      featureName: featureName ?? this.featureName,
      featureValue: featureValue ?? this.featureValue,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (propertyId.present) {
      map['property_id'] = Variable<String>(propertyId.value);
    }
    if (featureName.present) {
      map['feature_name'] = Variable<String>(featureName.value);
    }
    if (featureValue.present) {
      map['feature_value'] = Variable<String>(featureValue.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('PropertyFeaturesCompanion(')
          ..write('id: $id, ')
          ..write('propertyId: $propertyId, ')
          ..write('featureName: $featureName, ')
          ..write('featureValue: $featureValue, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $CustomFieldsTable extends CustomFields
    with TableInfo<$CustomFieldsTable, CustomField> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $CustomFieldsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _categoryIdMeta = const VerificationMeta(
    'categoryId',
  );
  @override
  late final GeneratedColumn<String> categoryId = GeneratedColumn<String>(
    'category_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES property_categories (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _fieldTypeMeta = const VerificationMeta(
    'fieldType',
  );
  @override
  late final GeneratedColumn<String> fieldType = GeneratedColumn<String>(
    'field_type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _isRequiredMeta = const VerificationMeta(
    'isRequired',
  );
  @override
  late final GeneratedColumn<bool> isRequired = GeneratedColumn<bool>(
    'is_required',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_required" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _optionsJsonMeta = const VerificationMeta(
    'optionsJson',
  );
  @override
  late final GeneratedColumn<String> optionsJson = GeneratedColumn<String>(
    'options_json',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('[]'),
  );
  static const VerificationMeta _sortOrderMeta = const VerificationMeta(
    'sortOrder',
  );
  @override
  late final GeneratedColumn<int> sortOrder = GeneratedColumn<int>(
    'sort_order',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    categoryId,
    name,
    fieldType,
    isRequired,
    optionsJson,
    sortOrder,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'custom_fields';
  @override
  VerificationContext validateIntegrity(
    Insertable<CustomField> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('category_id')) {
      context.handle(
        _categoryIdMeta,
        categoryId.isAcceptableOrUnknown(data['category_id']!, _categoryIdMeta),
      );
    } else if (isInserting) {
      context.missing(_categoryIdMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('field_type')) {
      context.handle(
        _fieldTypeMeta,
        fieldType.isAcceptableOrUnknown(data['field_type']!, _fieldTypeMeta),
      );
    } else if (isInserting) {
      context.missing(_fieldTypeMeta);
    }
    if (data.containsKey('is_required')) {
      context.handle(
        _isRequiredMeta,
        isRequired.isAcceptableOrUnknown(data['is_required']!, _isRequiredMeta),
      );
    }
    if (data.containsKey('options_json')) {
      context.handle(
        _optionsJsonMeta,
        optionsJson.isAcceptableOrUnknown(
          data['options_json']!,
          _optionsJsonMeta,
        ),
      );
    }
    if (data.containsKey('sort_order')) {
      context.handle(
        _sortOrderMeta,
        sortOrder.isAcceptableOrUnknown(data['sort_order']!, _sortOrderMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  CustomField map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return CustomField(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      categoryId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}category_id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      fieldType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}field_type'],
      )!,
      isRequired: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_required'],
      )!,
      optionsJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}options_json'],
      )!,
      sortOrder: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}sort_order'],
      )!,
    );
  }

  @override
  $CustomFieldsTable createAlias(String alias) {
    return $CustomFieldsTable(attachedDatabase, alias);
  }
}

class CustomField extends DataClass implements Insertable<CustomField> {
  final String id;
  final String categoryId;
  final String name;
  final String fieldType;
  final bool isRequired;
  final String optionsJson;
  final int sortOrder;
  const CustomField({
    required this.id,
    required this.categoryId,
    required this.name,
    required this.fieldType,
    required this.isRequired,
    required this.optionsJson,
    required this.sortOrder,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['category_id'] = Variable<String>(categoryId);
    map['name'] = Variable<String>(name);
    map['field_type'] = Variable<String>(fieldType);
    map['is_required'] = Variable<bool>(isRequired);
    map['options_json'] = Variable<String>(optionsJson);
    map['sort_order'] = Variable<int>(sortOrder);
    return map;
  }

  CustomFieldsCompanion toCompanion(bool nullToAbsent) {
    return CustomFieldsCompanion(
      id: Value(id),
      categoryId: Value(categoryId),
      name: Value(name),
      fieldType: Value(fieldType),
      isRequired: Value(isRequired),
      optionsJson: Value(optionsJson),
      sortOrder: Value(sortOrder),
    );
  }

  factory CustomField.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return CustomField(
      id: serializer.fromJson<String>(json['id']),
      categoryId: serializer.fromJson<String>(json['categoryId']),
      name: serializer.fromJson<String>(json['name']),
      fieldType: serializer.fromJson<String>(json['fieldType']),
      isRequired: serializer.fromJson<bool>(json['isRequired']),
      optionsJson: serializer.fromJson<String>(json['optionsJson']),
      sortOrder: serializer.fromJson<int>(json['sortOrder']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'categoryId': serializer.toJson<String>(categoryId),
      'name': serializer.toJson<String>(name),
      'fieldType': serializer.toJson<String>(fieldType),
      'isRequired': serializer.toJson<bool>(isRequired),
      'optionsJson': serializer.toJson<String>(optionsJson),
      'sortOrder': serializer.toJson<int>(sortOrder),
    };
  }

  CustomField copyWith({
    String? id,
    String? categoryId,
    String? name,
    String? fieldType,
    bool? isRequired,
    String? optionsJson,
    int? sortOrder,
  }) => CustomField(
    id: id ?? this.id,
    categoryId: categoryId ?? this.categoryId,
    name: name ?? this.name,
    fieldType: fieldType ?? this.fieldType,
    isRequired: isRequired ?? this.isRequired,
    optionsJson: optionsJson ?? this.optionsJson,
    sortOrder: sortOrder ?? this.sortOrder,
  );
  CustomField copyWithCompanion(CustomFieldsCompanion data) {
    return CustomField(
      id: data.id.present ? data.id.value : this.id,
      categoryId: data.categoryId.present
          ? data.categoryId.value
          : this.categoryId,
      name: data.name.present ? data.name.value : this.name,
      fieldType: data.fieldType.present ? data.fieldType.value : this.fieldType,
      isRequired: data.isRequired.present
          ? data.isRequired.value
          : this.isRequired,
      optionsJson: data.optionsJson.present
          ? data.optionsJson.value
          : this.optionsJson,
      sortOrder: data.sortOrder.present ? data.sortOrder.value : this.sortOrder,
    );
  }

  @override
  String toString() {
    return (StringBuffer('CustomField(')
          ..write('id: $id, ')
          ..write('categoryId: $categoryId, ')
          ..write('name: $name, ')
          ..write('fieldType: $fieldType, ')
          ..write('isRequired: $isRequired, ')
          ..write('optionsJson: $optionsJson, ')
          ..write('sortOrder: $sortOrder')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    categoryId,
    name,
    fieldType,
    isRequired,
    optionsJson,
    sortOrder,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is CustomField &&
          other.id == this.id &&
          other.categoryId == this.categoryId &&
          other.name == this.name &&
          other.fieldType == this.fieldType &&
          other.isRequired == this.isRequired &&
          other.optionsJson == this.optionsJson &&
          other.sortOrder == this.sortOrder);
}

class CustomFieldsCompanion extends UpdateCompanion<CustomField> {
  final Value<String> id;
  final Value<String> categoryId;
  final Value<String> name;
  final Value<String> fieldType;
  final Value<bool> isRequired;
  final Value<String> optionsJson;
  final Value<int> sortOrder;
  final Value<int> rowid;
  const CustomFieldsCompanion({
    this.id = const Value.absent(),
    this.categoryId = const Value.absent(),
    this.name = const Value.absent(),
    this.fieldType = const Value.absent(),
    this.isRequired = const Value.absent(),
    this.optionsJson = const Value.absent(),
    this.sortOrder = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  CustomFieldsCompanion.insert({
    required String id,
    required String categoryId,
    required String name,
    required String fieldType,
    this.isRequired = const Value.absent(),
    this.optionsJson = const Value.absent(),
    this.sortOrder = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       categoryId = Value(categoryId),
       name = Value(name),
       fieldType = Value(fieldType);
  static Insertable<CustomField> custom({
    Expression<String>? id,
    Expression<String>? categoryId,
    Expression<String>? name,
    Expression<String>? fieldType,
    Expression<bool>? isRequired,
    Expression<String>? optionsJson,
    Expression<int>? sortOrder,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (categoryId != null) 'category_id': categoryId,
      if (name != null) 'name': name,
      if (fieldType != null) 'field_type': fieldType,
      if (isRequired != null) 'is_required': isRequired,
      if (optionsJson != null) 'options_json': optionsJson,
      if (sortOrder != null) 'sort_order': sortOrder,
      if (rowid != null) 'rowid': rowid,
    });
  }

  CustomFieldsCompanion copyWith({
    Value<String>? id,
    Value<String>? categoryId,
    Value<String>? name,
    Value<String>? fieldType,
    Value<bool>? isRequired,
    Value<String>? optionsJson,
    Value<int>? sortOrder,
    Value<int>? rowid,
  }) {
    return CustomFieldsCompanion(
      id: id ?? this.id,
      categoryId: categoryId ?? this.categoryId,
      name: name ?? this.name,
      fieldType: fieldType ?? this.fieldType,
      isRequired: isRequired ?? this.isRequired,
      optionsJson: optionsJson ?? this.optionsJson,
      sortOrder: sortOrder ?? this.sortOrder,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (categoryId.present) {
      map['category_id'] = Variable<String>(categoryId.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (fieldType.present) {
      map['field_type'] = Variable<String>(fieldType.value);
    }
    if (isRequired.present) {
      map['is_required'] = Variable<bool>(isRequired.value);
    }
    if (optionsJson.present) {
      map['options_json'] = Variable<String>(optionsJson.value);
    }
    if (sortOrder.present) {
      map['sort_order'] = Variable<int>(sortOrder.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('CustomFieldsCompanion(')
          ..write('id: $id, ')
          ..write('categoryId: $categoryId, ')
          ..write('name: $name, ')
          ..write('fieldType: $fieldType, ')
          ..write('isRequired: $isRequired, ')
          ..write('optionsJson: $optionsJson, ')
          ..write('sortOrder: $sortOrder, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $CustomFieldValuesTable extends CustomFieldValues
    with TableInfo<$CustomFieldValuesTable, CustomFieldValue> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $CustomFieldValuesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _propertyIdMeta = const VerificationMeta(
    'propertyId',
  );
  @override
  late final GeneratedColumn<String> propertyId = GeneratedColumn<String>(
    'property_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES properties (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _fieldIdMeta = const VerificationMeta(
    'fieldId',
  );
  @override
  late final GeneratedColumn<String> fieldId = GeneratedColumn<String>(
    'field_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES custom_fields (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _valueTextMeta = const VerificationMeta(
    'valueText',
  );
  @override
  late final GeneratedColumn<String> valueText = GeneratedColumn<String>(
    'value_text',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  @override
  List<GeneratedColumn> get $columns => [id, propertyId, fieldId, valueText];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'custom_field_values';
  @override
  VerificationContext validateIntegrity(
    Insertable<CustomFieldValue> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('property_id')) {
      context.handle(
        _propertyIdMeta,
        propertyId.isAcceptableOrUnknown(data['property_id']!, _propertyIdMeta),
      );
    } else if (isInserting) {
      context.missing(_propertyIdMeta);
    }
    if (data.containsKey('field_id')) {
      context.handle(
        _fieldIdMeta,
        fieldId.isAcceptableOrUnknown(data['field_id']!, _fieldIdMeta),
      );
    } else if (isInserting) {
      context.missing(_fieldIdMeta);
    }
    if (data.containsKey('value_text')) {
      context.handle(
        _valueTextMeta,
        valueText.isAcceptableOrUnknown(data['value_text']!, _valueTextMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  List<Set<GeneratedColumn>> get uniqueKeys => [
    {propertyId, fieldId},
  ];
  @override
  CustomFieldValue map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return CustomFieldValue(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      propertyId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}property_id'],
      )!,
      fieldId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}field_id'],
      )!,
      valueText: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}value_text'],
      )!,
    );
  }

  @override
  $CustomFieldValuesTable createAlias(String alias) {
    return $CustomFieldValuesTable(attachedDatabase, alias);
  }
}

class CustomFieldValue extends DataClass
    implements Insertable<CustomFieldValue> {
  final String id;
  final String propertyId;
  final String fieldId;
  final String valueText;
  const CustomFieldValue({
    required this.id,
    required this.propertyId,
    required this.fieldId,
    required this.valueText,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['property_id'] = Variable<String>(propertyId);
    map['field_id'] = Variable<String>(fieldId);
    map['value_text'] = Variable<String>(valueText);
    return map;
  }

  CustomFieldValuesCompanion toCompanion(bool nullToAbsent) {
    return CustomFieldValuesCompanion(
      id: Value(id),
      propertyId: Value(propertyId),
      fieldId: Value(fieldId),
      valueText: Value(valueText),
    );
  }

  factory CustomFieldValue.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return CustomFieldValue(
      id: serializer.fromJson<String>(json['id']),
      propertyId: serializer.fromJson<String>(json['propertyId']),
      fieldId: serializer.fromJson<String>(json['fieldId']),
      valueText: serializer.fromJson<String>(json['valueText']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'propertyId': serializer.toJson<String>(propertyId),
      'fieldId': serializer.toJson<String>(fieldId),
      'valueText': serializer.toJson<String>(valueText),
    };
  }

  CustomFieldValue copyWith({
    String? id,
    String? propertyId,
    String? fieldId,
    String? valueText,
  }) => CustomFieldValue(
    id: id ?? this.id,
    propertyId: propertyId ?? this.propertyId,
    fieldId: fieldId ?? this.fieldId,
    valueText: valueText ?? this.valueText,
  );
  CustomFieldValue copyWithCompanion(CustomFieldValuesCompanion data) {
    return CustomFieldValue(
      id: data.id.present ? data.id.value : this.id,
      propertyId: data.propertyId.present
          ? data.propertyId.value
          : this.propertyId,
      fieldId: data.fieldId.present ? data.fieldId.value : this.fieldId,
      valueText: data.valueText.present ? data.valueText.value : this.valueText,
    );
  }

  @override
  String toString() {
    return (StringBuffer('CustomFieldValue(')
          ..write('id: $id, ')
          ..write('propertyId: $propertyId, ')
          ..write('fieldId: $fieldId, ')
          ..write('valueText: $valueText')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, propertyId, fieldId, valueText);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is CustomFieldValue &&
          other.id == this.id &&
          other.propertyId == this.propertyId &&
          other.fieldId == this.fieldId &&
          other.valueText == this.valueText);
}

class CustomFieldValuesCompanion extends UpdateCompanion<CustomFieldValue> {
  final Value<String> id;
  final Value<String> propertyId;
  final Value<String> fieldId;
  final Value<String> valueText;
  final Value<int> rowid;
  const CustomFieldValuesCompanion({
    this.id = const Value.absent(),
    this.propertyId = const Value.absent(),
    this.fieldId = const Value.absent(),
    this.valueText = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  CustomFieldValuesCompanion.insert({
    required String id,
    required String propertyId,
    required String fieldId,
    this.valueText = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       propertyId = Value(propertyId),
       fieldId = Value(fieldId);
  static Insertable<CustomFieldValue> custom({
    Expression<String>? id,
    Expression<String>? propertyId,
    Expression<String>? fieldId,
    Expression<String>? valueText,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (propertyId != null) 'property_id': propertyId,
      if (fieldId != null) 'field_id': fieldId,
      if (valueText != null) 'value_text': valueText,
      if (rowid != null) 'rowid': rowid,
    });
  }

  CustomFieldValuesCompanion copyWith({
    Value<String>? id,
    Value<String>? propertyId,
    Value<String>? fieldId,
    Value<String>? valueText,
    Value<int>? rowid,
  }) {
    return CustomFieldValuesCompanion(
      id: id ?? this.id,
      propertyId: propertyId ?? this.propertyId,
      fieldId: fieldId ?? this.fieldId,
      valueText: valueText ?? this.valueText,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (propertyId.present) {
      map['property_id'] = Variable<String>(propertyId.value);
    }
    if (fieldId.present) {
      map['field_id'] = Variable<String>(fieldId.value);
    }
    if (valueText.present) {
      map['value_text'] = Variable<String>(valueText.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('CustomFieldValuesCompanion(')
          ..write('id: $id, ')
          ..write('propertyId: $propertyId, ')
          ..write('fieldId: $fieldId, ')
          ..write('valueText: $valueText, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $PriceHistoryTable extends PriceHistory
    with TableInfo<$PriceHistoryTable, PriceHistoryData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $PriceHistoryTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _propertyIdMeta = const VerificationMeta(
    'propertyId',
  );
  @override
  late final GeneratedColumn<String> propertyId = GeneratedColumn<String>(
    'property_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES properties (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _pricePaiseMeta = const VerificationMeta(
    'pricePaise',
  );
  @override
  late final GeneratedColumn<int> pricePaise = GeneratedColumn<int>(
    'price_paise',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _statusSnapshotMeta = const VerificationMeta(
    'statusSnapshot',
  );
  @override
  late final GeneratedColumn<String> statusSnapshot = GeneratedColumn<String>(
    'status_snapshot',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _recordedAtUtcMeta = const VerificationMeta(
    'recordedAtUtc',
  );
  @override
  late final GeneratedColumn<DateTime> recordedAtUtc =
      GeneratedColumn<DateTime>(
        'recorded_at_utc',
        aliasedName,
        false,
        type: DriftSqlType.dateTime,
        requiredDuringInsert: true,
      );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    propertyId,
    pricePaise,
    statusSnapshot,
    recordedAtUtc,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'price_history';
  @override
  VerificationContext validateIntegrity(
    Insertable<PriceHistoryData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('property_id')) {
      context.handle(
        _propertyIdMeta,
        propertyId.isAcceptableOrUnknown(data['property_id']!, _propertyIdMeta),
      );
    } else if (isInserting) {
      context.missing(_propertyIdMeta);
    }
    if (data.containsKey('price_paise')) {
      context.handle(
        _pricePaiseMeta,
        pricePaise.isAcceptableOrUnknown(data['price_paise']!, _pricePaiseMeta),
      );
    } else if (isInserting) {
      context.missing(_pricePaiseMeta);
    }
    if (data.containsKey('status_snapshot')) {
      context.handle(
        _statusSnapshotMeta,
        statusSnapshot.isAcceptableOrUnknown(
          data['status_snapshot']!,
          _statusSnapshotMeta,
        ),
      );
    }
    if (data.containsKey('recorded_at_utc')) {
      context.handle(
        _recordedAtUtcMeta,
        recordedAtUtc.isAcceptableOrUnknown(
          data['recorded_at_utc']!,
          _recordedAtUtcMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_recordedAtUtcMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  PriceHistoryData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return PriceHistoryData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      propertyId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}property_id'],
      )!,
      pricePaise: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}price_paise'],
      )!,
      statusSnapshot: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}status_snapshot'],
      )!,
      recordedAtUtc: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}recorded_at_utc'],
      )!,
    );
  }

  @override
  $PriceHistoryTable createAlias(String alias) {
    return $PriceHistoryTable(attachedDatabase, alias);
  }
}

class PriceHistoryData extends DataClass
    implements Insertable<PriceHistoryData> {
  final String id;
  final String propertyId;
  final int pricePaise;
  final String statusSnapshot;
  final DateTime recordedAtUtc;
  const PriceHistoryData({
    required this.id,
    required this.propertyId,
    required this.pricePaise,
    required this.statusSnapshot,
    required this.recordedAtUtc,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['property_id'] = Variable<String>(propertyId);
    map['price_paise'] = Variable<int>(pricePaise);
    map['status_snapshot'] = Variable<String>(statusSnapshot);
    map['recorded_at_utc'] = Variable<DateTime>(recordedAtUtc);
    return map;
  }

  PriceHistoryCompanion toCompanion(bool nullToAbsent) {
    return PriceHistoryCompanion(
      id: Value(id),
      propertyId: Value(propertyId),
      pricePaise: Value(pricePaise),
      statusSnapshot: Value(statusSnapshot),
      recordedAtUtc: Value(recordedAtUtc),
    );
  }

  factory PriceHistoryData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return PriceHistoryData(
      id: serializer.fromJson<String>(json['id']),
      propertyId: serializer.fromJson<String>(json['propertyId']),
      pricePaise: serializer.fromJson<int>(json['pricePaise']),
      statusSnapshot: serializer.fromJson<String>(json['statusSnapshot']),
      recordedAtUtc: serializer.fromJson<DateTime>(json['recordedAtUtc']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'propertyId': serializer.toJson<String>(propertyId),
      'pricePaise': serializer.toJson<int>(pricePaise),
      'statusSnapshot': serializer.toJson<String>(statusSnapshot),
      'recordedAtUtc': serializer.toJson<DateTime>(recordedAtUtc),
    };
  }

  PriceHistoryData copyWith({
    String? id,
    String? propertyId,
    int? pricePaise,
    String? statusSnapshot,
    DateTime? recordedAtUtc,
  }) => PriceHistoryData(
    id: id ?? this.id,
    propertyId: propertyId ?? this.propertyId,
    pricePaise: pricePaise ?? this.pricePaise,
    statusSnapshot: statusSnapshot ?? this.statusSnapshot,
    recordedAtUtc: recordedAtUtc ?? this.recordedAtUtc,
  );
  PriceHistoryData copyWithCompanion(PriceHistoryCompanion data) {
    return PriceHistoryData(
      id: data.id.present ? data.id.value : this.id,
      propertyId: data.propertyId.present
          ? data.propertyId.value
          : this.propertyId,
      pricePaise: data.pricePaise.present
          ? data.pricePaise.value
          : this.pricePaise,
      statusSnapshot: data.statusSnapshot.present
          ? data.statusSnapshot.value
          : this.statusSnapshot,
      recordedAtUtc: data.recordedAtUtc.present
          ? data.recordedAtUtc.value
          : this.recordedAtUtc,
    );
  }

  @override
  String toString() {
    return (StringBuffer('PriceHistoryData(')
          ..write('id: $id, ')
          ..write('propertyId: $propertyId, ')
          ..write('pricePaise: $pricePaise, ')
          ..write('statusSnapshot: $statusSnapshot, ')
          ..write('recordedAtUtc: $recordedAtUtc')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, propertyId, pricePaise, statusSnapshot, recordedAtUtc);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is PriceHistoryData &&
          other.id == this.id &&
          other.propertyId == this.propertyId &&
          other.pricePaise == this.pricePaise &&
          other.statusSnapshot == this.statusSnapshot &&
          other.recordedAtUtc == this.recordedAtUtc);
}

class PriceHistoryCompanion extends UpdateCompanion<PriceHistoryData> {
  final Value<String> id;
  final Value<String> propertyId;
  final Value<int> pricePaise;
  final Value<String> statusSnapshot;
  final Value<DateTime> recordedAtUtc;
  final Value<int> rowid;
  const PriceHistoryCompanion({
    this.id = const Value.absent(),
    this.propertyId = const Value.absent(),
    this.pricePaise = const Value.absent(),
    this.statusSnapshot = const Value.absent(),
    this.recordedAtUtc = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  PriceHistoryCompanion.insert({
    required String id,
    required String propertyId,
    required int pricePaise,
    this.statusSnapshot = const Value.absent(),
    required DateTime recordedAtUtc,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       propertyId = Value(propertyId),
       pricePaise = Value(pricePaise),
       recordedAtUtc = Value(recordedAtUtc);
  static Insertable<PriceHistoryData> custom({
    Expression<String>? id,
    Expression<String>? propertyId,
    Expression<int>? pricePaise,
    Expression<String>? statusSnapshot,
    Expression<DateTime>? recordedAtUtc,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (propertyId != null) 'property_id': propertyId,
      if (pricePaise != null) 'price_paise': pricePaise,
      if (statusSnapshot != null) 'status_snapshot': statusSnapshot,
      if (recordedAtUtc != null) 'recorded_at_utc': recordedAtUtc,
      if (rowid != null) 'rowid': rowid,
    });
  }

  PriceHistoryCompanion copyWith({
    Value<String>? id,
    Value<String>? propertyId,
    Value<int>? pricePaise,
    Value<String>? statusSnapshot,
    Value<DateTime>? recordedAtUtc,
    Value<int>? rowid,
  }) {
    return PriceHistoryCompanion(
      id: id ?? this.id,
      propertyId: propertyId ?? this.propertyId,
      pricePaise: pricePaise ?? this.pricePaise,
      statusSnapshot: statusSnapshot ?? this.statusSnapshot,
      recordedAtUtc: recordedAtUtc ?? this.recordedAtUtc,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (propertyId.present) {
      map['property_id'] = Variable<String>(propertyId.value);
    }
    if (pricePaise.present) {
      map['price_paise'] = Variable<int>(pricePaise.value);
    }
    if (statusSnapshot.present) {
      map['status_snapshot'] = Variable<String>(statusSnapshot.value);
    }
    if (recordedAtUtc.present) {
      map['recorded_at_utc'] = Variable<DateTime>(recordedAtUtc.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('PriceHistoryCompanion(')
          ..write('id: $id, ')
          ..write('propertyId: $propertyId, ')
          ..write('pricePaise: $pricePaise, ')
          ..write('statusSnapshot: $statusSnapshot, ')
          ..write('recordedAtUtc: $recordedAtUtc, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $PropertyNotesTable extends PropertyNotes
    with TableInfo<$PropertyNotesTable, PropertyNote> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $PropertyNotesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _propertyIdMeta = const VerificationMeta(
    'propertyId',
  );
  @override
  late final GeneratedColumn<String> propertyId = GeneratedColumn<String>(
    'property_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES properties (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _noteTextMeta = const VerificationMeta(
    'noteText',
  );
  @override
  late final GeneratedColumn<String> noteText = GeneratedColumn<String>(
    'note_text',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _isPrivateMeta = const VerificationMeta(
    'isPrivate',
  );
  @override
  late final GeneratedColumn<bool> isPrivate = GeneratedColumn<bool>(
    'is_private',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_private" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  static const VerificationMeta _createdAtUtcMeta = const VerificationMeta(
    'createdAtUtc',
  );
  @override
  late final GeneratedColumn<DateTime> createdAtUtc = GeneratedColumn<DateTime>(
    'created_at_utc',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtUtcMeta = const VerificationMeta(
    'updatedAtUtc',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAtUtc = GeneratedColumn<DateTime>(
    'updated_at_utc',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    propertyId,
    noteText,
    isPrivate,
    createdAtUtc,
    updatedAtUtc,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'property_notes';
  @override
  VerificationContext validateIntegrity(
    Insertable<PropertyNote> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('property_id')) {
      context.handle(
        _propertyIdMeta,
        propertyId.isAcceptableOrUnknown(data['property_id']!, _propertyIdMeta),
      );
    } else if (isInserting) {
      context.missing(_propertyIdMeta);
    }
    if (data.containsKey('note_text')) {
      context.handle(
        _noteTextMeta,
        noteText.isAcceptableOrUnknown(data['note_text']!, _noteTextMeta),
      );
    }
    if (data.containsKey('is_private')) {
      context.handle(
        _isPrivateMeta,
        isPrivate.isAcceptableOrUnknown(data['is_private']!, _isPrivateMeta),
      );
    }
    if (data.containsKey('created_at_utc')) {
      context.handle(
        _createdAtUtcMeta,
        createdAtUtc.isAcceptableOrUnknown(
          data['created_at_utc']!,
          _createdAtUtcMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_createdAtUtcMeta);
    }
    if (data.containsKey('updated_at_utc')) {
      context.handle(
        _updatedAtUtcMeta,
        updatedAtUtc.isAcceptableOrUnknown(
          data['updated_at_utc']!,
          _updatedAtUtcMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_updatedAtUtcMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  PropertyNote map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return PropertyNote(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      propertyId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}property_id'],
      )!,
      noteText: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}note_text'],
      )!,
      isPrivate: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_private'],
      )!,
      createdAtUtc: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at_utc'],
      )!,
      updatedAtUtc: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at_utc'],
      )!,
    );
  }

  @override
  $PropertyNotesTable createAlias(String alias) {
    return $PropertyNotesTable(attachedDatabase, alias);
  }
}

class PropertyNote extends DataClass implements Insertable<PropertyNote> {
  final String id;
  final String propertyId;
  final String noteText;
  final bool isPrivate;
  final DateTime createdAtUtc;
  final DateTime updatedAtUtc;
  const PropertyNote({
    required this.id,
    required this.propertyId,
    required this.noteText,
    required this.isPrivate,
    required this.createdAtUtc,
    required this.updatedAtUtc,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['property_id'] = Variable<String>(propertyId);
    map['note_text'] = Variable<String>(noteText);
    map['is_private'] = Variable<bool>(isPrivate);
    map['created_at_utc'] = Variable<DateTime>(createdAtUtc);
    map['updated_at_utc'] = Variable<DateTime>(updatedAtUtc);
    return map;
  }

  PropertyNotesCompanion toCompanion(bool nullToAbsent) {
    return PropertyNotesCompanion(
      id: Value(id),
      propertyId: Value(propertyId),
      noteText: Value(noteText),
      isPrivate: Value(isPrivate),
      createdAtUtc: Value(createdAtUtc),
      updatedAtUtc: Value(updatedAtUtc),
    );
  }

  factory PropertyNote.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return PropertyNote(
      id: serializer.fromJson<String>(json['id']),
      propertyId: serializer.fromJson<String>(json['propertyId']),
      noteText: serializer.fromJson<String>(json['noteText']),
      isPrivate: serializer.fromJson<bool>(json['isPrivate']),
      createdAtUtc: serializer.fromJson<DateTime>(json['createdAtUtc']),
      updatedAtUtc: serializer.fromJson<DateTime>(json['updatedAtUtc']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'propertyId': serializer.toJson<String>(propertyId),
      'noteText': serializer.toJson<String>(noteText),
      'isPrivate': serializer.toJson<bool>(isPrivate),
      'createdAtUtc': serializer.toJson<DateTime>(createdAtUtc),
      'updatedAtUtc': serializer.toJson<DateTime>(updatedAtUtc),
    };
  }

  PropertyNote copyWith({
    String? id,
    String? propertyId,
    String? noteText,
    bool? isPrivate,
    DateTime? createdAtUtc,
    DateTime? updatedAtUtc,
  }) => PropertyNote(
    id: id ?? this.id,
    propertyId: propertyId ?? this.propertyId,
    noteText: noteText ?? this.noteText,
    isPrivate: isPrivate ?? this.isPrivate,
    createdAtUtc: createdAtUtc ?? this.createdAtUtc,
    updatedAtUtc: updatedAtUtc ?? this.updatedAtUtc,
  );
  PropertyNote copyWithCompanion(PropertyNotesCompanion data) {
    return PropertyNote(
      id: data.id.present ? data.id.value : this.id,
      propertyId: data.propertyId.present
          ? data.propertyId.value
          : this.propertyId,
      noteText: data.noteText.present ? data.noteText.value : this.noteText,
      isPrivate: data.isPrivate.present ? data.isPrivate.value : this.isPrivate,
      createdAtUtc: data.createdAtUtc.present
          ? data.createdAtUtc.value
          : this.createdAtUtc,
      updatedAtUtc: data.updatedAtUtc.present
          ? data.updatedAtUtc.value
          : this.updatedAtUtc,
    );
  }

  @override
  String toString() {
    return (StringBuffer('PropertyNote(')
          ..write('id: $id, ')
          ..write('propertyId: $propertyId, ')
          ..write('noteText: $noteText, ')
          ..write('isPrivate: $isPrivate, ')
          ..write('createdAtUtc: $createdAtUtc, ')
          ..write('updatedAtUtc: $updatedAtUtc')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    propertyId,
    noteText,
    isPrivate,
    createdAtUtc,
    updatedAtUtc,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is PropertyNote &&
          other.id == this.id &&
          other.propertyId == this.propertyId &&
          other.noteText == this.noteText &&
          other.isPrivate == this.isPrivate &&
          other.createdAtUtc == this.createdAtUtc &&
          other.updatedAtUtc == this.updatedAtUtc);
}

class PropertyNotesCompanion extends UpdateCompanion<PropertyNote> {
  final Value<String> id;
  final Value<String> propertyId;
  final Value<String> noteText;
  final Value<bool> isPrivate;
  final Value<DateTime> createdAtUtc;
  final Value<DateTime> updatedAtUtc;
  final Value<int> rowid;
  const PropertyNotesCompanion({
    this.id = const Value.absent(),
    this.propertyId = const Value.absent(),
    this.noteText = const Value.absent(),
    this.isPrivate = const Value.absent(),
    this.createdAtUtc = const Value.absent(),
    this.updatedAtUtc = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  PropertyNotesCompanion.insert({
    required String id,
    required String propertyId,
    this.noteText = const Value.absent(),
    this.isPrivate = const Value.absent(),
    required DateTime createdAtUtc,
    required DateTime updatedAtUtc,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       propertyId = Value(propertyId),
       createdAtUtc = Value(createdAtUtc),
       updatedAtUtc = Value(updatedAtUtc);
  static Insertable<PropertyNote> custom({
    Expression<String>? id,
    Expression<String>? propertyId,
    Expression<String>? noteText,
    Expression<bool>? isPrivate,
    Expression<DateTime>? createdAtUtc,
    Expression<DateTime>? updatedAtUtc,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (propertyId != null) 'property_id': propertyId,
      if (noteText != null) 'note_text': noteText,
      if (isPrivate != null) 'is_private': isPrivate,
      if (createdAtUtc != null) 'created_at_utc': createdAtUtc,
      if (updatedAtUtc != null) 'updated_at_utc': updatedAtUtc,
      if (rowid != null) 'rowid': rowid,
    });
  }

  PropertyNotesCompanion copyWith({
    Value<String>? id,
    Value<String>? propertyId,
    Value<String>? noteText,
    Value<bool>? isPrivate,
    Value<DateTime>? createdAtUtc,
    Value<DateTime>? updatedAtUtc,
    Value<int>? rowid,
  }) {
    return PropertyNotesCompanion(
      id: id ?? this.id,
      propertyId: propertyId ?? this.propertyId,
      noteText: noteText ?? this.noteText,
      isPrivate: isPrivate ?? this.isPrivate,
      createdAtUtc: createdAtUtc ?? this.createdAtUtc,
      updatedAtUtc: updatedAtUtc ?? this.updatedAtUtc,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (propertyId.present) {
      map['property_id'] = Variable<String>(propertyId.value);
    }
    if (noteText.present) {
      map['note_text'] = Variable<String>(noteText.value);
    }
    if (isPrivate.present) {
      map['is_private'] = Variable<bool>(isPrivate.value);
    }
    if (createdAtUtc.present) {
      map['created_at_utc'] = Variable<DateTime>(createdAtUtc.value);
    }
    if (updatedAtUtc.present) {
      map['updated_at_utc'] = Variable<DateTime>(updatedAtUtc.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('PropertyNotesCompanion(')
          ..write('id: $id, ')
          ..write('propertyId: $propertyId, ')
          ..write('noteText: $noteText, ')
          ..write('isPrivate: $isPrivate, ')
          ..write('createdAtUtc: $createdAtUtc, ')
          ..write('updatedAtUtc: $updatedAtUtc, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $CustomersTable extends Customers
    with TableInfo<$CustomersTable, Customer> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $CustomersTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _phoneMeta = const VerificationMeta('phone');
  @override
  late final GeneratedColumn<String> phone = GeneratedColumn<String>(
    'phone',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _emailMeta = const VerificationMeta('email');
  @override
  late final GeneratedColumn<String> email = GeneratedColumn<String>(
    'email',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _placeMeta = const VerificationMeta('place');
  @override
  late final GeneratedColumn<String> place = GeneratedColumn<String>(
    'place',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _districtMeta = const VerificationMeta(
    'district',
  );
  @override
  late final GeneratedColumn<String> district = GeneratedColumn<String>(
    'district',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _lookForMeta = const VerificationMeta(
    'lookFor',
  );
  @override
  late final GeneratedColumn<String> lookFor = GeneratedColumn<String>(
    'look_for',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('buy'),
  );
  static const VerificationMeta _notesMeta = const VerificationMeta('notes');
  @override
  late final GeneratedColumn<String> notes = GeneratedColumn<String>(
    'notes',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _lastContactLabelMeta = const VerificationMeta(
    'lastContactLabel',
  );
  @override
  late final GeneratedColumn<String> lastContactLabel = GeneratedColumn<String>(
    'last_contact_label',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _createdAtUtcMeta = const VerificationMeta(
    'createdAtUtc',
  );
  @override
  late final GeneratedColumn<DateTime> createdAtUtc = GeneratedColumn<DateTime>(
    'created_at_utc',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtUtcMeta = const VerificationMeta(
    'updatedAtUtc',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAtUtc = GeneratedColumn<DateTime>(
    'updated_at_utc',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    name,
    phone,
    email,
    place,
    district,
    lookFor,
    notes,
    lastContactLabel,
    createdAtUtc,
    updatedAtUtc,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'customers';
  @override
  VerificationContext validateIntegrity(
    Insertable<Customer> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('phone')) {
      context.handle(
        _phoneMeta,
        phone.isAcceptableOrUnknown(data['phone']!, _phoneMeta),
      );
    }
    if (data.containsKey('email')) {
      context.handle(
        _emailMeta,
        email.isAcceptableOrUnknown(data['email']!, _emailMeta),
      );
    }
    if (data.containsKey('place')) {
      context.handle(
        _placeMeta,
        place.isAcceptableOrUnknown(data['place']!, _placeMeta),
      );
    }
    if (data.containsKey('district')) {
      context.handle(
        _districtMeta,
        district.isAcceptableOrUnknown(data['district']!, _districtMeta),
      );
    }
    if (data.containsKey('look_for')) {
      context.handle(
        _lookForMeta,
        lookFor.isAcceptableOrUnknown(data['look_for']!, _lookForMeta),
      );
    }
    if (data.containsKey('notes')) {
      context.handle(
        _notesMeta,
        notes.isAcceptableOrUnknown(data['notes']!, _notesMeta),
      );
    }
    if (data.containsKey('last_contact_label')) {
      context.handle(
        _lastContactLabelMeta,
        lastContactLabel.isAcceptableOrUnknown(
          data['last_contact_label']!,
          _lastContactLabelMeta,
        ),
      );
    }
    if (data.containsKey('created_at_utc')) {
      context.handle(
        _createdAtUtcMeta,
        createdAtUtc.isAcceptableOrUnknown(
          data['created_at_utc']!,
          _createdAtUtcMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_createdAtUtcMeta);
    }
    if (data.containsKey('updated_at_utc')) {
      context.handle(
        _updatedAtUtcMeta,
        updatedAtUtc.isAcceptableOrUnknown(
          data['updated_at_utc']!,
          _updatedAtUtcMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_updatedAtUtcMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Customer map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Customer(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      phone: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}phone'],
      )!,
      email: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}email'],
      )!,
      place: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}place'],
      )!,
      district: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}district'],
      )!,
      lookFor: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}look_for'],
      )!,
      notes: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}notes'],
      )!,
      lastContactLabel: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}last_contact_label'],
      )!,
      createdAtUtc: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at_utc'],
      )!,
      updatedAtUtc: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at_utc'],
      )!,
    );
  }

  @override
  $CustomersTable createAlias(String alias) {
    return $CustomersTable(attachedDatabase, alias);
  }
}

class Customer extends DataClass implements Insertable<Customer> {
  final String id;
  final String name;
  final String phone;
  final String email;
  final String place;
  final String district;
  final String lookFor;
  final String notes;
  final String lastContactLabel;
  final DateTime createdAtUtc;
  final DateTime updatedAtUtc;
  const Customer({
    required this.id,
    required this.name,
    required this.phone,
    required this.email,
    required this.place,
    required this.district,
    required this.lookFor,
    required this.notes,
    required this.lastContactLabel,
    required this.createdAtUtc,
    required this.updatedAtUtc,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['name'] = Variable<String>(name);
    map['phone'] = Variable<String>(phone);
    map['email'] = Variable<String>(email);
    map['place'] = Variable<String>(place);
    map['district'] = Variable<String>(district);
    map['look_for'] = Variable<String>(lookFor);
    map['notes'] = Variable<String>(notes);
    map['last_contact_label'] = Variable<String>(lastContactLabel);
    map['created_at_utc'] = Variable<DateTime>(createdAtUtc);
    map['updated_at_utc'] = Variable<DateTime>(updatedAtUtc);
    return map;
  }

  CustomersCompanion toCompanion(bool nullToAbsent) {
    return CustomersCompanion(
      id: Value(id),
      name: Value(name),
      phone: Value(phone),
      email: Value(email),
      place: Value(place),
      district: Value(district),
      lookFor: Value(lookFor),
      notes: Value(notes),
      lastContactLabel: Value(lastContactLabel),
      createdAtUtc: Value(createdAtUtc),
      updatedAtUtc: Value(updatedAtUtc),
    );
  }

  factory Customer.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Customer(
      id: serializer.fromJson<String>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      phone: serializer.fromJson<String>(json['phone']),
      email: serializer.fromJson<String>(json['email']),
      place: serializer.fromJson<String>(json['place']),
      district: serializer.fromJson<String>(json['district']),
      lookFor: serializer.fromJson<String>(json['lookFor']),
      notes: serializer.fromJson<String>(json['notes']),
      lastContactLabel: serializer.fromJson<String>(json['lastContactLabel']),
      createdAtUtc: serializer.fromJson<DateTime>(json['createdAtUtc']),
      updatedAtUtc: serializer.fromJson<DateTime>(json['updatedAtUtc']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'name': serializer.toJson<String>(name),
      'phone': serializer.toJson<String>(phone),
      'email': serializer.toJson<String>(email),
      'place': serializer.toJson<String>(place),
      'district': serializer.toJson<String>(district),
      'lookFor': serializer.toJson<String>(lookFor),
      'notes': serializer.toJson<String>(notes),
      'lastContactLabel': serializer.toJson<String>(lastContactLabel),
      'createdAtUtc': serializer.toJson<DateTime>(createdAtUtc),
      'updatedAtUtc': serializer.toJson<DateTime>(updatedAtUtc),
    };
  }

  Customer copyWith({
    String? id,
    String? name,
    String? phone,
    String? email,
    String? place,
    String? district,
    String? lookFor,
    String? notes,
    String? lastContactLabel,
    DateTime? createdAtUtc,
    DateTime? updatedAtUtc,
  }) => Customer(
    id: id ?? this.id,
    name: name ?? this.name,
    phone: phone ?? this.phone,
    email: email ?? this.email,
    place: place ?? this.place,
    district: district ?? this.district,
    lookFor: lookFor ?? this.lookFor,
    notes: notes ?? this.notes,
    lastContactLabel: lastContactLabel ?? this.lastContactLabel,
    createdAtUtc: createdAtUtc ?? this.createdAtUtc,
    updatedAtUtc: updatedAtUtc ?? this.updatedAtUtc,
  );
  Customer copyWithCompanion(CustomersCompanion data) {
    return Customer(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      phone: data.phone.present ? data.phone.value : this.phone,
      email: data.email.present ? data.email.value : this.email,
      place: data.place.present ? data.place.value : this.place,
      district: data.district.present ? data.district.value : this.district,
      lookFor: data.lookFor.present ? data.lookFor.value : this.lookFor,
      notes: data.notes.present ? data.notes.value : this.notes,
      lastContactLabel: data.lastContactLabel.present
          ? data.lastContactLabel.value
          : this.lastContactLabel,
      createdAtUtc: data.createdAtUtc.present
          ? data.createdAtUtc.value
          : this.createdAtUtc,
      updatedAtUtc: data.updatedAtUtc.present
          ? data.updatedAtUtc.value
          : this.updatedAtUtc,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Customer(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('phone: $phone, ')
          ..write('email: $email, ')
          ..write('place: $place, ')
          ..write('district: $district, ')
          ..write('lookFor: $lookFor, ')
          ..write('notes: $notes, ')
          ..write('lastContactLabel: $lastContactLabel, ')
          ..write('createdAtUtc: $createdAtUtc, ')
          ..write('updatedAtUtc: $updatedAtUtc')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    name,
    phone,
    email,
    place,
    district,
    lookFor,
    notes,
    lastContactLabel,
    createdAtUtc,
    updatedAtUtc,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Customer &&
          other.id == this.id &&
          other.name == this.name &&
          other.phone == this.phone &&
          other.email == this.email &&
          other.place == this.place &&
          other.district == this.district &&
          other.lookFor == this.lookFor &&
          other.notes == this.notes &&
          other.lastContactLabel == this.lastContactLabel &&
          other.createdAtUtc == this.createdAtUtc &&
          other.updatedAtUtc == this.updatedAtUtc);
}

class CustomersCompanion extends UpdateCompanion<Customer> {
  final Value<String> id;
  final Value<String> name;
  final Value<String> phone;
  final Value<String> email;
  final Value<String> place;
  final Value<String> district;
  final Value<String> lookFor;
  final Value<String> notes;
  final Value<String> lastContactLabel;
  final Value<DateTime> createdAtUtc;
  final Value<DateTime> updatedAtUtc;
  final Value<int> rowid;
  const CustomersCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.phone = const Value.absent(),
    this.email = const Value.absent(),
    this.place = const Value.absent(),
    this.district = const Value.absent(),
    this.lookFor = const Value.absent(),
    this.notes = const Value.absent(),
    this.lastContactLabel = const Value.absent(),
    this.createdAtUtc = const Value.absent(),
    this.updatedAtUtc = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  CustomersCompanion.insert({
    required String id,
    required String name,
    this.phone = const Value.absent(),
    this.email = const Value.absent(),
    this.place = const Value.absent(),
    this.district = const Value.absent(),
    this.lookFor = const Value.absent(),
    this.notes = const Value.absent(),
    this.lastContactLabel = const Value.absent(),
    required DateTime createdAtUtc,
    required DateTime updatedAtUtc,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       name = Value(name),
       createdAtUtc = Value(createdAtUtc),
       updatedAtUtc = Value(updatedAtUtc);
  static Insertable<Customer> custom({
    Expression<String>? id,
    Expression<String>? name,
    Expression<String>? phone,
    Expression<String>? email,
    Expression<String>? place,
    Expression<String>? district,
    Expression<String>? lookFor,
    Expression<String>? notes,
    Expression<String>? lastContactLabel,
    Expression<DateTime>? createdAtUtc,
    Expression<DateTime>? updatedAtUtc,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (phone != null) 'phone': phone,
      if (email != null) 'email': email,
      if (place != null) 'place': place,
      if (district != null) 'district': district,
      if (lookFor != null) 'look_for': lookFor,
      if (notes != null) 'notes': notes,
      if (lastContactLabel != null) 'last_contact_label': lastContactLabel,
      if (createdAtUtc != null) 'created_at_utc': createdAtUtc,
      if (updatedAtUtc != null) 'updated_at_utc': updatedAtUtc,
      if (rowid != null) 'rowid': rowid,
    });
  }

  CustomersCompanion copyWith({
    Value<String>? id,
    Value<String>? name,
    Value<String>? phone,
    Value<String>? email,
    Value<String>? place,
    Value<String>? district,
    Value<String>? lookFor,
    Value<String>? notes,
    Value<String>? lastContactLabel,
    Value<DateTime>? createdAtUtc,
    Value<DateTime>? updatedAtUtc,
    Value<int>? rowid,
  }) {
    return CustomersCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      phone: phone ?? this.phone,
      email: email ?? this.email,
      place: place ?? this.place,
      district: district ?? this.district,
      lookFor: lookFor ?? this.lookFor,
      notes: notes ?? this.notes,
      lastContactLabel: lastContactLabel ?? this.lastContactLabel,
      createdAtUtc: createdAtUtc ?? this.createdAtUtc,
      updatedAtUtc: updatedAtUtc ?? this.updatedAtUtc,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (phone.present) {
      map['phone'] = Variable<String>(phone.value);
    }
    if (email.present) {
      map['email'] = Variable<String>(email.value);
    }
    if (place.present) {
      map['place'] = Variable<String>(place.value);
    }
    if (district.present) {
      map['district'] = Variable<String>(district.value);
    }
    if (lookFor.present) {
      map['look_for'] = Variable<String>(lookFor.value);
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    if (lastContactLabel.present) {
      map['last_contact_label'] = Variable<String>(lastContactLabel.value);
    }
    if (createdAtUtc.present) {
      map['created_at_utc'] = Variable<DateTime>(createdAtUtc.value);
    }
    if (updatedAtUtc.present) {
      map['updated_at_utc'] = Variable<DateTime>(updatedAtUtc.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('CustomersCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('phone: $phone, ')
          ..write('email: $email, ')
          ..write('place: $place, ')
          ..write('district: $district, ')
          ..write('lookFor: $lookFor, ')
          ..write('notes: $notes, ')
          ..write('lastContactLabel: $lastContactLabel, ')
          ..write('createdAtUtc: $createdAtUtc, ')
          ..write('updatedAtUtc: $updatedAtUtc, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $CustomerRequirementsTable extends CustomerRequirements
    with TableInfo<$CustomerRequirementsTable, CustomerRequirement> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $CustomerRequirementsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _customerIdMeta = const VerificationMeta(
    'customerId',
  );
  @override
  late final GeneratedColumn<String> customerId = GeneratedColumn<String>(
    'customer_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'UNIQUE REFERENCES customers (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _preferredCategoryMeta = const VerificationMeta(
    'preferredCategory',
  );
  @override
  late final GeneratedColumn<String> preferredCategory =
      GeneratedColumn<String>(
        'preferred_category',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
        defaultValue: const Constant('land'),
      );
  static const VerificationMeta _minBudgetPaiseMeta = const VerificationMeta(
    'minBudgetPaise',
  );
  @override
  late final GeneratedColumn<int> minBudgetPaise = GeneratedColumn<int>(
    'min_budget_paise',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _maxBudgetPaiseMeta = const VerificationMeta(
    'maxBudgetPaise',
  );
  @override
  late final GeneratedColumn<int> maxBudgetPaise = GeneratedColumn<int>(
    'max_budget_paise',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _preferredVillagesJsonMeta =
      const VerificationMeta('preferredVillagesJson');
  @override
  late final GeneratedColumn<String> preferredVillagesJson =
      GeneratedColumn<String>(
        'preferred_villages_json',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
        defaultValue: const Constant('[]'),
      );
  static const VerificationMeta _minAreaSqFtX100Meta = const VerificationMeta(
    'minAreaSqFtX100',
  );
  @override
  late final GeneratedColumn<int> minAreaSqFtX100 = GeneratedColumn<int>(
    'min_area_sq_ft_x100',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _maxAreaSqFtX100Meta = const VerificationMeta(
    'maxAreaSqFtX100',
  );
  @override
  late final GeneratedColumn<int> maxAreaSqFtX100 = GeneratedColumn<int>(
    'max_area_sq_ft_x100',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _preferredFacingMeta = const VerificationMeta(
    'preferredFacing',
  );
  @override
  late final GeneratedColumn<String> preferredFacing = GeneratedColumn<String>(
    'preferred_facing',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _bankLoanRequiredMeta = const VerificationMeta(
    'bankLoanRequired',
  );
  @override
  late final GeneratedColumn<bool> bankLoanRequired = GeneratedColumn<bool>(
    'bank_loan_required',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("bank_loan_required" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _additionalRequirementsMeta =
      const VerificationMeta('additionalRequirements');
  @override
  late final GeneratedColumn<String> additionalRequirements =
      GeneratedColumn<String>(
        'additional_requirements',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
        defaultValue: const Constant(''),
      );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    customerId,
    preferredCategory,
    minBudgetPaise,
    maxBudgetPaise,
    preferredVillagesJson,
    minAreaSqFtX100,
    maxAreaSqFtX100,
    preferredFacing,
    bankLoanRequired,
    additionalRequirements,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'customer_requirements';
  @override
  VerificationContext validateIntegrity(
    Insertable<CustomerRequirement> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('customer_id')) {
      context.handle(
        _customerIdMeta,
        customerId.isAcceptableOrUnknown(data['customer_id']!, _customerIdMeta),
      );
    } else if (isInserting) {
      context.missing(_customerIdMeta);
    }
    if (data.containsKey('preferred_category')) {
      context.handle(
        _preferredCategoryMeta,
        preferredCategory.isAcceptableOrUnknown(
          data['preferred_category']!,
          _preferredCategoryMeta,
        ),
      );
    }
    if (data.containsKey('min_budget_paise')) {
      context.handle(
        _minBudgetPaiseMeta,
        minBudgetPaise.isAcceptableOrUnknown(
          data['min_budget_paise']!,
          _minBudgetPaiseMeta,
        ),
      );
    }
    if (data.containsKey('max_budget_paise')) {
      context.handle(
        _maxBudgetPaiseMeta,
        maxBudgetPaise.isAcceptableOrUnknown(
          data['max_budget_paise']!,
          _maxBudgetPaiseMeta,
        ),
      );
    }
    if (data.containsKey('preferred_villages_json')) {
      context.handle(
        _preferredVillagesJsonMeta,
        preferredVillagesJson.isAcceptableOrUnknown(
          data['preferred_villages_json']!,
          _preferredVillagesJsonMeta,
        ),
      );
    }
    if (data.containsKey('min_area_sq_ft_x100')) {
      context.handle(
        _minAreaSqFtX100Meta,
        minAreaSqFtX100.isAcceptableOrUnknown(
          data['min_area_sq_ft_x100']!,
          _minAreaSqFtX100Meta,
        ),
      );
    }
    if (data.containsKey('max_area_sq_ft_x100')) {
      context.handle(
        _maxAreaSqFtX100Meta,
        maxAreaSqFtX100.isAcceptableOrUnknown(
          data['max_area_sq_ft_x100']!,
          _maxAreaSqFtX100Meta,
        ),
      );
    }
    if (data.containsKey('preferred_facing')) {
      context.handle(
        _preferredFacingMeta,
        preferredFacing.isAcceptableOrUnknown(
          data['preferred_facing']!,
          _preferredFacingMeta,
        ),
      );
    }
    if (data.containsKey('bank_loan_required')) {
      context.handle(
        _bankLoanRequiredMeta,
        bankLoanRequired.isAcceptableOrUnknown(
          data['bank_loan_required']!,
          _bankLoanRequiredMeta,
        ),
      );
    }
    if (data.containsKey('additional_requirements')) {
      context.handle(
        _additionalRequirementsMeta,
        additionalRequirements.isAcceptableOrUnknown(
          data['additional_requirements']!,
          _additionalRequirementsMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  CustomerRequirement map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return CustomerRequirement(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      customerId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}customer_id'],
      )!,
      preferredCategory: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}preferred_category'],
      )!,
      minBudgetPaise: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}min_budget_paise'],
      )!,
      maxBudgetPaise: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}max_budget_paise'],
      )!,
      preferredVillagesJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}preferred_villages_json'],
      )!,
      minAreaSqFtX100: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}min_area_sq_ft_x100'],
      )!,
      maxAreaSqFtX100: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}max_area_sq_ft_x100'],
      )!,
      preferredFacing: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}preferred_facing'],
      ),
      bankLoanRequired: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}bank_loan_required'],
      )!,
      additionalRequirements: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}additional_requirements'],
      )!,
    );
  }

  @override
  $CustomerRequirementsTable createAlias(String alias) {
    return $CustomerRequirementsTable(attachedDatabase, alias);
  }
}

class CustomerRequirement extends DataClass
    implements Insertable<CustomerRequirement> {
  final String id;
  final String customerId;
  final String preferredCategory;
  final int minBudgetPaise;
  final int maxBudgetPaise;
  final String preferredVillagesJson;
  final int minAreaSqFtX100;
  final int maxAreaSqFtX100;
  final String? preferredFacing;
  final bool bankLoanRequired;
  final String additionalRequirements;
  const CustomerRequirement({
    required this.id,
    required this.customerId,
    required this.preferredCategory,
    required this.minBudgetPaise,
    required this.maxBudgetPaise,
    required this.preferredVillagesJson,
    required this.minAreaSqFtX100,
    required this.maxAreaSqFtX100,
    this.preferredFacing,
    required this.bankLoanRequired,
    required this.additionalRequirements,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['customer_id'] = Variable<String>(customerId);
    map['preferred_category'] = Variable<String>(preferredCategory);
    map['min_budget_paise'] = Variable<int>(minBudgetPaise);
    map['max_budget_paise'] = Variable<int>(maxBudgetPaise);
    map['preferred_villages_json'] = Variable<String>(preferredVillagesJson);
    map['min_area_sq_ft_x100'] = Variable<int>(minAreaSqFtX100);
    map['max_area_sq_ft_x100'] = Variable<int>(maxAreaSqFtX100);
    if (!nullToAbsent || preferredFacing != null) {
      map['preferred_facing'] = Variable<String>(preferredFacing);
    }
    map['bank_loan_required'] = Variable<bool>(bankLoanRequired);
    map['additional_requirements'] = Variable<String>(additionalRequirements);
    return map;
  }

  CustomerRequirementsCompanion toCompanion(bool nullToAbsent) {
    return CustomerRequirementsCompanion(
      id: Value(id),
      customerId: Value(customerId),
      preferredCategory: Value(preferredCategory),
      minBudgetPaise: Value(minBudgetPaise),
      maxBudgetPaise: Value(maxBudgetPaise),
      preferredVillagesJson: Value(preferredVillagesJson),
      minAreaSqFtX100: Value(minAreaSqFtX100),
      maxAreaSqFtX100: Value(maxAreaSqFtX100),
      preferredFacing: preferredFacing == null && nullToAbsent
          ? const Value.absent()
          : Value(preferredFacing),
      bankLoanRequired: Value(bankLoanRequired),
      additionalRequirements: Value(additionalRequirements),
    );
  }

  factory CustomerRequirement.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return CustomerRequirement(
      id: serializer.fromJson<String>(json['id']),
      customerId: serializer.fromJson<String>(json['customerId']),
      preferredCategory: serializer.fromJson<String>(json['preferredCategory']),
      minBudgetPaise: serializer.fromJson<int>(json['minBudgetPaise']),
      maxBudgetPaise: serializer.fromJson<int>(json['maxBudgetPaise']),
      preferredVillagesJson: serializer.fromJson<String>(
        json['preferredVillagesJson'],
      ),
      minAreaSqFtX100: serializer.fromJson<int>(json['minAreaSqFtX100']),
      maxAreaSqFtX100: serializer.fromJson<int>(json['maxAreaSqFtX100']),
      preferredFacing: serializer.fromJson<String?>(json['preferredFacing']),
      bankLoanRequired: serializer.fromJson<bool>(json['bankLoanRequired']),
      additionalRequirements: serializer.fromJson<String>(
        json['additionalRequirements'],
      ),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'customerId': serializer.toJson<String>(customerId),
      'preferredCategory': serializer.toJson<String>(preferredCategory),
      'minBudgetPaise': serializer.toJson<int>(minBudgetPaise),
      'maxBudgetPaise': serializer.toJson<int>(maxBudgetPaise),
      'preferredVillagesJson': serializer.toJson<String>(preferredVillagesJson),
      'minAreaSqFtX100': serializer.toJson<int>(minAreaSqFtX100),
      'maxAreaSqFtX100': serializer.toJson<int>(maxAreaSqFtX100),
      'preferredFacing': serializer.toJson<String?>(preferredFacing),
      'bankLoanRequired': serializer.toJson<bool>(bankLoanRequired),
      'additionalRequirements': serializer.toJson<String>(
        additionalRequirements,
      ),
    };
  }

  CustomerRequirement copyWith({
    String? id,
    String? customerId,
    String? preferredCategory,
    int? minBudgetPaise,
    int? maxBudgetPaise,
    String? preferredVillagesJson,
    int? minAreaSqFtX100,
    int? maxAreaSqFtX100,
    Value<String?> preferredFacing = const Value.absent(),
    bool? bankLoanRequired,
    String? additionalRequirements,
  }) => CustomerRequirement(
    id: id ?? this.id,
    customerId: customerId ?? this.customerId,
    preferredCategory: preferredCategory ?? this.preferredCategory,
    minBudgetPaise: minBudgetPaise ?? this.minBudgetPaise,
    maxBudgetPaise: maxBudgetPaise ?? this.maxBudgetPaise,
    preferredVillagesJson: preferredVillagesJson ?? this.preferredVillagesJson,
    minAreaSqFtX100: minAreaSqFtX100 ?? this.minAreaSqFtX100,
    maxAreaSqFtX100: maxAreaSqFtX100 ?? this.maxAreaSqFtX100,
    preferredFacing: preferredFacing.present
        ? preferredFacing.value
        : this.preferredFacing,
    bankLoanRequired: bankLoanRequired ?? this.bankLoanRequired,
    additionalRequirements:
        additionalRequirements ?? this.additionalRequirements,
  );
  CustomerRequirement copyWithCompanion(CustomerRequirementsCompanion data) {
    return CustomerRequirement(
      id: data.id.present ? data.id.value : this.id,
      customerId: data.customerId.present
          ? data.customerId.value
          : this.customerId,
      preferredCategory: data.preferredCategory.present
          ? data.preferredCategory.value
          : this.preferredCategory,
      minBudgetPaise: data.minBudgetPaise.present
          ? data.minBudgetPaise.value
          : this.minBudgetPaise,
      maxBudgetPaise: data.maxBudgetPaise.present
          ? data.maxBudgetPaise.value
          : this.maxBudgetPaise,
      preferredVillagesJson: data.preferredVillagesJson.present
          ? data.preferredVillagesJson.value
          : this.preferredVillagesJson,
      minAreaSqFtX100: data.minAreaSqFtX100.present
          ? data.minAreaSqFtX100.value
          : this.minAreaSqFtX100,
      maxAreaSqFtX100: data.maxAreaSqFtX100.present
          ? data.maxAreaSqFtX100.value
          : this.maxAreaSqFtX100,
      preferredFacing: data.preferredFacing.present
          ? data.preferredFacing.value
          : this.preferredFacing,
      bankLoanRequired: data.bankLoanRequired.present
          ? data.bankLoanRequired.value
          : this.bankLoanRequired,
      additionalRequirements: data.additionalRequirements.present
          ? data.additionalRequirements.value
          : this.additionalRequirements,
    );
  }

  @override
  String toString() {
    return (StringBuffer('CustomerRequirement(')
          ..write('id: $id, ')
          ..write('customerId: $customerId, ')
          ..write('preferredCategory: $preferredCategory, ')
          ..write('minBudgetPaise: $minBudgetPaise, ')
          ..write('maxBudgetPaise: $maxBudgetPaise, ')
          ..write('preferredVillagesJson: $preferredVillagesJson, ')
          ..write('minAreaSqFtX100: $minAreaSqFtX100, ')
          ..write('maxAreaSqFtX100: $maxAreaSqFtX100, ')
          ..write('preferredFacing: $preferredFacing, ')
          ..write('bankLoanRequired: $bankLoanRequired, ')
          ..write('additionalRequirements: $additionalRequirements')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    customerId,
    preferredCategory,
    minBudgetPaise,
    maxBudgetPaise,
    preferredVillagesJson,
    minAreaSqFtX100,
    maxAreaSqFtX100,
    preferredFacing,
    bankLoanRequired,
    additionalRequirements,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is CustomerRequirement &&
          other.id == this.id &&
          other.customerId == this.customerId &&
          other.preferredCategory == this.preferredCategory &&
          other.minBudgetPaise == this.minBudgetPaise &&
          other.maxBudgetPaise == this.maxBudgetPaise &&
          other.preferredVillagesJson == this.preferredVillagesJson &&
          other.minAreaSqFtX100 == this.minAreaSqFtX100 &&
          other.maxAreaSqFtX100 == this.maxAreaSqFtX100 &&
          other.preferredFacing == this.preferredFacing &&
          other.bankLoanRequired == this.bankLoanRequired &&
          other.additionalRequirements == this.additionalRequirements);
}

class CustomerRequirementsCompanion
    extends UpdateCompanion<CustomerRequirement> {
  final Value<String> id;
  final Value<String> customerId;
  final Value<String> preferredCategory;
  final Value<int> minBudgetPaise;
  final Value<int> maxBudgetPaise;
  final Value<String> preferredVillagesJson;
  final Value<int> minAreaSqFtX100;
  final Value<int> maxAreaSqFtX100;
  final Value<String?> preferredFacing;
  final Value<bool> bankLoanRequired;
  final Value<String> additionalRequirements;
  final Value<int> rowid;
  const CustomerRequirementsCompanion({
    this.id = const Value.absent(),
    this.customerId = const Value.absent(),
    this.preferredCategory = const Value.absent(),
    this.minBudgetPaise = const Value.absent(),
    this.maxBudgetPaise = const Value.absent(),
    this.preferredVillagesJson = const Value.absent(),
    this.minAreaSqFtX100 = const Value.absent(),
    this.maxAreaSqFtX100 = const Value.absent(),
    this.preferredFacing = const Value.absent(),
    this.bankLoanRequired = const Value.absent(),
    this.additionalRequirements = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  CustomerRequirementsCompanion.insert({
    required String id,
    required String customerId,
    this.preferredCategory = const Value.absent(),
    this.minBudgetPaise = const Value.absent(),
    this.maxBudgetPaise = const Value.absent(),
    this.preferredVillagesJson = const Value.absent(),
    this.minAreaSqFtX100 = const Value.absent(),
    this.maxAreaSqFtX100 = const Value.absent(),
    this.preferredFacing = const Value.absent(),
    this.bankLoanRequired = const Value.absent(),
    this.additionalRequirements = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       customerId = Value(customerId);
  static Insertable<CustomerRequirement> custom({
    Expression<String>? id,
    Expression<String>? customerId,
    Expression<String>? preferredCategory,
    Expression<int>? minBudgetPaise,
    Expression<int>? maxBudgetPaise,
    Expression<String>? preferredVillagesJson,
    Expression<int>? minAreaSqFtX100,
    Expression<int>? maxAreaSqFtX100,
    Expression<String>? preferredFacing,
    Expression<bool>? bankLoanRequired,
    Expression<String>? additionalRequirements,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (customerId != null) 'customer_id': customerId,
      if (preferredCategory != null) 'preferred_category': preferredCategory,
      if (minBudgetPaise != null) 'min_budget_paise': minBudgetPaise,
      if (maxBudgetPaise != null) 'max_budget_paise': maxBudgetPaise,
      if (preferredVillagesJson != null)
        'preferred_villages_json': preferredVillagesJson,
      if (minAreaSqFtX100 != null) 'min_area_sq_ft_x100': minAreaSqFtX100,
      if (maxAreaSqFtX100 != null) 'max_area_sq_ft_x100': maxAreaSqFtX100,
      if (preferredFacing != null) 'preferred_facing': preferredFacing,
      if (bankLoanRequired != null) 'bank_loan_required': bankLoanRequired,
      if (additionalRequirements != null)
        'additional_requirements': additionalRequirements,
      if (rowid != null) 'rowid': rowid,
    });
  }

  CustomerRequirementsCompanion copyWith({
    Value<String>? id,
    Value<String>? customerId,
    Value<String>? preferredCategory,
    Value<int>? minBudgetPaise,
    Value<int>? maxBudgetPaise,
    Value<String>? preferredVillagesJson,
    Value<int>? minAreaSqFtX100,
    Value<int>? maxAreaSqFtX100,
    Value<String?>? preferredFacing,
    Value<bool>? bankLoanRequired,
    Value<String>? additionalRequirements,
    Value<int>? rowid,
  }) {
    return CustomerRequirementsCompanion(
      id: id ?? this.id,
      customerId: customerId ?? this.customerId,
      preferredCategory: preferredCategory ?? this.preferredCategory,
      minBudgetPaise: minBudgetPaise ?? this.minBudgetPaise,
      maxBudgetPaise: maxBudgetPaise ?? this.maxBudgetPaise,
      preferredVillagesJson:
          preferredVillagesJson ?? this.preferredVillagesJson,
      minAreaSqFtX100: minAreaSqFtX100 ?? this.minAreaSqFtX100,
      maxAreaSqFtX100: maxAreaSqFtX100 ?? this.maxAreaSqFtX100,
      preferredFacing: preferredFacing ?? this.preferredFacing,
      bankLoanRequired: bankLoanRequired ?? this.bankLoanRequired,
      additionalRequirements:
          additionalRequirements ?? this.additionalRequirements,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (customerId.present) {
      map['customer_id'] = Variable<String>(customerId.value);
    }
    if (preferredCategory.present) {
      map['preferred_category'] = Variable<String>(preferredCategory.value);
    }
    if (minBudgetPaise.present) {
      map['min_budget_paise'] = Variable<int>(minBudgetPaise.value);
    }
    if (maxBudgetPaise.present) {
      map['max_budget_paise'] = Variable<int>(maxBudgetPaise.value);
    }
    if (preferredVillagesJson.present) {
      map['preferred_villages_json'] = Variable<String>(
        preferredVillagesJson.value,
      );
    }
    if (minAreaSqFtX100.present) {
      map['min_area_sq_ft_x100'] = Variable<int>(minAreaSqFtX100.value);
    }
    if (maxAreaSqFtX100.present) {
      map['max_area_sq_ft_x100'] = Variable<int>(maxAreaSqFtX100.value);
    }
    if (preferredFacing.present) {
      map['preferred_facing'] = Variable<String>(preferredFacing.value);
    }
    if (bankLoanRequired.present) {
      map['bank_loan_required'] = Variable<bool>(bankLoanRequired.value);
    }
    if (additionalRequirements.present) {
      map['additional_requirements'] = Variable<String>(
        additionalRequirements.value,
      );
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('CustomerRequirementsCompanion(')
          ..write('id: $id, ')
          ..write('customerId: $customerId, ')
          ..write('preferredCategory: $preferredCategory, ')
          ..write('minBudgetPaise: $minBudgetPaise, ')
          ..write('maxBudgetPaise: $maxBudgetPaise, ')
          ..write('preferredVillagesJson: $preferredVillagesJson, ')
          ..write('minAreaSqFtX100: $minAreaSqFtX100, ')
          ..write('maxAreaSqFtX100: $maxAreaSqFtX100, ')
          ..write('preferredFacing: $preferredFacing, ')
          ..write('bankLoanRequired: $bankLoanRequired, ')
          ..write('additionalRequirements: $additionalRequirements, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $CustomerPropertyLinksTable extends CustomerPropertyLinks
    with TableInfo<$CustomerPropertyLinksTable, CustomerPropertyLink> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $CustomerPropertyLinksTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _customerIdMeta = const VerificationMeta(
    'customerId',
  );
  @override
  late final GeneratedColumn<String> customerId = GeneratedColumn<String>(
    'customer_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES customers (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _propertyIdMeta = const VerificationMeta(
    'propertyId',
  );
  @override
  late final GeneratedColumn<String> propertyId = GeneratedColumn<String>(
    'property_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES properties (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _interestMeta = const VerificationMeta(
    'interest',
  );
  @override
  late final GeneratedColumn<String> interest = GeneratedColumn<String>(
    'interest',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('interested'),
  );
  static const VerificationMeta _updatedAtUtcMeta = const VerificationMeta(
    'updatedAtUtc',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAtUtc = GeneratedColumn<DateTime>(
    'updated_at_utc',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    customerId,
    propertyId,
    interest,
    updatedAtUtc,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'customer_property_links';
  @override
  VerificationContext validateIntegrity(
    Insertable<CustomerPropertyLink> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('customer_id')) {
      context.handle(
        _customerIdMeta,
        customerId.isAcceptableOrUnknown(data['customer_id']!, _customerIdMeta),
      );
    } else if (isInserting) {
      context.missing(_customerIdMeta);
    }
    if (data.containsKey('property_id')) {
      context.handle(
        _propertyIdMeta,
        propertyId.isAcceptableOrUnknown(data['property_id']!, _propertyIdMeta),
      );
    } else if (isInserting) {
      context.missing(_propertyIdMeta);
    }
    if (data.containsKey('interest')) {
      context.handle(
        _interestMeta,
        interest.isAcceptableOrUnknown(data['interest']!, _interestMeta),
      );
    }
    if (data.containsKey('updated_at_utc')) {
      context.handle(
        _updatedAtUtcMeta,
        updatedAtUtc.isAcceptableOrUnknown(
          data['updated_at_utc']!,
          _updatedAtUtcMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_updatedAtUtcMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  List<Set<GeneratedColumn>> get uniqueKeys => [
    {customerId, propertyId},
  ];
  @override
  CustomerPropertyLink map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return CustomerPropertyLink(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      customerId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}customer_id'],
      )!,
      propertyId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}property_id'],
      )!,
      interest: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}interest'],
      )!,
      updatedAtUtc: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at_utc'],
      )!,
    );
  }

  @override
  $CustomerPropertyLinksTable createAlias(String alias) {
    return $CustomerPropertyLinksTable(attachedDatabase, alias);
  }
}

class CustomerPropertyLink extends DataClass
    implements Insertable<CustomerPropertyLink> {
  final String id;
  final String customerId;
  final String propertyId;
  final String interest;
  final DateTime updatedAtUtc;
  const CustomerPropertyLink({
    required this.id,
    required this.customerId,
    required this.propertyId,
    required this.interest,
    required this.updatedAtUtc,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['customer_id'] = Variable<String>(customerId);
    map['property_id'] = Variable<String>(propertyId);
    map['interest'] = Variable<String>(interest);
    map['updated_at_utc'] = Variable<DateTime>(updatedAtUtc);
    return map;
  }

  CustomerPropertyLinksCompanion toCompanion(bool nullToAbsent) {
    return CustomerPropertyLinksCompanion(
      id: Value(id),
      customerId: Value(customerId),
      propertyId: Value(propertyId),
      interest: Value(interest),
      updatedAtUtc: Value(updatedAtUtc),
    );
  }

  factory CustomerPropertyLink.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return CustomerPropertyLink(
      id: serializer.fromJson<String>(json['id']),
      customerId: serializer.fromJson<String>(json['customerId']),
      propertyId: serializer.fromJson<String>(json['propertyId']),
      interest: serializer.fromJson<String>(json['interest']),
      updatedAtUtc: serializer.fromJson<DateTime>(json['updatedAtUtc']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'customerId': serializer.toJson<String>(customerId),
      'propertyId': serializer.toJson<String>(propertyId),
      'interest': serializer.toJson<String>(interest),
      'updatedAtUtc': serializer.toJson<DateTime>(updatedAtUtc),
    };
  }

  CustomerPropertyLink copyWith({
    String? id,
    String? customerId,
    String? propertyId,
    String? interest,
    DateTime? updatedAtUtc,
  }) => CustomerPropertyLink(
    id: id ?? this.id,
    customerId: customerId ?? this.customerId,
    propertyId: propertyId ?? this.propertyId,
    interest: interest ?? this.interest,
    updatedAtUtc: updatedAtUtc ?? this.updatedAtUtc,
  );
  CustomerPropertyLink copyWithCompanion(CustomerPropertyLinksCompanion data) {
    return CustomerPropertyLink(
      id: data.id.present ? data.id.value : this.id,
      customerId: data.customerId.present
          ? data.customerId.value
          : this.customerId,
      propertyId: data.propertyId.present
          ? data.propertyId.value
          : this.propertyId,
      interest: data.interest.present ? data.interest.value : this.interest,
      updatedAtUtc: data.updatedAtUtc.present
          ? data.updatedAtUtc.value
          : this.updatedAtUtc,
    );
  }

  @override
  String toString() {
    return (StringBuffer('CustomerPropertyLink(')
          ..write('id: $id, ')
          ..write('customerId: $customerId, ')
          ..write('propertyId: $propertyId, ')
          ..write('interest: $interest, ')
          ..write('updatedAtUtc: $updatedAtUtc')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, customerId, propertyId, interest, updatedAtUtc);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is CustomerPropertyLink &&
          other.id == this.id &&
          other.customerId == this.customerId &&
          other.propertyId == this.propertyId &&
          other.interest == this.interest &&
          other.updatedAtUtc == this.updatedAtUtc);
}

class CustomerPropertyLinksCompanion
    extends UpdateCompanion<CustomerPropertyLink> {
  final Value<String> id;
  final Value<String> customerId;
  final Value<String> propertyId;
  final Value<String> interest;
  final Value<DateTime> updatedAtUtc;
  final Value<int> rowid;
  const CustomerPropertyLinksCompanion({
    this.id = const Value.absent(),
    this.customerId = const Value.absent(),
    this.propertyId = const Value.absent(),
    this.interest = const Value.absent(),
    this.updatedAtUtc = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  CustomerPropertyLinksCompanion.insert({
    required String id,
    required String customerId,
    required String propertyId,
    this.interest = const Value.absent(),
    required DateTime updatedAtUtc,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       customerId = Value(customerId),
       propertyId = Value(propertyId),
       updatedAtUtc = Value(updatedAtUtc);
  static Insertable<CustomerPropertyLink> custom({
    Expression<String>? id,
    Expression<String>? customerId,
    Expression<String>? propertyId,
    Expression<String>? interest,
    Expression<DateTime>? updatedAtUtc,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (customerId != null) 'customer_id': customerId,
      if (propertyId != null) 'property_id': propertyId,
      if (interest != null) 'interest': interest,
      if (updatedAtUtc != null) 'updated_at_utc': updatedAtUtc,
      if (rowid != null) 'rowid': rowid,
    });
  }

  CustomerPropertyLinksCompanion copyWith({
    Value<String>? id,
    Value<String>? customerId,
    Value<String>? propertyId,
    Value<String>? interest,
    Value<DateTime>? updatedAtUtc,
    Value<int>? rowid,
  }) {
    return CustomerPropertyLinksCompanion(
      id: id ?? this.id,
      customerId: customerId ?? this.customerId,
      propertyId: propertyId ?? this.propertyId,
      interest: interest ?? this.interest,
      updatedAtUtc: updatedAtUtc ?? this.updatedAtUtc,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (customerId.present) {
      map['customer_id'] = Variable<String>(customerId.value);
    }
    if (propertyId.present) {
      map['property_id'] = Variable<String>(propertyId.value);
    }
    if (interest.present) {
      map['interest'] = Variable<String>(interest.value);
    }
    if (updatedAtUtc.present) {
      map['updated_at_utc'] = Variable<DateTime>(updatedAtUtc.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('CustomerPropertyLinksCompanion(')
          ..write('id: $id, ')
          ..write('customerId: $customerId, ')
          ..write('propertyId: $propertyId, ')
          ..write('interest: $interest, ')
          ..write('updatedAtUtc: $updatedAtUtc, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $PropertyVisitsTable extends PropertyVisits
    with TableInfo<$PropertyVisitsTable, PropertyVisit> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $PropertyVisitsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _propertyIdMeta = const VerificationMeta(
    'propertyId',
  );
  @override
  late final GeneratedColumn<String> propertyId = GeneratedColumn<String>(
    'property_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES properties (id) ON DELETE SET NULL',
    ),
  );
  static const VerificationMeta _propertyCodeMeta = const VerificationMeta(
    'propertyCode',
  );
  @override
  late final GeneratedColumn<String> propertyCode = GeneratedColumn<String>(
    'property_code',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _customerIdMeta = const VerificationMeta(
    'customerId',
  );
  @override
  late final GeneratedColumn<String> customerId = GeneratedColumn<String>(
    'customer_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES customers (id) ON DELETE SET NULL',
    ),
  );
  static const VerificationMeta _customerNameMeta = const VerificationMeta(
    'customerName',
  );
  @override
  late final GeneratedColumn<String> customerName = GeneratedColumn<String>(
    'customer_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _visitDateUtcMeta = const VerificationMeta(
    'visitDateUtc',
  );
  @override
  late final GeneratedColumn<DateTime> visitDateUtc = GeneratedColumn<DateTime>(
    'visit_date_utc',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _visitTimeMeta = const VerificationMeta(
    'visitTime',
  );
  @override
  late final GeneratedColumn<String> visitTime = GeneratedColumn<String>(
    'visit_time',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('10:00'),
  );
  static const VerificationMeta _ratingMeta = const VerificationMeta('rating');
  @override
  late final GeneratedColumn<int> rating = GeneratedColumn<int>(
    'rating',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _outcomeMeta = const VerificationMeta(
    'outcome',
  );
  @override
  late final GeneratedColumn<String> outcome = GeneratedColumn<String>(
    'outcome',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _commentsMeta = const VerificationMeta(
    'comments',
  );
  @override
  late final GeneratedColumn<String> comments = GeneratedColumn<String>(
    'comments',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _notesMeta = const VerificationMeta('notes');
  @override
  late final GeneratedColumn<String> notes = GeneratedColumn<String>(
    'notes',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _createdAtUtcMeta = const VerificationMeta(
    'createdAtUtc',
  );
  @override
  late final GeneratedColumn<DateTime> createdAtUtc = GeneratedColumn<DateTime>(
    'created_at_utc',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    propertyId,
    propertyCode,
    customerId,
    customerName,
    visitDateUtc,
    visitTime,
    rating,
    outcome,
    comments,
    notes,
    createdAtUtc,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'property_visits';
  @override
  VerificationContext validateIntegrity(
    Insertable<PropertyVisit> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('property_id')) {
      context.handle(
        _propertyIdMeta,
        propertyId.isAcceptableOrUnknown(data['property_id']!, _propertyIdMeta),
      );
    }
    if (data.containsKey('property_code')) {
      context.handle(
        _propertyCodeMeta,
        propertyCode.isAcceptableOrUnknown(
          data['property_code']!,
          _propertyCodeMeta,
        ),
      );
    }
    if (data.containsKey('customer_id')) {
      context.handle(
        _customerIdMeta,
        customerId.isAcceptableOrUnknown(data['customer_id']!, _customerIdMeta),
      );
    }
    if (data.containsKey('customer_name')) {
      context.handle(
        _customerNameMeta,
        customerName.isAcceptableOrUnknown(
          data['customer_name']!,
          _customerNameMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_customerNameMeta);
    }
    if (data.containsKey('visit_date_utc')) {
      context.handle(
        _visitDateUtcMeta,
        visitDateUtc.isAcceptableOrUnknown(
          data['visit_date_utc']!,
          _visitDateUtcMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_visitDateUtcMeta);
    }
    if (data.containsKey('visit_time')) {
      context.handle(
        _visitTimeMeta,
        visitTime.isAcceptableOrUnknown(data['visit_time']!, _visitTimeMeta),
      );
    }
    if (data.containsKey('rating')) {
      context.handle(
        _ratingMeta,
        rating.isAcceptableOrUnknown(data['rating']!, _ratingMeta),
      );
    }
    if (data.containsKey('outcome')) {
      context.handle(
        _outcomeMeta,
        outcome.isAcceptableOrUnknown(data['outcome']!, _outcomeMeta),
      );
    }
    if (data.containsKey('comments')) {
      context.handle(
        _commentsMeta,
        comments.isAcceptableOrUnknown(data['comments']!, _commentsMeta),
      );
    }
    if (data.containsKey('notes')) {
      context.handle(
        _notesMeta,
        notes.isAcceptableOrUnknown(data['notes']!, _notesMeta),
      );
    }
    if (data.containsKey('created_at_utc')) {
      context.handle(
        _createdAtUtcMeta,
        createdAtUtc.isAcceptableOrUnknown(
          data['created_at_utc']!,
          _createdAtUtcMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_createdAtUtcMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  PropertyVisit map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return PropertyVisit(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      propertyId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}property_id'],
      ),
      propertyCode: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}property_code'],
      )!,
      customerId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}customer_id'],
      ),
      customerName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}customer_name'],
      )!,
      visitDateUtc: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}visit_date_utc'],
      )!,
      visitTime: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}visit_time'],
      )!,
      rating: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}rating'],
      )!,
      outcome: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}outcome'],
      ),
      comments: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}comments'],
      )!,
      notes: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}notes'],
      )!,
      createdAtUtc: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at_utc'],
      )!,
    );
  }

  @override
  $PropertyVisitsTable createAlias(String alias) {
    return $PropertyVisitsTable(attachedDatabase, alias);
  }
}

class PropertyVisit extends DataClass implements Insertable<PropertyVisit> {
  final String id;
  final String? propertyId;
  final String propertyCode;
  final String? customerId;
  final String customerName;
  final DateTime visitDateUtc;
  final String visitTime;
  final int rating;
  final String? outcome;
  final String comments;
  final String notes;
  final DateTime createdAtUtc;
  const PropertyVisit({
    required this.id,
    this.propertyId,
    required this.propertyCode,
    this.customerId,
    required this.customerName,
    required this.visitDateUtc,
    required this.visitTime,
    required this.rating,
    this.outcome,
    required this.comments,
    required this.notes,
    required this.createdAtUtc,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    if (!nullToAbsent || propertyId != null) {
      map['property_id'] = Variable<String>(propertyId);
    }
    map['property_code'] = Variable<String>(propertyCode);
    if (!nullToAbsent || customerId != null) {
      map['customer_id'] = Variable<String>(customerId);
    }
    map['customer_name'] = Variable<String>(customerName);
    map['visit_date_utc'] = Variable<DateTime>(visitDateUtc);
    map['visit_time'] = Variable<String>(visitTime);
    map['rating'] = Variable<int>(rating);
    if (!nullToAbsent || outcome != null) {
      map['outcome'] = Variable<String>(outcome);
    }
    map['comments'] = Variable<String>(comments);
    map['notes'] = Variable<String>(notes);
    map['created_at_utc'] = Variable<DateTime>(createdAtUtc);
    return map;
  }

  PropertyVisitsCompanion toCompanion(bool nullToAbsent) {
    return PropertyVisitsCompanion(
      id: Value(id),
      propertyId: propertyId == null && nullToAbsent
          ? const Value.absent()
          : Value(propertyId),
      propertyCode: Value(propertyCode),
      customerId: customerId == null && nullToAbsent
          ? const Value.absent()
          : Value(customerId),
      customerName: Value(customerName),
      visitDateUtc: Value(visitDateUtc),
      visitTime: Value(visitTime),
      rating: Value(rating),
      outcome: outcome == null && nullToAbsent
          ? const Value.absent()
          : Value(outcome),
      comments: Value(comments),
      notes: Value(notes),
      createdAtUtc: Value(createdAtUtc),
    );
  }

  factory PropertyVisit.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return PropertyVisit(
      id: serializer.fromJson<String>(json['id']),
      propertyId: serializer.fromJson<String?>(json['propertyId']),
      propertyCode: serializer.fromJson<String>(json['propertyCode']),
      customerId: serializer.fromJson<String?>(json['customerId']),
      customerName: serializer.fromJson<String>(json['customerName']),
      visitDateUtc: serializer.fromJson<DateTime>(json['visitDateUtc']),
      visitTime: serializer.fromJson<String>(json['visitTime']),
      rating: serializer.fromJson<int>(json['rating']),
      outcome: serializer.fromJson<String?>(json['outcome']),
      comments: serializer.fromJson<String>(json['comments']),
      notes: serializer.fromJson<String>(json['notes']),
      createdAtUtc: serializer.fromJson<DateTime>(json['createdAtUtc']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'propertyId': serializer.toJson<String?>(propertyId),
      'propertyCode': serializer.toJson<String>(propertyCode),
      'customerId': serializer.toJson<String?>(customerId),
      'customerName': serializer.toJson<String>(customerName),
      'visitDateUtc': serializer.toJson<DateTime>(visitDateUtc),
      'visitTime': serializer.toJson<String>(visitTime),
      'rating': serializer.toJson<int>(rating),
      'outcome': serializer.toJson<String?>(outcome),
      'comments': serializer.toJson<String>(comments),
      'notes': serializer.toJson<String>(notes),
      'createdAtUtc': serializer.toJson<DateTime>(createdAtUtc),
    };
  }

  PropertyVisit copyWith({
    String? id,
    Value<String?> propertyId = const Value.absent(),
    String? propertyCode,
    Value<String?> customerId = const Value.absent(),
    String? customerName,
    DateTime? visitDateUtc,
    String? visitTime,
    int? rating,
    Value<String?> outcome = const Value.absent(),
    String? comments,
    String? notes,
    DateTime? createdAtUtc,
  }) => PropertyVisit(
    id: id ?? this.id,
    propertyId: propertyId.present ? propertyId.value : this.propertyId,
    propertyCode: propertyCode ?? this.propertyCode,
    customerId: customerId.present ? customerId.value : this.customerId,
    customerName: customerName ?? this.customerName,
    visitDateUtc: visitDateUtc ?? this.visitDateUtc,
    visitTime: visitTime ?? this.visitTime,
    rating: rating ?? this.rating,
    outcome: outcome.present ? outcome.value : this.outcome,
    comments: comments ?? this.comments,
    notes: notes ?? this.notes,
    createdAtUtc: createdAtUtc ?? this.createdAtUtc,
  );
  PropertyVisit copyWithCompanion(PropertyVisitsCompanion data) {
    return PropertyVisit(
      id: data.id.present ? data.id.value : this.id,
      propertyId: data.propertyId.present
          ? data.propertyId.value
          : this.propertyId,
      propertyCode: data.propertyCode.present
          ? data.propertyCode.value
          : this.propertyCode,
      customerId: data.customerId.present
          ? data.customerId.value
          : this.customerId,
      customerName: data.customerName.present
          ? data.customerName.value
          : this.customerName,
      visitDateUtc: data.visitDateUtc.present
          ? data.visitDateUtc.value
          : this.visitDateUtc,
      visitTime: data.visitTime.present ? data.visitTime.value : this.visitTime,
      rating: data.rating.present ? data.rating.value : this.rating,
      outcome: data.outcome.present ? data.outcome.value : this.outcome,
      comments: data.comments.present ? data.comments.value : this.comments,
      notes: data.notes.present ? data.notes.value : this.notes,
      createdAtUtc: data.createdAtUtc.present
          ? data.createdAtUtc.value
          : this.createdAtUtc,
    );
  }

  @override
  String toString() {
    return (StringBuffer('PropertyVisit(')
          ..write('id: $id, ')
          ..write('propertyId: $propertyId, ')
          ..write('propertyCode: $propertyCode, ')
          ..write('customerId: $customerId, ')
          ..write('customerName: $customerName, ')
          ..write('visitDateUtc: $visitDateUtc, ')
          ..write('visitTime: $visitTime, ')
          ..write('rating: $rating, ')
          ..write('outcome: $outcome, ')
          ..write('comments: $comments, ')
          ..write('notes: $notes, ')
          ..write('createdAtUtc: $createdAtUtc')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    propertyId,
    propertyCode,
    customerId,
    customerName,
    visitDateUtc,
    visitTime,
    rating,
    outcome,
    comments,
    notes,
    createdAtUtc,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is PropertyVisit &&
          other.id == this.id &&
          other.propertyId == this.propertyId &&
          other.propertyCode == this.propertyCode &&
          other.customerId == this.customerId &&
          other.customerName == this.customerName &&
          other.visitDateUtc == this.visitDateUtc &&
          other.visitTime == this.visitTime &&
          other.rating == this.rating &&
          other.outcome == this.outcome &&
          other.comments == this.comments &&
          other.notes == this.notes &&
          other.createdAtUtc == this.createdAtUtc);
}

class PropertyVisitsCompanion extends UpdateCompanion<PropertyVisit> {
  final Value<String> id;
  final Value<String?> propertyId;
  final Value<String> propertyCode;
  final Value<String?> customerId;
  final Value<String> customerName;
  final Value<DateTime> visitDateUtc;
  final Value<String> visitTime;
  final Value<int> rating;
  final Value<String?> outcome;
  final Value<String> comments;
  final Value<String> notes;
  final Value<DateTime> createdAtUtc;
  final Value<int> rowid;
  const PropertyVisitsCompanion({
    this.id = const Value.absent(),
    this.propertyId = const Value.absent(),
    this.propertyCode = const Value.absent(),
    this.customerId = const Value.absent(),
    this.customerName = const Value.absent(),
    this.visitDateUtc = const Value.absent(),
    this.visitTime = const Value.absent(),
    this.rating = const Value.absent(),
    this.outcome = const Value.absent(),
    this.comments = const Value.absent(),
    this.notes = const Value.absent(),
    this.createdAtUtc = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  PropertyVisitsCompanion.insert({
    required String id,
    this.propertyId = const Value.absent(),
    this.propertyCode = const Value.absent(),
    this.customerId = const Value.absent(),
    required String customerName,
    required DateTime visitDateUtc,
    this.visitTime = const Value.absent(),
    this.rating = const Value.absent(),
    this.outcome = const Value.absent(),
    this.comments = const Value.absent(),
    this.notes = const Value.absent(),
    required DateTime createdAtUtc,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       customerName = Value(customerName),
       visitDateUtc = Value(visitDateUtc),
       createdAtUtc = Value(createdAtUtc);
  static Insertable<PropertyVisit> custom({
    Expression<String>? id,
    Expression<String>? propertyId,
    Expression<String>? propertyCode,
    Expression<String>? customerId,
    Expression<String>? customerName,
    Expression<DateTime>? visitDateUtc,
    Expression<String>? visitTime,
    Expression<int>? rating,
    Expression<String>? outcome,
    Expression<String>? comments,
    Expression<String>? notes,
    Expression<DateTime>? createdAtUtc,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (propertyId != null) 'property_id': propertyId,
      if (propertyCode != null) 'property_code': propertyCode,
      if (customerId != null) 'customer_id': customerId,
      if (customerName != null) 'customer_name': customerName,
      if (visitDateUtc != null) 'visit_date_utc': visitDateUtc,
      if (visitTime != null) 'visit_time': visitTime,
      if (rating != null) 'rating': rating,
      if (outcome != null) 'outcome': outcome,
      if (comments != null) 'comments': comments,
      if (notes != null) 'notes': notes,
      if (createdAtUtc != null) 'created_at_utc': createdAtUtc,
      if (rowid != null) 'rowid': rowid,
    });
  }

  PropertyVisitsCompanion copyWith({
    Value<String>? id,
    Value<String?>? propertyId,
    Value<String>? propertyCode,
    Value<String?>? customerId,
    Value<String>? customerName,
    Value<DateTime>? visitDateUtc,
    Value<String>? visitTime,
    Value<int>? rating,
    Value<String?>? outcome,
    Value<String>? comments,
    Value<String>? notes,
    Value<DateTime>? createdAtUtc,
    Value<int>? rowid,
  }) {
    return PropertyVisitsCompanion(
      id: id ?? this.id,
      propertyId: propertyId ?? this.propertyId,
      propertyCode: propertyCode ?? this.propertyCode,
      customerId: customerId ?? this.customerId,
      customerName: customerName ?? this.customerName,
      visitDateUtc: visitDateUtc ?? this.visitDateUtc,
      visitTime: visitTime ?? this.visitTime,
      rating: rating ?? this.rating,
      outcome: outcome ?? this.outcome,
      comments: comments ?? this.comments,
      notes: notes ?? this.notes,
      createdAtUtc: createdAtUtc ?? this.createdAtUtc,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (propertyId.present) {
      map['property_id'] = Variable<String>(propertyId.value);
    }
    if (propertyCode.present) {
      map['property_code'] = Variable<String>(propertyCode.value);
    }
    if (customerId.present) {
      map['customer_id'] = Variable<String>(customerId.value);
    }
    if (customerName.present) {
      map['customer_name'] = Variable<String>(customerName.value);
    }
    if (visitDateUtc.present) {
      map['visit_date_utc'] = Variable<DateTime>(visitDateUtc.value);
    }
    if (visitTime.present) {
      map['visit_time'] = Variable<String>(visitTime.value);
    }
    if (rating.present) {
      map['rating'] = Variable<int>(rating.value);
    }
    if (outcome.present) {
      map['outcome'] = Variable<String>(outcome.value);
    }
    if (comments.present) {
      map['comments'] = Variable<String>(comments.value);
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    if (createdAtUtc.present) {
      map['created_at_utc'] = Variable<DateTime>(createdAtUtc.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('PropertyVisitsCompanion(')
          ..write('id: $id, ')
          ..write('propertyId: $propertyId, ')
          ..write('propertyCode: $propertyCode, ')
          ..write('customerId: $customerId, ')
          ..write('customerName: $customerName, ')
          ..write('visitDateUtc: $visitDateUtc, ')
          ..write('visitTime: $visitTime, ')
          ..write('rating: $rating, ')
          ..write('outcome: $outcome, ')
          ..write('comments: $comments, ')
          ..write('notes: $notes, ')
          ..write('createdAtUtc: $createdAtUtc, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $RemindersTable extends Reminders
    with TableInfo<$RemindersTable, Reminder> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $RemindersTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _titleMeta = const VerificationMeta('title');
  @override
  late final GeneratedColumn<String> title = GeneratedColumn<String>(
    'title',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _reminderTypeMeta = const VerificationMeta(
    'reminderType',
  );
  @override
  late final GeneratedColumn<String> reminderType = GeneratedColumn<String>(
    'reminder_type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _dueDateUtcMeta = const VerificationMeta(
    'dueDateUtc',
  );
  @override
  late final GeneratedColumn<DateTime> dueDateUtc = GeneratedColumn<DateTime>(
    'due_date_utc',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _dueTimeMeta = const VerificationMeta(
    'dueTime',
  );
  @override
  late final GeneratedColumn<String> dueTime = GeneratedColumn<String>(
    'due_time',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _propertyIdMeta = const VerificationMeta(
    'propertyId',
  );
  @override
  late final GeneratedColumn<String> propertyId = GeneratedColumn<String>(
    'property_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES properties (id) ON DELETE SET NULL',
    ),
  );
  static const VerificationMeta _propertyCodeMeta = const VerificationMeta(
    'propertyCode',
  );
  @override
  late final GeneratedColumn<String> propertyCode = GeneratedColumn<String>(
    'property_code',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _customerIdMeta = const VerificationMeta(
    'customerId',
  );
  @override
  late final GeneratedColumn<String> customerId = GeneratedColumn<String>(
    'customer_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES customers (id) ON DELETE SET NULL',
    ),
  );
  static const VerificationMeta _repeatModeMeta = const VerificationMeta(
    'repeatMode',
  );
  @override
  late final GeneratedColumn<String> repeatMode = GeneratedColumn<String>(
    'repeat_mode',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('none'),
  );
  static const VerificationMeta _notesMeta = const VerificationMeta('notes');
  @override
  late final GeneratedColumn<String> notes = GeneratedColumn<String>(
    'notes',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _isDoneMeta = const VerificationMeta('isDone');
  @override
  late final GeneratedColumn<bool> isDone = GeneratedColumn<bool>(
    'is_done',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_done" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _createdAtUtcMeta = const VerificationMeta(
    'createdAtUtc',
  );
  @override
  late final GeneratedColumn<DateTime> createdAtUtc = GeneratedColumn<DateTime>(
    'created_at_utc',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    title,
    reminderType,
    dueDateUtc,
    dueTime,
    propertyId,
    propertyCode,
    customerId,
    repeatMode,
    notes,
    isDone,
    createdAtUtc,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'reminders';
  @override
  VerificationContext validateIntegrity(
    Insertable<Reminder> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('title')) {
      context.handle(
        _titleMeta,
        title.isAcceptableOrUnknown(data['title']!, _titleMeta),
      );
    } else if (isInserting) {
      context.missing(_titleMeta);
    }
    if (data.containsKey('reminder_type')) {
      context.handle(
        _reminderTypeMeta,
        reminderType.isAcceptableOrUnknown(
          data['reminder_type']!,
          _reminderTypeMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_reminderTypeMeta);
    }
    if (data.containsKey('due_date_utc')) {
      context.handle(
        _dueDateUtcMeta,
        dueDateUtc.isAcceptableOrUnknown(
          data['due_date_utc']!,
          _dueDateUtcMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_dueDateUtcMeta);
    }
    if (data.containsKey('due_time')) {
      context.handle(
        _dueTimeMeta,
        dueTime.isAcceptableOrUnknown(data['due_time']!, _dueTimeMeta),
      );
    }
    if (data.containsKey('property_id')) {
      context.handle(
        _propertyIdMeta,
        propertyId.isAcceptableOrUnknown(data['property_id']!, _propertyIdMeta),
      );
    }
    if (data.containsKey('property_code')) {
      context.handle(
        _propertyCodeMeta,
        propertyCode.isAcceptableOrUnknown(
          data['property_code']!,
          _propertyCodeMeta,
        ),
      );
    }
    if (data.containsKey('customer_id')) {
      context.handle(
        _customerIdMeta,
        customerId.isAcceptableOrUnknown(data['customer_id']!, _customerIdMeta),
      );
    }
    if (data.containsKey('repeat_mode')) {
      context.handle(
        _repeatModeMeta,
        repeatMode.isAcceptableOrUnknown(data['repeat_mode']!, _repeatModeMeta),
      );
    }
    if (data.containsKey('notes')) {
      context.handle(
        _notesMeta,
        notes.isAcceptableOrUnknown(data['notes']!, _notesMeta),
      );
    }
    if (data.containsKey('is_done')) {
      context.handle(
        _isDoneMeta,
        isDone.isAcceptableOrUnknown(data['is_done']!, _isDoneMeta),
      );
    }
    if (data.containsKey('created_at_utc')) {
      context.handle(
        _createdAtUtcMeta,
        createdAtUtc.isAcceptableOrUnknown(
          data['created_at_utc']!,
          _createdAtUtcMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_createdAtUtcMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Reminder map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Reminder(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      title: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}title'],
      )!,
      reminderType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}reminder_type'],
      )!,
      dueDateUtc: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}due_date_utc'],
      )!,
      dueTime: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}due_time'],
      ),
      propertyId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}property_id'],
      ),
      propertyCode: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}property_code'],
      ),
      customerId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}customer_id'],
      ),
      repeatMode: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}repeat_mode'],
      )!,
      notes: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}notes'],
      )!,
      isDone: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_done'],
      )!,
      createdAtUtc: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at_utc'],
      )!,
    );
  }

  @override
  $RemindersTable createAlias(String alias) {
    return $RemindersTable(attachedDatabase, alias);
  }
}

class Reminder extends DataClass implements Insertable<Reminder> {
  final String id;
  final String title;
  final String reminderType;
  final DateTime dueDateUtc;
  final String? dueTime;
  final String? propertyId;
  final String? propertyCode;
  final String? customerId;
  final String repeatMode;
  final String notes;
  final bool isDone;
  final DateTime createdAtUtc;
  const Reminder({
    required this.id,
    required this.title,
    required this.reminderType,
    required this.dueDateUtc,
    this.dueTime,
    this.propertyId,
    this.propertyCode,
    this.customerId,
    required this.repeatMode,
    required this.notes,
    required this.isDone,
    required this.createdAtUtc,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['title'] = Variable<String>(title);
    map['reminder_type'] = Variable<String>(reminderType);
    map['due_date_utc'] = Variable<DateTime>(dueDateUtc);
    if (!nullToAbsent || dueTime != null) {
      map['due_time'] = Variable<String>(dueTime);
    }
    if (!nullToAbsent || propertyId != null) {
      map['property_id'] = Variable<String>(propertyId);
    }
    if (!nullToAbsent || propertyCode != null) {
      map['property_code'] = Variable<String>(propertyCode);
    }
    if (!nullToAbsent || customerId != null) {
      map['customer_id'] = Variable<String>(customerId);
    }
    map['repeat_mode'] = Variable<String>(repeatMode);
    map['notes'] = Variable<String>(notes);
    map['is_done'] = Variable<bool>(isDone);
    map['created_at_utc'] = Variable<DateTime>(createdAtUtc);
    return map;
  }

  RemindersCompanion toCompanion(bool nullToAbsent) {
    return RemindersCompanion(
      id: Value(id),
      title: Value(title),
      reminderType: Value(reminderType),
      dueDateUtc: Value(dueDateUtc),
      dueTime: dueTime == null && nullToAbsent
          ? const Value.absent()
          : Value(dueTime),
      propertyId: propertyId == null && nullToAbsent
          ? const Value.absent()
          : Value(propertyId),
      propertyCode: propertyCode == null && nullToAbsent
          ? const Value.absent()
          : Value(propertyCode),
      customerId: customerId == null && nullToAbsent
          ? const Value.absent()
          : Value(customerId),
      repeatMode: Value(repeatMode),
      notes: Value(notes),
      isDone: Value(isDone),
      createdAtUtc: Value(createdAtUtc),
    );
  }

  factory Reminder.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Reminder(
      id: serializer.fromJson<String>(json['id']),
      title: serializer.fromJson<String>(json['title']),
      reminderType: serializer.fromJson<String>(json['reminderType']),
      dueDateUtc: serializer.fromJson<DateTime>(json['dueDateUtc']),
      dueTime: serializer.fromJson<String?>(json['dueTime']),
      propertyId: serializer.fromJson<String?>(json['propertyId']),
      propertyCode: serializer.fromJson<String?>(json['propertyCode']),
      customerId: serializer.fromJson<String?>(json['customerId']),
      repeatMode: serializer.fromJson<String>(json['repeatMode']),
      notes: serializer.fromJson<String>(json['notes']),
      isDone: serializer.fromJson<bool>(json['isDone']),
      createdAtUtc: serializer.fromJson<DateTime>(json['createdAtUtc']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'title': serializer.toJson<String>(title),
      'reminderType': serializer.toJson<String>(reminderType),
      'dueDateUtc': serializer.toJson<DateTime>(dueDateUtc),
      'dueTime': serializer.toJson<String?>(dueTime),
      'propertyId': serializer.toJson<String?>(propertyId),
      'propertyCode': serializer.toJson<String?>(propertyCode),
      'customerId': serializer.toJson<String?>(customerId),
      'repeatMode': serializer.toJson<String>(repeatMode),
      'notes': serializer.toJson<String>(notes),
      'isDone': serializer.toJson<bool>(isDone),
      'createdAtUtc': serializer.toJson<DateTime>(createdAtUtc),
    };
  }

  Reminder copyWith({
    String? id,
    String? title,
    String? reminderType,
    DateTime? dueDateUtc,
    Value<String?> dueTime = const Value.absent(),
    Value<String?> propertyId = const Value.absent(),
    Value<String?> propertyCode = const Value.absent(),
    Value<String?> customerId = const Value.absent(),
    String? repeatMode,
    String? notes,
    bool? isDone,
    DateTime? createdAtUtc,
  }) => Reminder(
    id: id ?? this.id,
    title: title ?? this.title,
    reminderType: reminderType ?? this.reminderType,
    dueDateUtc: dueDateUtc ?? this.dueDateUtc,
    dueTime: dueTime.present ? dueTime.value : this.dueTime,
    propertyId: propertyId.present ? propertyId.value : this.propertyId,
    propertyCode: propertyCode.present ? propertyCode.value : this.propertyCode,
    customerId: customerId.present ? customerId.value : this.customerId,
    repeatMode: repeatMode ?? this.repeatMode,
    notes: notes ?? this.notes,
    isDone: isDone ?? this.isDone,
    createdAtUtc: createdAtUtc ?? this.createdAtUtc,
  );
  Reminder copyWithCompanion(RemindersCompanion data) {
    return Reminder(
      id: data.id.present ? data.id.value : this.id,
      title: data.title.present ? data.title.value : this.title,
      reminderType: data.reminderType.present
          ? data.reminderType.value
          : this.reminderType,
      dueDateUtc: data.dueDateUtc.present
          ? data.dueDateUtc.value
          : this.dueDateUtc,
      dueTime: data.dueTime.present ? data.dueTime.value : this.dueTime,
      propertyId: data.propertyId.present
          ? data.propertyId.value
          : this.propertyId,
      propertyCode: data.propertyCode.present
          ? data.propertyCode.value
          : this.propertyCode,
      customerId: data.customerId.present
          ? data.customerId.value
          : this.customerId,
      repeatMode: data.repeatMode.present
          ? data.repeatMode.value
          : this.repeatMode,
      notes: data.notes.present ? data.notes.value : this.notes,
      isDone: data.isDone.present ? data.isDone.value : this.isDone,
      createdAtUtc: data.createdAtUtc.present
          ? data.createdAtUtc.value
          : this.createdAtUtc,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Reminder(')
          ..write('id: $id, ')
          ..write('title: $title, ')
          ..write('reminderType: $reminderType, ')
          ..write('dueDateUtc: $dueDateUtc, ')
          ..write('dueTime: $dueTime, ')
          ..write('propertyId: $propertyId, ')
          ..write('propertyCode: $propertyCode, ')
          ..write('customerId: $customerId, ')
          ..write('repeatMode: $repeatMode, ')
          ..write('notes: $notes, ')
          ..write('isDone: $isDone, ')
          ..write('createdAtUtc: $createdAtUtc')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    title,
    reminderType,
    dueDateUtc,
    dueTime,
    propertyId,
    propertyCode,
    customerId,
    repeatMode,
    notes,
    isDone,
    createdAtUtc,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Reminder &&
          other.id == this.id &&
          other.title == this.title &&
          other.reminderType == this.reminderType &&
          other.dueDateUtc == this.dueDateUtc &&
          other.dueTime == this.dueTime &&
          other.propertyId == this.propertyId &&
          other.propertyCode == this.propertyCode &&
          other.customerId == this.customerId &&
          other.repeatMode == this.repeatMode &&
          other.notes == this.notes &&
          other.isDone == this.isDone &&
          other.createdAtUtc == this.createdAtUtc);
}

class RemindersCompanion extends UpdateCompanion<Reminder> {
  final Value<String> id;
  final Value<String> title;
  final Value<String> reminderType;
  final Value<DateTime> dueDateUtc;
  final Value<String?> dueTime;
  final Value<String?> propertyId;
  final Value<String?> propertyCode;
  final Value<String?> customerId;
  final Value<String> repeatMode;
  final Value<String> notes;
  final Value<bool> isDone;
  final Value<DateTime> createdAtUtc;
  final Value<int> rowid;
  const RemindersCompanion({
    this.id = const Value.absent(),
    this.title = const Value.absent(),
    this.reminderType = const Value.absent(),
    this.dueDateUtc = const Value.absent(),
    this.dueTime = const Value.absent(),
    this.propertyId = const Value.absent(),
    this.propertyCode = const Value.absent(),
    this.customerId = const Value.absent(),
    this.repeatMode = const Value.absent(),
    this.notes = const Value.absent(),
    this.isDone = const Value.absent(),
    this.createdAtUtc = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  RemindersCompanion.insert({
    required String id,
    required String title,
    required String reminderType,
    required DateTime dueDateUtc,
    this.dueTime = const Value.absent(),
    this.propertyId = const Value.absent(),
    this.propertyCode = const Value.absent(),
    this.customerId = const Value.absent(),
    this.repeatMode = const Value.absent(),
    this.notes = const Value.absent(),
    this.isDone = const Value.absent(),
    required DateTime createdAtUtc,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       title = Value(title),
       reminderType = Value(reminderType),
       dueDateUtc = Value(dueDateUtc),
       createdAtUtc = Value(createdAtUtc);
  static Insertable<Reminder> custom({
    Expression<String>? id,
    Expression<String>? title,
    Expression<String>? reminderType,
    Expression<DateTime>? dueDateUtc,
    Expression<String>? dueTime,
    Expression<String>? propertyId,
    Expression<String>? propertyCode,
    Expression<String>? customerId,
    Expression<String>? repeatMode,
    Expression<String>? notes,
    Expression<bool>? isDone,
    Expression<DateTime>? createdAtUtc,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (title != null) 'title': title,
      if (reminderType != null) 'reminder_type': reminderType,
      if (dueDateUtc != null) 'due_date_utc': dueDateUtc,
      if (dueTime != null) 'due_time': dueTime,
      if (propertyId != null) 'property_id': propertyId,
      if (propertyCode != null) 'property_code': propertyCode,
      if (customerId != null) 'customer_id': customerId,
      if (repeatMode != null) 'repeat_mode': repeatMode,
      if (notes != null) 'notes': notes,
      if (isDone != null) 'is_done': isDone,
      if (createdAtUtc != null) 'created_at_utc': createdAtUtc,
      if (rowid != null) 'rowid': rowid,
    });
  }

  RemindersCompanion copyWith({
    Value<String>? id,
    Value<String>? title,
    Value<String>? reminderType,
    Value<DateTime>? dueDateUtc,
    Value<String?>? dueTime,
    Value<String?>? propertyId,
    Value<String?>? propertyCode,
    Value<String?>? customerId,
    Value<String>? repeatMode,
    Value<String>? notes,
    Value<bool>? isDone,
    Value<DateTime>? createdAtUtc,
    Value<int>? rowid,
  }) {
    return RemindersCompanion(
      id: id ?? this.id,
      title: title ?? this.title,
      reminderType: reminderType ?? this.reminderType,
      dueDateUtc: dueDateUtc ?? this.dueDateUtc,
      dueTime: dueTime ?? this.dueTime,
      propertyId: propertyId ?? this.propertyId,
      propertyCode: propertyCode ?? this.propertyCode,
      customerId: customerId ?? this.customerId,
      repeatMode: repeatMode ?? this.repeatMode,
      notes: notes ?? this.notes,
      isDone: isDone ?? this.isDone,
      createdAtUtc: createdAtUtc ?? this.createdAtUtc,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (title.present) {
      map['title'] = Variable<String>(title.value);
    }
    if (reminderType.present) {
      map['reminder_type'] = Variable<String>(reminderType.value);
    }
    if (dueDateUtc.present) {
      map['due_date_utc'] = Variable<DateTime>(dueDateUtc.value);
    }
    if (dueTime.present) {
      map['due_time'] = Variable<String>(dueTime.value);
    }
    if (propertyId.present) {
      map['property_id'] = Variable<String>(propertyId.value);
    }
    if (propertyCode.present) {
      map['property_code'] = Variable<String>(propertyCode.value);
    }
    if (customerId.present) {
      map['customer_id'] = Variable<String>(customerId.value);
    }
    if (repeatMode.present) {
      map['repeat_mode'] = Variable<String>(repeatMode.value);
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    if (isDone.present) {
      map['is_done'] = Variable<bool>(isDone.value);
    }
    if (createdAtUtc.present) {
      map['created_at_utc'] = Variable<DateTime>(createdAtUtc.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('RemindersCompanion(')
          ..write('id: $id, ')
          ..write('title: $title, ')
          ..write('reminderType: $reminderType, ')
          ..write('dueDateUtc: $dueDateUtc, ')
          ..write('dueTime: $dueTime, ')
          ..write('propertyId: $propertyId, ')
          ..write('propertyCode: $propertyCode, ')
          ..write('customerId: $customerId, ')
          ..write('repeatMode: $repeatMode, ')
          ..write('notes: $notes, ')
          ..write('isDone: $isDone, ')
          ..write('createdAtUtc: $createdAtUtc, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $BrokerageRecordsTable extends BrokerageRecords
    with TableInfo<$BrokerageRecordsTable, BrokerageRecord> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $BrokerageRecordsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _propertyIdMeta = const VerificationMeta(
    'propertyId',
  );
  @override
  late final GeneratedColumn<String> propertyId = GeneratedColumn<String>(
    'property_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES properties (id) ON DELETE SET NULL',
    ),
  );
  static const VerificationMeta _propertyCodeMeta = const VerificationMeta(
    'propertyCode',
  );
  @override
  late final GeneratedColumn<String> propertyCode = GeneratedColumn<String>(
    'property_code',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _payerMeta = const VerificationMeta('payer');
  @override
  late final GeneratedColumn<String> payer = GeneratedColumn<String>(
    'payer',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('buyer'),
  );
  static const VerificationMeta _salePricePaiseMeta = const VerificationMeta(
    'salePricePaise',
  );
  @override
  late final GeneratedColumn<int> salePricePaise = GeneratedColumn<int>(
    'sale_price_paise',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _commissionTypeMeta = const VerificationMeta(
    'commissionType',
  );
  @override
  late final GeneratedColumn<String> commissionType = GeneratedColumn<String>(
    'commission_type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('percentage'),
  );
  static const VerificationMeta _percentageRateMeta = const VerificationMeta(
    'percentageRate',
  );
  @override
  late final GeneratedColumn<double> percentageRate = GeneratedColumn<double>(
    'percentage_rate',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _fixedAmountPaiseMeta = const VerificationMeta(
    'fixedAmountPaise',
  );
  @override
  late final GeneratedColumn<int> fixedAmountPaise = GeneratedColumn<int>(
    'fixed_amount_paise',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _initialReceivedPaiseMeta =
      const VerificationMeta('initialReceivedPaise');
  @override
  late final GeneratedColumn<int> initialReceivedPaise = GeneratedColumn<int>(
    'initial_received_paise',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _paymentStatusMeta = const VerificationMeta(
    'paymentStatus',
  );
  @override
  late final GeneratedColumn<String> paymentStatus = GeneratedColumn<String>(
    'payment_status',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('pending'),
  );
  static const VerificationMeta _dealDateUtcMeta = const VerificationMeta(
    'dealDateUtc',
  );
  @override
  late final GeneratedColumn<DateTime> dealDateUtc = GeneratedColumn<DateTime>(
    'deal_date_utc',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _notesMeta = const VerificationMeta('notes');
  @override
  late final GeneratedColumn<String> notes = GeneratedColumn<String>(
    'notes',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _createdAtUtcMeta = const VerificationMeta(
    'createdAtUtc',
  );
  @override
  late final GeneratedColumn<DateTime> createdAtUtc = GeneratedColumn<DateTime>(
    'created_at_utc',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    propertyId,
    propertyCode,
    payer,
    salePricePaise,
    commissionType,
    percentageRate,
    fixedAmountPaise,
    initialReceivedPaise,
    paymentStatus,
    dealDateUtc,
    notes,
    createdAtUtc,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'brokerage_records';
  @override
  VerificationContext validateIntegrity(
    Insertable<BrokerageRecord> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('property_id')) {
      context.handle(
        _propertyIdMeta,
        propertyId.isAcceptableOrUnknown(data['property_id']!, _propertyIdMeta),
      );
    }
    if (data.containsKey('property_code')) {
      context.handle(
        _propertyCodeMeta,
        propertyCode.isAcceptableOrUnknown(
          data['property_code']!,
          _propertyCodeMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_propertyCodeMeta);
    }
    if (data.containsKey('payer')) {
      context.handle(
        _payerMeta,
        payer.isAcceptableOrUnknown(data['payer']!, _payerMeta),
      );
    }
    if (data.containsKey('sale_price_paise')) {
      context.handle(
        _salePricePaiseMeta,
        salePricePaise.isAcceptableOrUnknown(
          data['sale_price_paise']!,
          _salePricePaiseMeta,
        ),
      );
    }
    if (data.containsKey('commission_type')) {
      context.handle(
        _commissionTypeMeta,
        commissionType.isAcceptableOrUnknown(
          data['commission_type']!,
          _commissionTypeMeta,
        ),
      );
    }
    if (data.containsKey('percentage_rate')) {
      context.handle(
        _percentageRateMeta,
        percentageRate.isAcceptableOrUnknown(
          data['percentage_rate']!,
          _percentageRateMeta,
        ),
      );
    }
    if (data.containsKey('fixed_amount_paise')) {
      context.handle(
        _fixedAmountPaiseMeta,
        fixedAmountPaise.isAcceptableOrUnknown(
          data['fixed_amount_paise']!,
          _fixedAmountPaiseMeta,
        ),
      );
    }
    if (data.containsKey('initial_received_paise')) {
      context.handle(
        _initialReceivedPaiseMeta,
        initialReceivedPaise.isAcceptableOrUnknown(
          data['initial_received_paise']!,
          _initialReceivedPaiseMeta,
        ),
      );
    }
    if (data.containsKey('payment_status')) {
      context.handle(
        _paymentStatusMeta,
        paymentStatus.isAcceptableOrUnknown(
          data['payment_status']!,
          _paymentStatusMeta,
        ),
      );
    }
    if (data.containsKey('deal_date_utc')) {
      context.handle(
        _dealDateUtcMeta,
        dealDateUtc.isAcceptableOrUnknown(
          data['deal_date_utc']!,
          _dealDateUtcMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_dealDateUtcMeta);
    }
    if (data.containsKey('notes')) {
      context.handle(
        _notesMeta,
        notes.isAcceptableOrUnknown(data['notes']!, _notesMeta),
      );
    }
    if (data.containsKey('created_at_utc')) {
      context.handle(
        _createdAtUtcMeta,
        createdAtUtc.isAcceptableOrUnknown(
          data['created_at_utc']!,
          _createdAtUtcMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_createdAtUtcMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  BrokerageRecord map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return BrokerageRecord(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      propertyId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}property_id'],
      ),
      propertyCode: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}property_code'],
      )!,
      payer: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}payer'],
      )!,
      salePricePaise: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}sale_price_paise'],
      )!,
      commissionType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}commission_type'],
      )!,
      percentageRate: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}percentage_rate'],
      )!,
      fixedAmountPaise: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}fixed_amount_paise'],
      )!,
      initialReceivedPaise: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}initial_received_paise'],
      )!,
      paymentStatus: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}payment_status'],
      )!,
      dealDateUtc: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}deal_date_utc'],
      )!,
      notes: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}notes'],
      )!,
      createdAtUtc: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at_utc'],
      )!,
    );
  }

  @override
  $BrokerageRecordsTable createAlias(String alias) {
    return $BrokerageRecordsTable(attachedDatabase, alias);
  }
}

class BrokerageRecord extends DataClass implements Insertable<BrokerageRecord> {
  final String id;
  final String? propertyId;
  final String propertyCode;
  final String payer;
  final int salePricePaise;
  final String commissionType;
  final double percentageRate;
  final int fixedAmountPaise;
  final int initialReceivedPaise;
  final String paymentStatus;
  final DateTime dealDateUtc;
  final String notes;
  final DateTime createdAtUtc;
  const BrokerageRecord({
    required this.id,
    this.propertyId,
    required this.propertyCode,
    required this.payer,
    required this.salePricePaise,
    required this.commissionType,
    required this.percentageRate,
    required this.fixedAmountPaise,
    required this.initialReceivedPaise,
    required this.paymentStatus,
    required this.dealDateUtc,
    required this.notes,
    required this.createdAtUtc,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    if (!nullToAbsent || propertyId != null) {
      map['property_id'] = Variable<String>(propertyId);
    }
    map['property_code'] = Variable<String>(propertyCode);
    map['payer'] = Variable<String>(payer);
    map['sale_price_paise'] = Variable<int>(salePricePaise);
    map['commission_type'] = Variable<String>(commissionType);
    map['percentage_rate'] = Variable<double>(percentageRate);
    map['fixed_amount_paise'] = Variable<int>(fixedAmountPaise);
    map['initial_received_paise'] = Variable<int>(initialReceivedPaise);
    map['payment_status'] = Variable<String>(paymentStatus);
    map['deal_date_utc'] = Variable<DateTime>(dealDateUtc);
    map['notes'] = Variable<String>(notes);
    map['created_at_utc'] = Variable<DateTime>(createdAtUtc);
    return map;
  }

  BrokerageRecordsCompanion toCompanion(bool nullToAbsent) {
    return BrokerageRecordsCompanion(
      id: Value(id),
      propertyId: propertyId == null && nullToAbsent
          ? const Value.absent()
          : Value(propertyId),
      propertyCode: Value(propertyCode),
      payer: Value(payer),
      salePricePaise: Value(salePricePaise),
      commissionType: Value(commissionType),
      percentageRate: Value(percentageRate),
      fixedAmountPaise: Value(fixedAmountPaise),
      initialReceivedPaise: Value(initialReceivedPaise),
      paymentStatus: Value(paymentStatus),
      dealDateUtc: Value(dealDateUtc),
      notes: Value(notes),
      createdAtUtc: Value(createdAtUtc),
    );
  }

  factory BrokerageRecord.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return BrokerageRecord(
      id: serializer.fromJson<String>(json['id']),
      propertyId: serializer.fromJson<String?>(json['propertyId']),
      propertyCode: serializer.fromJson<String>(json['propertyCode']),
      payer: serializer.fromJson<String>(json['payer']),
      salePricePaise: serializer.fromJson<int>(json['salePricePaise']),
      commissionType: serializer.fromJson<String>(json['commissionType']),
      percentageRate: serializer.fromJson<double>(json['percentageRate']),
      fixedAmountPaise: serializer.fromJson<int>(json['fixedAmountPaise']),
      initialReceivedPaise: serializer.fromJson<int>(
        json['initialReceivedPaise'],
      ),
      paymentStatus: serializer.fromJson<String>(json['paymentStatus']),
      dealDateUtc: serializer.fromJson<DateTime>(json['dealDateUtc']),
      notes: serializer.fromJson<String>(json['notes']),
      createdAtUtc: serializer.fromJson<DateTime>(json['createdAtUtc']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'propertyId': serializer.toJson<String?>(propertyId),
      'propertyCode': serializer.toJson<String>(propertyCode),
      'payer': serializer.toJson<String>(payer),
      'salePricePaise': serializer.toJson<int>(salePricePaise),
      'commissionType': serializer.toJson<String>(commissionType),
      'percentageRate': serializer.toJson<double>(percentageRate),
      'fixedAmountPaise': serializer.toJson<int>(fixedAmountPaise),
      'initialReceivedPaise': serializer.toJson<int>(initialReceivedPaise),
      'paymentStatus': serializer.toJson<String>(paymentStatus),
      'dealDateUtc': serializer.toJson<DateTime>(dealDateUtc),
      'notes': serializer.toJson<String>(notes),
      'createdAtUtc': serializer.toJson<DateTime>(createdAtUtc),
    };
  }

  BrokerageRecord copyWith({
    String? id,
    Value<String?> propertyId = const Value.absent(),
    String? propertyCode,
    String? payer,
    int? salePricePaise,
    String? commissionType,
    double? percentageRate,
    int? fixedAmountPaise,
    int? initialReceivedPaise,
    String? paymentStatus,
    DateTime? dealDateUtc,
    String? notes,
    DateTime? createdAtUtc,
  }) => BrokerageRecord(
    id: id ?? this.id,
    propertyId: propertyId.present ? propertyId.value : this.propertyId,
    propertyCode: propertyCode ?? this.propertyCode,
    payer: payer ?? this.payer,
    salePricePaise: salePricePaise ?? this.salePricePaise,
    commissionType: commissionType ?? this.commissionType,
    percentageRate: percentageRate ?? this.percentageRate,
    fixedAmountPaise: fixedAmountPaise ?? this.fixedAmountPaise,
    initialReceivedPaise: initialReceivedPaise ?? this.initialReceivedPaise,
    paymentStatus: paymentStatus ?? this.paymentStatus,
    dealDateUtc: dealDateUtc ?? this.dealDateUtc,
    notes: notes ?? this.notes,
    createdAtUtc: createdAtUtc ?? this.createdAtUtc,
  );
  BrokerageRecord copyWithCompanion(BrokerageRecordsCompanion data) {
    return BrokerageRecord(
      id: data.id.present ? data.id.value : this.id,
      propertyId: data.propertyId.present
          ? data.propertyId.value
          : this.propertyId,
      propertyCode: data.propertyCode.present
          ? data.propertyCode.value
          : this.propertyCode,
      payer: data.payer.present ? data.payer.value : this.payer,
      salePricePaise: data.salePricePaise.present
          ? data.salePricePaise.value
          : this.salePricePaise,
      commissionType: data.commissionType.present
          ? data.commissionType.value
          : this.commissionType,
      percentageRate: data.percentageRate.present
          ? data.percentageRate.value
          : this.percentageRate,
      fixedAmountPaise: data.fixedAmountPaise.present
          ? data.fixedAmountPaise.value
          : this.fixedAmountPaise,
      initialReceivedPaise: data.initialReceivedPaise.present
          ? data.initialReceivedPaise.value
          : this.initialReceivedPaise,
      paymentStatus: data.paymentStatus.present
          ? data.paymentStatus.value
          : this.paymentStatus,
      dealDateUtc: data.dealDateUtc.present
          ? data.dealDateUtc.value
          : this.dealDateUtc,
      notes: data.notes.present ? data.notes.value : this.notes,
      createdAtUtc: data.createdAtUtc.present
          ? data.createdAtUtc.value
          : this.createdAtUtc,
    );
  }

  @override
  String toString() {
    return (StringBuffer('BrokerageRecord(')
          ..write('id: $id, ')
          ..write('propertyId: $propertyId, ')
          ..write('propertyCode: $propertyCode, ')
          ..write('payer: $payer, ')
          ..write('salePricePaise: $salePricePaise, ')
          ..write('commissionType: $commissionType, ')
          ..write('percentageRate: $percentageRate, ')
          ..write('fixedAmountPaise: $fixedAmountPaise, ')
          ..write('initialReceivedPaise: $initialReceivedPaise, ')
          ..write('paymentStatus: $paymentStatus, ')
          ..write('dealDateUtc: $dealDateUtc, ')
          ..write('notes: $notes, ')
          ..write('createdAtUtc: $createdAtUtc')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    propertyId,
    propertyCode,
    payer,
    salePricePaise,
    commissionType,
    percentageRate,
    fixedAmountPaise,
    initialReceivedPaise,
    paymentStatus,
    dealDateUtc,
    notes,
    createdAtUtc,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is BrokerageRecord &&
          other.id == this.id &&
          other.propertyId == this.propertyId &&
          other.propertyCode == this.propertyCode &&
          other.payer == this.payer &&
          other.salePricePaise == this.salePricePaise &&
          other.commissionType == this.commissionType &&
          other.percentageRate == this.percentageRate &&
          other.fixedAmountPaise == this.fixedAmountPaise &&
          other.initialReceivedPaise == this.initialReceivedPaise &&
          other.paymentStatus == this.paymentStatus &&
          other.dealDateUtc == this.dealDateUtc &&
          other.notes == this.notes &&
          other.createdAtUtc == this.createdAtUtc);
}

class BrokerageRecordsCompanion extends UpdateCompanion<BrokerageRecord> {
  final Value<String> id;
  final Value<String?> propertyId;
  final Value<String> propertyCode;
  final Value<String> payer;
  final Value<int> salePricePaise;
  final Value<String> commissionType;
  final Value<double> percentageRate;
  final Value<int> fixedAmountPaise;
  final Value<int> initialReceivedPaise;
  final Value<String> paymentStatus;
  final Value<DateTime> dealDateUtc;
  final Value<String> notes;
  final Value<DateTime> createdAtUtc;
  final Value<int> rowid;
  const BrokerageRecordsCompanion({
    this.id = const Value.absent(),
    this.propertyId = const Value.absent(),
    this.propertyCode = const Value.absent(),
    this.payer = const Value.absent(),
    this.salePricePaise = const Value.absent(),
    this.commissionType = const Value.absent(),
    this.percentageRate = const Value.absent(),
    this.fixedAmountPaise = const Value.absent(),
    this.initialReceivedPaise = const Value.absent(),
    this.paymentStatus = const Value.absent(),
    this.dealDateUtc = const Value.absent(),
    this.notes = const Value.absent(),
    this.createdAtUtc = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  BrokerageRecordsCompanion.insert({
    required String id,
    this.propertyId = const Value.absent(),
    required String propertyCode,
    this.payer = const Value.absent(),
    this.salePricePaise = const Value.absent(),
    this.commissionType = const Value.absent(),
    this.percentageRate = const Value.absent(),
    this.fixedAmountPaise = const Value.absent(),
    this.initialReceivedPaise = const Value.absent(),
    this.paymentStatus = const Value.absent(),
    required DateTime dealDateUtc,
    this.notes = const Value.absent(),
    required DateTime createdAtUtc,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       propertyCode = Value(propertyCode),
       dealDateUtc = Value(dealDateUtc),
       createdAtUtc = Value(createdAtUtc);
  static Insertable<BrokerageRecord> custom({
    Expression<String>? id,
    Expression<String>? propertyId,
    Expression<String>? propertyCode,
    Expression<String>? payer,
    Expression<int>? salePricePaise,
    Expression<String>? commissionType,
    Expression<double>? percentageRate,
    Expression<int>? fixedAmountPaise,
    Expression<int>? initialReceivedPaise,
    Expression<String>? paymentStatus,
    Expression<DateTime>? dealDateUtc,
    Expression<String>? notes,
    Expression<DateTime>? createdAtUtc,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (propertyId != null) 'property_id': propertyId,
      if (propertyCode != null) 'property_code': propertyCode,
      if (payer != null) 'payer': payer,
      if (salePricePaise != null) 'sale_price_paise': salePricePaise,
      if (commissionType != null) 'commission_type': commissionType,
      if (percentageRate != null) 'percentage_rate': percentageRate,
      if (fixedAmountPaise != null) 'fixed_amount_paise': fixedAmountPaise,
      if (initialReceivedPaise != null)
        'initial_received_paise': initialReceivedPaise,
      if (paymentStatus != null) 'payment_status': paymentStatus,
      if (dealDateUtc != null) 'deal_date_utc': dealDateUtc,
      if (notes != null) 'notes': notes,
      if (createdAtUtc != null) 'created_at_utc': createdAtUtc,
      if (rowid != null) 'rowid': rowid,
    });
  }

  BrokerageRecordsCompanion copyWith({
    Value<String>? id,
    Value<String?>? propertyId,
    Value<String>? propertyCode,
    Value<String>? payer,
    Value<int>? salePricePaise,
    Value<String>? commissionType,
    Value<double>? percentageRate,
    Value<int>? fixedAmountPaise,
    Value<int>? initialReceivedPaise,
    Value<String>? paymentStatus,
    Value<DateTime>? dealDateUtc,
    Value<String>? notes,
    Value<DateTime>? createdAtUtc,
    Value<int>? rowid,
  }) {
    return BrokerageRecordsCompanion(
      id: id ?? this.id,
      propertyId: propertyId ?? this.propertyId,
      propertyCode: propertyCode ?? this.propertyCode,
      payer: payer ?? this.payer,
      salePricePaise: salePricePaise ?? this.salePricePaise,
      commissionType: commissionType ?? this.commissionType,
      percentageRate: percentageRate ?? this.percentageRate,
      fixedAmountPaise: fixedAmountPaise ?? this.fixedAmountPaise,
      initialReceivedPaise: initialReceivedPaise ?? this.initialReceivedPaise,
      paymentStatus: paymentStatus ?? this.paymentStatus,
      dealDateUtc: dealDateUtc ?? this.dealDateUtc,
      notes: notes ?? this.notes,
      createdAtUtc: createdAtUtc ?? this.createdAtUtc,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (propertyId.present) {
      map['property_id'] = Variable<String>(propertyId.value);
    }
    if (propertyCode.present) {
      map['property_code'] = Variable<String>(propertyCode.value);
    }
    if (payer.present) {
      map['payer'] = Variable<String>(payer.value);
    }
    if (salePricePaise.present) {
      map['sale_price_paise'] = Variable<int>(salePricePaise.value);
    }
    if (commissionType.present) {
      map['commission_type'] = Variable<String>(commissionType.value);
    }
    if (percentageRate.present) {
      map['percentage_rate'] = Variable<double>(percentageRate.value);
    }
    if (fixedAmountPaise.present) {
      map['fixed_amount_paise'] = Variable<int>(fixedAmountPaise.value);
    }
    if (initialReceivedPaise.present) {
      map['initial_received_paise'] = Variable<int>(initialReceivedPaise.value);
    }
    if (paymentStatus.present) {
      map['payment_status'] = Variable<String>(paymentStatus.value);
    }
    if (dealDateUtc.present) {
      map['deal_date_utc'] = Variable<DateTime>(dealDateUtc.value);
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    if (createdAtUtc.present) {
      map['created_at_utc'] = Variable<DateTime>(createdAtUtc.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('BrokerageRecordsCompanion(')
          ..write('id: $id, ')
          ..write('propertyId: $propertyId, ')
          ..write('propertyCode: $propertyCode, ')
          ..write('payer: $payer, ')
          ..write('salePricePaise: $salePricePaise, ')
          ..write('commissionType: $commissionType, ')
          ..write('percentageRate: $percentageRate, ')
          ..write('fixedAmountPaise: $fixedAmountPaise, ')
          ..write('initialReceivedPaise: $initialReceivedPaise, ')
          ..write('paymentStatus: $paymentStatus, ')
          ..write('dealDateUtc: $dealDateUtc, ')
          ..write('notes: $notes, ')
          ..write('createdAtUtc: $createdAtUtc, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $BrokeragePaymentsTable extends BrokeragePayments
    with TableInfo<$BrokeragePaymentsTable, BrokeragePayment> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $BrokeragePaymentsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _brokerageIdMeta = const VerificationMeta(
    'brokerageId',
  );
  @override
  late final GeneratedColumn<String> brokerageId = GeneratedColumn<String>(
    'brokerage_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES brokerage_records (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _amountPaiseMeta = const VerificationMeta(
    'amountPaise',
  );
  @override
  late final GeneratedColumn<int> amountPaise = GeneratedColumn<int>(
    'amount_paise',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _paidDateUtcMeta = const VerificationMeta(
    'paidDateUtc',
  );
  @override
  late final GeneratedColumn<DateTime> paidDateUtc = GeneratedColumn<DateTime>(
    'paid_date_utc',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _noteMeta = const VerificationMeta('note');
  @override
  late final GeneratedColumn<String> note = GeneratedColumn<String>(
    'note',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _createdAtUtcMeta = const VerificationMeta(
    'createdAtUtc',
  );
  @override
  late final GeneratedColumn<DateTime> createdAtUtc = GeneratedColumn<DateTime>(
    'created_at_utc',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    brokerageId,
    amountPaise,
    paidDateUtc,
    note,
    createdAtUtc,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'brokerage_payments';
  @override
  VerificationContext validateIntegrity(
    Insertable<BrokeragePayment> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('brokerage_id')) {
      context.handle(
        _brokerageIdMeta,
        brokerageId.isAcceptableOrUnknown(
          data['brokerage_id']!,
          _brokerageIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_brokerageIdMeta);
    }
    if (data.containsKey('amount_paise')) {
      context.handle(
        _amountPaiseMeta,
        amountPaise.isAcceptableOrUnknown(
          data['amount_paise']!,
          _amountPaiseMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_amountPaiseMeta);
    }
    if (data.containsKey('paid_date_utc')) {
      context.handle(
        _paidDateUtcMeta,
        paidDateUtc.isAcceptableOrUnknown(
          data['paid_date_utc']!,
          _paidDateUtcMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_paidDateUtcMeta);
    }
    if (data.containsKey('note')) {
      context.handle(
        _noteMeta,
        note.isAcceptableOrUnknown(data['note']!, _noteMeta),
      );
    }
    if (data.containsKey('created_at_utc')) {
      context.handle(
        _createdAtUtcMeta,
        createdAtUtc.isAcceptableOrUnknown(
          data['created_at_utc']!,
          _createdAtUtcMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_createdAtUtcMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  BrokeragePayment map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return BrokeragePayment(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      brokerageId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}brokerage_id'],
      )!,
      amountPaise: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}amount_paise'],
      )!,
      paidDateUtc: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}paid_date_utc'],
      )!,
      note: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}note'],
      )!,
      createdAtUtc: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at_utc'],
      )!,
    );
  }

  @override
  $BrokeragePaymentsTable createAlias(String alias) {
    return $BrokeragePaymentsTable(attachedDatabase, alias);
  }
}

class BrokeragePayment extends DataClass
    implements Insertable<BrokeragePayment> {
  final String id;
  final String brokerageId;
  final int amountPaise;
  final DateTime paidDateUtc;
  final String note;
  final DateTime createdAtUtc;
  const BrokeragePayment({
    required this.id,
    required this.brokerageId,
    required this.amountPaise,
    required this.paidDateUtc,
    required this.note,
    required this.createdAtUtc,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['brokerage_id'] = Variable<String>(brokerageId);
    map['amount_paise'] = Variable<int>(amountPaise);
    map['paid_date_utc'] = Variable<DateTime>(paidDateUtc);
    map['note'] = Variable<String>(note);
    map['created_at_utc'] = Variable<DateTime>(createdAtUtc);
    return map;
  }

  BrokeragePaymentsCompanion toCompanion(bool nullToAbsent) {
    return BrokeragePaymentsCompanion(
      id: Value(id),
      brokerageId: Value(brokerageId),
      amountPaise: Value(amountPaise),
      paidDateUtc: Value(paidDateUtc),
      note: Value(note),
      createdAtUtc: Value(createdAtUtc),
    );
  }

  factory BrokeragePayment.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return BrokeragePayment(
      id: serializer.fromJson<String>(json['id']),
      brokerageId: serializer.fromJson<String>(json['brokerageId']),
      amountPaise: serializer.fromJson<int>(json['amountPaise']),
      paidDateUtc: serializer.fromJson<DateTime>(json['paidDateUtc']),
      note: serializer.fromJson<String>(json['note']),
      createdAtUtc: serializer.fromJson<DateTime>(json['createdAtUtc']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'brokerageId': serializer.toJson<String>(brokerageId),
      'amountPaise': serializer.toJson<int>(amountPaise),
      'paidDateUtc': serializer.toJson<DateTime>(paidDateUtc),
      'note': serializer.toJson<String>(note),
      'createdAtUtc': serializer.toJson<DateTime>(createdAtUtc),
    };
  }

  BrokeragePayment copyWith({
    String? id,
    String? brokerageId,
    int? amountPaise,
    DateTime? paidDateUtc,
    String? note,
    DateTime? createdAtUtc,
  }) => BrokeragePayment(
    id: id ?? this.id,
    brokerageId: brokerageId ?? this.brokerageId,
    amountPaise: amountPaise ?? this.amountPaise,
    paidDateUtc: paidDateUtc ?? this.paidDateUtc,
    note: note ?? this.note,
    createdAtUtc: createdAtUtc ?? this.createdAtUtc,
  );
  BrokeragePayment copyWithCompanion(BrokeragePaymentsCompanion data) {
    return BrokeragePayment(
      id: data.id.present ? data.id.value : this.id,
      brokerageId: data.brokerageId.present
          ? data.brokerageId.value
          : this.brokerageId,
      amountPaise: data.amountPaise.present
          ? data.amountPaise.value
          : this.amountPaise,
      paidDateUtc: data.paidDateUtc.present
          ? data.paidDateUtc.value
          : this.paidDateUtc,
      note: data.note.present ? data.note.value : this.note,
      createdAtUtc: data.createdAtUtc.present
          ? data.createdAtUtc.value
          : this.createdAtUtc,
    );
  }

  @override
  String toString() {
    return (StringBuffer('BrokeragePayment(')
          ..write('id: $id, ')
          ..write('brokerageId: $brokerageId, ')
          ..write('amountPaise: $amountPaise, ')
          ..write('paidDateUtc: $paidDateUtc, ')
          ..write('note: $note, ')
          ..write('createdAtUtc: $createdAtUtc')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    brokerageId,
    amountPaise,
    paidDateUtc,
    note,
    createdAtUtc,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is BrokeragePayment &&
          other.id == this.id &&
          other.brokerageId == this.brokerageId &&
          other.amountPaise == this.amountPaise &&
          other.paidDateUtc == this.paidDateUtc &&
          other.note == this.note &&
          other.createdAtUtc == this.createdAtUtc);
}

class BrokeragePaymentsCompanion extends UpdateCompanion<BrokeragePayment> {
  final Value<String> id;
  final Value<String> brokerageId;
  final Value<int> amountPaise;
  final Value<DateTime> paidDateUtc;
  final Value<String> note;
  final Value<DateTime> createdAtUtc;
  final Value<int> rowid;
  const BrokeragePaymentsCompanion({
    this.id = const Value.absent(),
    this.brokerageId = const Value.absent(),
    this.amountPaise = const Value.absent(),
    this.paidDateUtc = const Value.absent(),
    this.note = const Value.absent(),
    this.createdAtUtc = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  BrokeragePaymentsCompanion.insert({
    required String id,
    required String brokerageId,
    required int amountPaise,
    required DateTime paidDateUtc,
    this.note = const Value.absent(),
    required DateTime createdAtUtc,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       brokerageId = Value(brokerageId),
       amountPaise = Value(amountPaise),
       paidDateUtc = Value(paidDateUtc),
       createdAtUtc = Value(createdAtUtc);
  static Insertable<BrokeragePayment> custom({
    Expression<String>? id,
    Expression<String>? brokerageId,
    Expression<int>? amountPaise,
    Expression<DateTime>? paidDateUtc,
    Expression<String>? note,
    Expression<DateTime>? createdAtUtc,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (brokerageId != null) 'brokerage_id': brokerageId,
      if (amountPaise != null) 'amount_paise': amountPaise,
      if (paidDateUtc != null) 'paid_date_utc': paidDateUtc,
      if (note != null) 'note': note,
      if (createdAtUtc != null) 'created_at_utc': createdAtUtc,
      if (rowid != null) 'rowid': rowid,
    });
  }

  BrokeragePaymentsCompanion copyWith({
    Value<String>? id,
    Value<String>? brokerageId,
    Value<int>? amountPaise,
    Value<DateTime>? paidDateUtc,
    Value<String>? note,
    Value<DateTime>? createdAtUtc,
    Value<int>? rowid,
  }) {
    return BrokeragePaymentsCompanion(
      id: id ?? this.id,
      brokerageId: brokerageId ?? this.brokerageId,
      amountPaise: amountPaise ?? this.amountPaise,
      paidDateUtc: paidDateUtc ?? this.paidDateUtc,
      note: note ?? this.note,
      createdAtUtc: createdAtUtc ?? this.createdAtUtc,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (brokerageId.present) {
      map['brokerage_id'] = Variable<String>(brokerageId.value);
    }
    if (amountPaise.present) {
      map['amount_paise'] = Variable<int>(amountPaise.value);
    }
    if (paidDateUtc.present) {
      map['paid_date_utc'] = Variable<DateTime>(paidDateUtc.value);
    }
    if (note.present) {
      map['note'] = Variable<String>(note.value);
    }
    if (createdAtUtc.present) {
      map['created_at_utc'] = Variable<DateTime>(createdAtUtc.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('BrokeragePaymentsCompanion(')
          ..write('id: $id, ')
          ..write('brokerageId: $brokerageId, ')
          ..write('amountPaise: $amountPaise, ')
          ..write('paidDateUtc: $paidDateUtc, ')
          ..write('note: $note, ')
          ..write('createdAtUtc: $createdAtUtc, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $AppSettingsTable extends AppSettings
    with TableInfo<$AppSettingsTable, AppSetting> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $AppSettingsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _settingKeyMeta = const VerificationMeta(
    'settingKey',
  );
  @override
  late final GeneratedColumn<String> settingKey = GeneratedColumn<String>(
    'setting_key',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _settingValueMeta = const VerificationMeta(
    'settingValue',
  );
  @override
  late final GeneratedColumn<String> settingValue = GeneratedColumn<String>(
    'setting_value',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtUtcMeta = const VerificationMeta(
    'updatedAtUtc',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAtUtc = GeneratedColumn<DateTime>(
    'updated_at_utc',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    settingKey,
    settingValue,
    updatedAtUtc,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'app_settings';
  @override
  VerificationContext validateIntegrity(
    Insertable<AppSetting> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('setting_key')) {
      context.handle(
        _settingKeyMeta,
        settingKey.isAcceptableOrUnknown(data['setting_key']!, _settingKeyMeta),
      );
    } else if (isInserting) {
      context.missing(_settingKeyMeta);
    }
    if (data.containsKey('setting_value')) {
      context.handle(
        _settingValueMeta,
        settingValue.isAcceptableOrUnknown(
          data['setting_value']!,
          _settingValueMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_settingValueMeta);
    }
    if (data.containsKey('updated_at_utc')) {
      context.handle(
        _updatedAtUtcMeta,
        updatedAtUtc.isAcceptableOrUnknown(
          data['updated_at_utc']!,
          _updatedAtUtcMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_updatedAtUtcMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {settingKey};
  @override
  AppSetting map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return AppSetting(
      settingKey: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}setting_key'],
      )!,
      settingValue: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}setting_value'],
      )!,
      updatedAtUtc: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at_utc'],
      )!,
    );
  }

  @override
  $AppSettingsTable createAlias(String alias) {
    return $AppSettingsTable(attachedDatabase, alias);
  }
}

class AppSetting extends DataClass implements Insertable<AppSetting> {
  final String settingKey;
  final String settingValue;
  final DateTime updatedAtUtc;
  const AppSetting({
    required this.settingKey,
    required this.settingValue,
    required this.updatedAtUtc,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['setting_key'] = Variable<String>(settingKey);
    map['setting_value'] = Variable<String>(settingValue);
    map['updated_at_utc'] = Variable<DateTime>(updatedAtUtc);
    return map;
  }

  AppSettingsCompanion toCompanion(bool nullToAbsent) {
    return AppSettingsCompanion(
      settingKey: Value(settingKey),
      settingValue: Value(settingValue),
      updatedAtUtc: Value(updatedAtUtc),
    );
  }

  factory AppSetting.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return AppSetting(
      settingKey: serializer.fromJson<String>(json['settingKey']),
      settingValue: serializer.fromJson<String>(json['settingValue']),
      updatedAtUtc: serializer.fromJson<DateTime>(json['updatedAtUtc']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'settingKey': serializer.toJson<String>(settingKey),
      'settingValue': serializer.toJson<String>(settingValue),
      'updatedAtUtc': serializer.toJson<DateTime>(updatedAtUtc),
    };
  }

  AppSetting copyWith({
    String? settingKey,
    String? settingValue,
    DateTime? updatedAtUtc,
  }) => AppSetting(
    settingKey: settingKey ?? this.settingKey,
    settingValue: settingValue ?? this.settingValue,
    updatedAtUtc: updatedAtUtc ?? this.updatedAtUtc,
  );
  AppSetting copyWithCompanion(AppSettingsCompanion data) {
    return AppSetting(
      settingKey: data.settingKey.present
          ? data.settingKey.value
          : this.settingKey,
      settingValue: data.settingValue.present
          ? data.settingValue.value
          : this.settingValue,
      updatedAtUtc: data.updatedAtUtc.present
          ? data.updatedAtUtc.value
          : this.updatedAtUtc,
    );
  }

  @override
  String toString() {
    return (StringBuffer('AppSetting(')
          ..write('settingKey: $settingKey, ')
          ..write('settingValue: $settingValue, ')
          ..write('updatedAtUtc: $updatedAtUtc')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(settingKey, settingValue, updatedAtUtc);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is AppSetting &&
          other.settingKey == this.settingKey &&
          other.settingValue == this.settingValue &&
          other.updatedAtUtc == this.updatedAtUtc);
}

class AppSettingsCompanion extends UpdateCompanion<AppSetting> {
  final Value<String> settingKey;
  final Value<String> settingValue;
  final Value<DateTime> updatedAtUtc;
  final Value<int> rowid;
  const AppSettingsCompanion({
    this.settingKey = const Value.absent(),
    this.settingValue = const Value.absent(),
    this.updatedAtUtc = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  AppSettingsCompanion.insert({
    required String settingKey,
    required String settingValue,
    required DateTime updatedAtUtc,
    this.rowid = const Value.absent(),
  }) : settingKey = Value(settingKey),
       settingValue = Value(settingValue),
       updatedAtUtc = Value(updatedAtUtc);
  static Insertable<AppSetting> custom({
    Expression<String>? settingKey,
    Expression<String>? settingValue,
    Expression<DateTime>? updatedAtUtc,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (settingKey != null) 'setting_key': settingKey,
      if (settingValue != null) 'setting_value': settingValue,
      if (updatedAtUtc != null) 'updated_at_utc': updatedAtUtc,
      if (rowid != null) 'rowid': rowid,
    });
  }

  AppSettingsCompanion copyWith({
    Value<String>? settingKey,
    Value<String>? settingValue,
    Value<DateTime>? updatedAtUtc,
    Value<int>? rowid,
  }) {
    return AppSettingsCompanion(
      settingKey: settingKey ?? this.settingKey,
      settingValue: settingValue ?? this.settingValue,
      updatedAtUtc: updatedAtUtc ?? this.updatedAtUtc,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (settingKey.present) {
      map['setting_key'] = Variable<String>(settingKey.value);
    }
    if (settingValue.present) {
      map['setting_value'] = Variable<String>(settingValue.value);
    }
    if (updatedAtUtc.present) {
      map['updated_at_utc'] = Variable<DateTime>(updatedAtUtc.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('AppSettingsCompanion(')
          ..write('settingKey: $settingKey, ')
          ..write('settingValue: $settingValue, ')
          ..write('updatedAtUtc: $updatedAtUtc, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $RecentSearchesTable extends RecentSearches
    with TableInfo<$RecentSearchesTable, RecentSearche> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $RecentSearchesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _queryTextMeta = const VerificationMeta(
    'queryText',
  );
  @override
  late final GeneratedColumn<String> queryText = GeneratedColumn<String>(
    'query_text',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways('UNIQUE'),
  );
  static const VerificationMeta _searchedAtUtcMeta = const VerificationMeta(
    'searchedAtUtc',
  );
  @override
  late final GeneratedColumn<DateTime> searchedAtUtc =
      GeneratedColumn<DateTime>(
        'searched_at_utc',
        aliasedName,
        false,
        type: DriftSqlType.dateTime,
        requiredDuringInsert: true,
      );
  @override
  List<GeneratedColumn> get $columns => [id, queryText, searchedAtUtc];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'recent_searches';
  @override
  VerificationContext validateIntegrity(
    Insertable<RecentSearche> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('query_text')) {
      context.handle(
        _queryTextMeta,
        queryText.isAcceptableOrUnknown(data['query_text']!, _queryTextMeta),
      );
    } else if (isInserting) {
      context.missing(_queryTextMeta);
    }
    if (data.containsKey('searched_at_utc')) {
      context.handle(
        _searchedAtUtcMeta,
        searchedAtUtc.isAcceptableOrUnknown(
          data['searched_at_utc']!,
          _searchedAtUtcMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_searchedAtUtcMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  RecentSearche map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return RecentSearche(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      queryText: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}query_text'],
      )!,
      searchedAtUtc: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}searched_at_utc'],
      )!,
    );
  }

  @override
  $RecentSearchesTable createAlias(String alias) {
    return $RecentSearchesTable(attachedDatabase, alias);
  }
}

class RecentSearche extends DataClass implements Insertable<RecentSearche> {
  final String id;
  final String queryText;
  final DateTime searchedAtUtc;
  const RecentSearche({
    required this.id,
    required this.queryText,
    required this.searchedAtUtc,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['query_text'] = Variable<String>(queryText);
    map['searched_at_utc'] = Variable<DateTime>(searchedAtUtc);
    return map;
  }

  RecentSearchesCompanion toCompanion(bool nullToAbsent) {
    return RecentSearchesCompanion(
      id: Value(id),
      queryText: Value(queryText),
      searchedAtUtc: Value(searchedAtUtc),
    );
  }

  factory RecentSearche.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return RecentSearche(
      id: serializer.fromJson<String>(json['id']),
      queryText: serializer.fromJson<String>(json['queryText']),
      searchedAtUtc: serializer.fromJson<DateTime>(json['searchedAtUtc']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'queryText': serializer.toJson<String>(queryText),
      'searchedAtUtc': serializer.toJson<DateTime>(searchedAtUtc),
    };
  }

  RecentSearche copyWith({
    String? id,
    String? queryText,
    DateTime? searchedAtUtc,
  }) => RecentSearche(
    id: id ?? this.id,
    queryText: queryText ?? this.queryText,
    searchedAtUtc: searchedAtUtc ?? this.searchedAtUtc,
  );
  RecentSearche copyWithCompanion(RecentSearchesCompanion data) {
    return RecentSearche(
      id: data.id.present ? data.id.value : this.id,
      queryText: data.queryText.present ? data.queryText.value : this.queryText,
      searchedAtUtc: data.searchedAtUtc.present
          ? data.searchedAtUtc.value
          : this.searchedAtUtc,
    );
  }

  @override
  String toString() {
    return (StringBuffer('RecentSearche(')
          ..write('id: $id, ')
          ..write('queryText: $queryText, ')
          ..write('searchedAtUtc: $searchedAtUtc')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, queryText, searchedAtUtc);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is RecentSearche &&
          other.id == this.id &&
          other.queryText == this.queryText &&
          other.searchedAtUtc == this.searchedAtUtc);
}

class RecentSearchesCompanion extends UpdateCompanion<RecentSearche> {
  final Value<String> id;
  final Value<String> queryText;
  final Value<DateTime> searchedAtUtc;
  final Value<int> rowid;
  const RecentSearchesCompanion({
    this.id = const Value.absent(),
    this.queryText = const Value.absent(),
    this.searchedAtUtc = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  RecentSearchesCompanion.insert({
    required String id,
    required String queryText,
    required DateTime searchedAtUtc,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       queryText = Value(queryText),
       searchedAtUtc = Value(searchedAtUtc);
  static Insertable<RecentSearche> custom({
    Expression<String>? id,
    Expression<String>? queryText,
    Expression<DateTime>? searchedAtUtc,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (queryText != null) 'query_text': queryText,
      if (searchedAtUtc != null) 'searched_at_utc': searchedAtUtc,
      if (rowid != null) 'rowid': rowid,
    });
  }

  RecentSearchesCompanion copyWith({
    Value<String>? id,
    Value<String>? queryText,
    Value<DateTime>? searchedAtUtc,
    Value<int>? rowid,
  }) {
    return RecentSearchesCompanion(
      id: id ?? this.id,
      queryText: queryText ?? this.queryText,
      searchedAtUtc: searchedAtUtc ?? this.searchedAtUtc,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (queryText.present) {
      map['query_text'] = Variable<String>(queryText.value);
    }
    if (searchedAtUtc.present) {
      map['searched_at_utc'] = Variable<DateTime>(searchedAtUtc.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('RecentSearchesCompanion(')
          ..write('id: $id, ')
          ..write('queryText: $queryText, ')
          ..write('searchedAtUtc: $searchedAtUtc, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $PropertyCategoriesTable propertyCategories =
      $PropertyCategoriesTable(this);
  late final $PropertiesTable properties = $PropertiesTable(this);
  late final $PropertyLocationsTable propertyLocations =
      $PropertyLocationsTable(this);
  late final $PropertyMeasurementsTable propertyMeasurements =
      $PropertyMeasurementsTable(this);
  late final $PropertyPricesTable propertyPrices = $PropertyPricesTable(this);
  late final $PropertyOwnersTable propertyOwners = $PropertyOwnersTable(this);
  late final $PropertyOwnerLinksTable propertyOwnerLinks =
      $PropertyOwnerLinksTable(this);
  late final $PropertyMediaTable propertyMedia = $PropertyMediaTable(this);
  late final $PropertyDocumentsTable propertyDocuments =
      $PropertyDocumentsTable(this);
  late final $PropertyFeaturesTable propertyFeatures = $PropertyFeaturesTable(
    this,
  );
  late final $CustomFieldsTable customFields = $CustomFieldsTable(this);
  late final $CustomFieldValuesTable customFieldValues =
      $CustomFieldValuesTable(this);
  late final $PriceHistoryTable priceHistory = $PriceHistoryTable(this);
  late final $PropertyNotesTable propertyNotes = $PropertyNotesTable(this);
  late final $CustomersTable customers = $CustomersTable(this);
  late final $CustomerRequirementsTable customerRequirements =
      $CustomerRequirementsTable(this);
  late final $CustomerPropertyLinksTable customerPropertyLinks =
      $CustomerPropertyLinksTable(this);
  late final $PropertyVisitsTable propertyVisits = $PropertyVisitsTable(this);
  late final $RemindersTable reminders = $RemindersTable(this);
  late final $BrokerageRecordsTable brokerageRecords = $BrokerageRecordsTable(
    this,
  );
  late final $BrokeragePaymentsTable brokeragePayments =
      $BrokeragePaymentsTable(this);
  late final $AppSettingsTable appSettings = $AppSettingsTable(this);
  late final $RecentSearchesTable recentSearches = $RecentSearchesTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    propertyCategories,
    properties,
    propertyLocations,
    propertyMeasurements,
    propertyPrices,
    propertyOwners,
    propertyOwnerLinks,
    propertyMedia,
    propertyDocuments,
    propertyFeatures,
    customFields,
    customFieldValues,
    priceHistory,
    propertyNotes,
    customers,
    customerRequirements,
    customerPropertyLinks,
    propertyVisits,
    reminders,
    brokerageRecords,
    brokeragePayments,
    appSettings,
    recentSearches,
  ];
  @override
  StreamQueryUpdateRules get streamUpdateRules => const StreamQueryUpdateRules([
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'property_categories',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('properties', kind: UpdateKind.update)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'properties',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('property_locations', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'properties',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('property_measurements', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'properties',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('property_prices', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'properties',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('property_owner_links', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'property_owners',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('property_owner_links', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'properties',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('property_media', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'properties',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('property_documents', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'properties',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('property_features', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'property_categories',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('custom_fields', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'properties',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('custom_field_values', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'custom_fields',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('custom_field_values', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'properties',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('price_history', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'properties',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('property_notes', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'customers',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('customer_requirements', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'customers',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('customer_property_links', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'properties',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('customer_property_links', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'properties',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('property_visits', kind: UpdateKind.update)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'customers',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('property_visits', kind: UpdateKind.update)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'properties',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('reminders', kind: UpdateKind.update)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'customers',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('reminders', kind: UpdateKind.update)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'properties',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('brokerage_records', kind: UpdateKind.update)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'brokerage_records',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('brokerage_payments', kind: UpdateKind.delete)],
    ),
  ]);
}

typedef $$PropertyCategoriesTableCreateCompanionBuilder =
    PropertyCategoriesCompanion Function({
      required String id,
      required String nameEn,
      Value<String> nameTa,
      required String slug,
      Value<bool> isSystem,
      Value<int> sortOrder,
      required DateTime createdAtUtc,
      Value<int> rowid,
    });
typedef $$PropertyCategoriesTableUpdateCompanionBuilder =
    PropertyCategoriesCompanion Function({
      Value<String> id,
      Value<String> nameEn,
      Value<String> nameTa,
      Value<String> slug,
      Value<bool> isSystem,
      Value<int> sortOrder,
      Value<DateTime> createdAtUtc,
      Value<int> rowid,
    });

final class $$PropertyCategoriesTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $PropertyCategoriesTable,
          PropertyCategory
        > {
  $$PropertyCategoriesTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static MultiTypedResultKey<$PropertiesTable, List<Property>>
  _propertiesRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.properties,
    aliasName: 'property_categories__id__properties__custom_category_id',
  );

  $$PropertiesTableProcessedTableManager get propertiesRefs {
    final manager = $$PropertiesTableTableManager($_db, $_db.properties).filter(
      (f) => f.customCategoryId.id.sqlEquals($_itemColumn<String>('id')!),
    );

    final cache = $_typedResult.readTableOrNull(_propertiesRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$CustomFieldsTable, List<CustomField>>
  _customFieldsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.customFields,
    aliasName: 'property_categories__id__custom_fields__category_id',
  );

  $$CustomFieldsTableProcessedTableManager get customFieldsRefs {
    final manager = $$CustomFieldsTableTableManager(
      $_db,
      $_db.customFields,
    ).filter((f) => f.categoryId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_customFieldsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$PropertyCategoriesTableFilterComposer
    extends Composer<_$AppDatabase, $PropertyCategoriesTable> {
  $$PropertyCategoriesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get nameEn => $composableBuilder(
    column: $table.nameEn,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get nameTa => $composableBuilder(
    column: $table.nameTa,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get slug => $composableBuilder(
    column: $table.slug,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isSystem => $composableBuilder(
    column: $table.isSystem,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get sortOrder => $composableBuilder(
    column: $table.sortOrder,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAtUtc => $composableBuilder(
    column: $table.createdAtUtc,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> propertiesRefs(
    Expression<bool> Function($$PropertiesTableFilterComposer f) f,
  ) {
    final $$PropertiesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.properties,
      getReferencedColumn: (t) => t.customCategoryId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PropertiesTableFilterComposer(
            $db: $db,
            $table: $db.properties,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> customFieldsRefs(
    Expression<bool> Function($$CustomFieldsTableFilterComposer f) f,
  ) {
    final $$CustomFieldsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.customFields,
      getReferencedColumn: (t) => t.categoryId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CustomFieldsTableFilterComposer(
            $db: $db,
            $table: $db.customFields,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$PropertyCategoriesTableOrderingComposer
    extends Composer<_$AppDatabase, $PropertyCategoriesTable> {
  $$PropertyCategoriesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get nameEn => $composableBuilder(
    column: $table.nameEn,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get nameTa => $composableBuilder(
    column: $table.nameTa,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get slug => $composableBuilder(
    column: $table.slug,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isSystem => $composableBuilder(
    column: $table.isSystem,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get sortOrder => $composableBuilder(
    column: $table.sortOrder,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAtUtc => $composableBuilder(
    column: $table.createdAtUtc,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$PropertyCategoriesTableAnnotationComposer
    extends Composer<_$AppDatabase, $PropertyCategoriesTable> {
  $$PropertyCategoriesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get nameEn =>
      $composableBuilder(column: $table.nameEn, builder: (column) => column);

  GeneratedColumn<String> get nameTa =>
      $composableBuilder(column: $table.nameTa, builder: (column) => column);

  GeneratedColumn<String> get slug =>
      $composableBuilder(column: $table.slug, builder: (column) => column);

  GeneratedColumn<bool> get isSystem =>
      $composableBuilder(column: $table.isSystem, builder: (column) => column);

  GeneratedColumn<int> get sortOrder =>
      $composableBuilder(column: $table.sortOrder, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAtUtc => $composableBuilder(
    column: $table.createdAtUtc,
    builder: (column) => column,
  );

  Expression<T> propertiesRefs<T extends Object>(
    Expression<T> Function($$PropertiesTableAnnotationComposer a) f,
  ) {
    final $$PropertiesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.properties,
      getReferencedColumn: (t) => t.customCategoryId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PropertiesTableAnnotationComposer(
            $db: $db,
            $table: $db.properties,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> customFieldsRefs<T extends Object>(
    Expression<T> Function($$CustomFieldsTableAnnotationComposer a) f,
  ) {
    final $$CustomFieldsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.customFields,
      getReferencedColumn: (t) => t.categoryId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CustomFieldsTableAnnotationComposer(
            $db: $db,
            $table: $db.customFields,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$PropertyCategoriesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $PropertyCategoriesTable,
          PropertyCategory,
          $$PropertyCategoriesTableFilterComposer,
          $$PropertyCategoriesTableOrderingComposer,
          $$PropertyCategoriesTableAnnotationComposer,
          $$PropertyCategoriesTableCreateCompanionBuilder,
          $$PropertyCategoriesTableUpdateCompanionBuilder,
          (PropertyCategory, $$PropertyCategoriesTableReferences),
          PropertyCategory,
          PrefetchHooks Function({bool propertiesRefs, bool customFieldsRefs})
        > {
  $$PropertyCategoriesTableTableManager(
    _$AppDatabase db,
    $PropertyCategoriesTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$PropertyCategoriesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$PropertyCategoriesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$PropertyCategoriesTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> nameEn = const Value.absent(),
                Value<String> nameTa = const Value.absent(),
                Value<String> slug = const Value.absent(),
                Value<bool> isSystem = const Value.absent(),
                Value<int> sortOrder = const Value.absent(),
                Value<DateTime> createdAtUtc = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => PropertyCategoriesCompanion(
                id: id,
                nameEn: nameEn,
                nameTa: nameTa,
                slug: slug,
                isSystem: isSystem,
                sortOrder: sortOrder,
                createdAtUtc: createdAtUtc,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String nameEn,
                Value<String> nameTa = const Value.absent(),
                required String slug,
                Value<bool> isSystem = const Value.absent(),
                Value<int> sortOrder = const Value.absent(),
                required DateTime createdAtUtc,
                Value<int> rowid = const Value.absent(),
              }) => PropertyCategoriesCompanion.insert(
                id: id,
                nameEn: nameEn,
                nameTa: nameTa,
                slug: slug,
                isSystem: isSystem,
                sortOrder: sortOrder,
                createdAtUtc: createdAtUtc,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$PropertyCategoriesTable, PropertyCategory>(
                    table,
                  ),
                  $$PropertyCategoriesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({propertiesRefs = false, customFieldsRefs = false}) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (propertiesRefs) db.properties,
                    if (customFieldsRefs) db.customFields,
                  ],
                  addJoins: null,
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (propertiesRefs)
                        await $_getPrefetchedDataByColumns<
                          PropertyCategory,
                          $PropertyCategoriesTable,
                          Property,
                          $PropertiesTable
                        >(
                          currentTable: table,
                          referencedTable: $$PropertyCategoriesTableReferences
                              ._propertiesRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$PropertyCategoriesTableReferences(
                                db,
                                table,
                                p0,
                              ).propertiesRefs,
                          currentColumn: 'id',
                          referencedColumn: 'custom_category_id',
                          typedResults: items,
                        ),
                      if (customFieldsRefs)
                        await $_getPrefetchedDataByColumns<
                          PropertyCategory,
                          $PropertyCategoriesTable,
                          CustomField,
                          $CustomFieldsTable
                        >(
                          currentTable: table,
                          referencedTable: $$PropertyCategoriesTableReferences
                              ._customFieldsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$PropertyCategoriesTableReferences(
                                db,
                                table,
                                p0,
                              ).customFieldsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'category_id',
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$PropertyCategoriesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $PropertyCategoriesTable,
      PropertyCategory,
      $$PropertyCategoriesTableFilterComposer,
      $$PropertyCategoriesTableOrderingComposer,
      $$PropertyCategoriesTableAnnotationComposer,
      $$PropertyCategoriesTableCreateCompanionBuilder,
      $$PropertyCategoriesTableUpdateCompanionBuilder,
      (PropertyCategory, $$PropertyCategoriesTableReferences),
      PropertyCategory,
      PrefetchHooks Function({bool propertiesRefs, bool customFieldsRefs})
    >;
typedef $$PropertiesTableCreateCompanionBuilder = PropertiesCompanion Function({
  required String id,
  required String code,
  required String name,
  required String category,
  Value<String?> customCategoryId,
  required String purpose,
  required String status,
  Value<String> description,
  Value<bool> isFavorite,
  Value<bool> isShortlisted,
  Value<int> photoCount,
  Value<DateTime?> archivedAt,
  required DateTime createdAtUtc,
  required DateTime updatedAtUtc,
  Value<int> rowid,
});
typedef $$PropertiesTableUpdateCompanionBuilder = PropertiesCompanion Function({
  Value<String> id,
  Value<String> code,
  Value<String> name,
  Value<String> category,
  Value<String?> customCategoryId,
  Value<String> purpose,
  Value<String> status,
  Value<String> description,
  Value<bool> isFavorite,
  Value<bool> isShortlisted,
  Value<int> photoCount,
  Value<DateTime?> archivedAt,
  Value<DateTime> createdAtUtc,
  Value<DateTime> updatedAtUtc,
  Value<int> rowid,
});

final class $$PropertiesTableReferences
    extends BaseReferences<_$AppDatabase, $PropertiesTable, Property> {
  $$PropertiesTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $PropertyCategoriesTable _customCategoryIdTable(_$AppDatabase db) => db
      .propertyCategories
      .createAlias('properties__custom_category_id__property_categories__id');

  $$PropertyCategoriesTableProcessedTableManager? get customCategoryId {
    final $_column = $_itemColumn<String>('custom_category_id');
    if ($_column == null) return null;
    final manager = $$PropertyCategoriesTableTableManager(
      $_db,
      $_db.propertyCategories,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_customCategoryIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static MultiTypedResultKey<$PropertyLocationsTable, List<PropertyLocation>>
  _propertyLocationsRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.propertyLocations,
        aliasName: 'properties__id__property_locations__property_id',
      );

  $$PropertyLocationsTableProcessedTableManager get propertyLocationsRefs {
    final manager = $$PropertyLocationsTableTableManager(
      $_db,
      $_db.propertyLocations,
    ).filter((f) => f.propertyId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _propertyLocationsRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<
    $PropertyMeasurementsTable,
    List<PropertyMeasurement>
  >
  _propertyMeasurementsRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.propertyMeasurements,
        aliasName: 'properties__id__property_measurements__property_id',
      );

  $$PropertyMeasurementsTableProcessedTableManager
  get propertyMeasurementsRefs {
    final manager = $$PropertyMeasurementsTableTableManager(
      $_db,
      $_db.propertyMeasurements,
    ).filter((f) => f.propertyId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _propertyMeasurementsRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$PropertyPricesTable, List<PropertyPrice>>
  _propertyPricesRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.propertyPrices,
    aliasName: 'properties__id__property_prices__property_id',
  );

  $$PropertyPricesTableProcessedTableManager get propertyPricesRefs {
    final manager = $$PropertyPricesTableTableManager(
      $_db,
      $_db.propertyPrices,
    ).filter((f) => f.propertyId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_propertyPricesRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$PropertyOwnerLinksTable, List<PropertyOwnerLink>>
  _propertyOwnerLinksRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.propertyOwnerLinks,
        aliasName: 'properties__id__property_owner_links__property_id',
      );

  $$PropertyOwnerLinksTableProcessedTableManager get propertyOwnerLinksRefs {
    final manager = $$PropertyOwnerLinksTableTableManager(
      $_db,
      $_db.propertyOwnerLinks,
    ).filter((f) => f.propertyId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _propertyOwnerLinksRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$PropertyMediaTable, List<PropertyMediaData>>
  _propertyMediaRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.propertyMedia,
    aliasName: 'properties__id__property_media__property_id',
  );

  $$PropertyMediaTableProcessedTableManager get propertyMediaRefs {
    final manager = $$PropertyMediaTableTableManager(
      $_db,
      $_db.propertyMedia,
    ).filter((f) => f.propertyId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_propertyMediaRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$PropertyDocumentsTable, List<PropertyDocument>>
  _propertyDocumentsRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.propertyDocuments,
        aliasName: 'properties__id__property_documents__property_id',
      );

  $$PropertyDocumentsTableProcessedTableManager get propertyDocumentsRefs {
    final manager = $$PropertyDocumentsTableTableManager(
      $_db,
      $_db.propertyDocuments,
    ).filter((f) => f.propertyId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _propertyDocumentsRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$PropertyFeaturesTable, List<PropertyFeature>>
  _propertyFeaturesRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.propertyFeatures,
    aliasName: 'properties__id__property_features__property_id',
  );

  $$PropertyFeaturesTableProcessedTableManager get propertyFeaturesRefs {
    final manager = $$PropertyFeaturesTableTableManager(
      $_db,
      $_db.propertyFeatures,
    ).filter((f) => f.propertyId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _propertyFeaturesRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$CustomFieldValuesTable, List<CustomFieldValue>>
  _customFieldValuesRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.customFieldValues,
        aliasName: 'properties__id__custom_field_values__property_id',
      );

  $$CustomFieldValuesTableProcessedTableManager get customFieldValuesRefs {
    final manager = $$CustomFieldValuesTableTableManager(
      $_db,
      $_db.customFieldValues,
    ).filter((f) => f.propertyId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _customFieldValuesRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$PriceHistoryTable, List<PriceHistoryData>>
  _priceHistoryRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.priceHistory,
    aliasName: 'properties__id__price_history__property_id',
  );

  $$PriceHistoryTableProcessedTableManager get priceHistoryRefs {
    final manager = $$PriceHistoryTableTableManager(
      $_db,
      $_db.priceHistory,
    ).filter((f) => f.propertyId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_priceHistoryRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$PropertyNotesTable, List<PropertyNote>>
  _propertyNotesRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.propertyNotes,
    aliasName: 'properties__id__property_notes__property_id',
  );

  $$PropertyNotesTableProcessedTableManager get propertyNotesRefs {
    final manager = $$PropertyNotesTableTableManager(
      $_db,
      $_db.propertyNotes,
    ).filter((f) => f.propertyId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_propertyNotesRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<
    $CustomerPropertyLinksTable,
    List<CustomerPropertyLink>
  >
  _customerPropertyLinksRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.customerPropertyLinks,
        aliasName: 'properties__id__customer_property_links__property_id',
      );

  $$CustomerPropertyLinksTableProcessedTableManager
  get customerPropertyLinksRefs {
    final manager = $$CustomerPropertyLinksTableTableManager(
      $_db,
      $_db.customerPropertyLinks,
    ).filter((f) => f.propertyId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _customerPropertyLinksRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$PropertyVisitsTable, List<PropertyVisit>>
  _propertyVisitsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.propertyVisits,
    aliasName: 'properties__id__property_visits__property_id',
  );

  $$PropertyVisitsTableProcessedTableManager get propertyVisitsRefs {
    final manager = $$PropertyVisitsTableTableManager(
      $_db,
      $_db.propertyVisits,
    ).filter((f) => f.propertyId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_propertyVisitsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$RemindersTable, List<Reminder>>
  _remindersRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.reminders,
    aliasName: 'properties__id__reminders__property_id',
  );

  $$RemindersTableProcessedTableManager get remindersRefs {
    final manager = $$RemindersTableTableManager(
      $_db,
      $_db.reminders,
    ).filter((f) => f.propertyId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_remindersRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$BrokerageRecordsTable, List<BrokerageRecord>>
  _brokerageRecordsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.brokerageRecords,
    aliasName: 'properties__id__brokerage_records__property_id',
  );

  $$BrokerageRecordsTableProcessedTableManager get brokerageRecordsRefs {
    final manager = $$BrokerageRecordsTableTableManager(
      $_db,
      $_db.brokerageRecords,
    ).filter((f) => f.propertyId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _brokerageRecordsRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$PropertiesTableFilterComposer
    extends Composer<_$AppDatabase, $PropertiesTable> {
  $$PropertiesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get code => $composableBuilder(
    column: $table.code,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get category => $composableBuilder(
    column: $table.category,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get purpose => $composableBuilder(
    column: $table.purpose,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isFavorite => $composableBuilder(
    column: $table.isFavorite,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isShortlisted => $composableBuilder(
    column: $table.isShortlisted,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get photoCount => $composableBuilder(
    column: $table.photoCount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get archivedAt => $composableBuilder(
    column: $table.archivedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAtUtc => $composableBuilder(
    column: $table.createdAtUtc,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAtUtc => $composableBuilder(
    column: $table.updatedAtUtc,
    builder: (column) => ColumnFilters(column),
  );

  $$PropertyCategoriesTableFilterComposer get customCategoryId {
    final $$PropertyCategoriesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.customCategoryId,
      referencedTable: $db.propertyCategories,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PropertyCategoriesTableFilterComposer(
            $db: $db,
            $table: $db.propertyCategories,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<bool> propertyLocationsRefs(
    Expression<bool> Function($$PropertyLocationsTableFilterComposer f) f,
  ) {
    final $$PropertyLocationsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.propertyLocations,
      getReferencedColumn: (t) => t.propertyId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PropertyLocationsTableFilterComposer(
            $db: $db,
            $table: $db.propertyLocations,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> propertyMeasurementsRefs(
    Expression<bool> Function($$PropertyMeasurementsTableFilterComposer f) f,
  ) {
    final $$PropertyMeasurementsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.propertyMeasurements,
      getReferencedColumn: (t) => t.propertyId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PropertyMeasurementsTableFilterComposer(
            $db: $db,
            $table: $db.propertyMeasurements,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> propertyPricesRefs(
    Expression<bool> Function($$PropertyPricesTableFilterComposer f) f,
  ) {
    final $$PropertyPricesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.propertyPrices,
      getReferencedColumn: (t) => t.propertyId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PropertyPricesTableFilterComposer(
            $db: $db,
            $table: $db.propertyPrices,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> propertyOwnerLinksRefs(
    Expression<bool> Function($$PropertyOwnerLinksTableFilterComposer f) f,
  ) {
    final $$PropertyOwnerLinksTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.propertyOwnerLinks,
      getReferencedColumn: (t) => t.propertyId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PropertyOwnerLinksTableFilterComposer(
            $db: $db,
            $table: $db.propertyOwnerLinks,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> propertyMediaRefs(
    Expression<bool> Function($$PropertyMediaTableFilterComposer f) f,
  ) {
    final $$PropertyMediaTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.propertyMedia,
      getReferencedColumn: (t) => t.propertyId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PropertyMediaTableFilterComposer(
            $db: $db,
            $table: $db.propertyMedia,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> propertyDocumentsRefs(
    Expression<bool> Function($$PropertyDocumentsTableFilterComposer f) f,
  ) {
    final $$PropertyDocumentsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.propertyDocuments,
      getReferencedColumn: (t) => t.propertyId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PropertyDocumentsTableFilterComposer(
            $db: $db,
            $table: $db.propertyDocuments,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> propertyFeaturesRefs(
    Expression<bool> Function($$PropertyFeaturesTableFilterComposer f) f,
  ) {
    final $$PropertyFeaturesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.propertyFeatures,
      getReferencedColumn: (t) => t.propertyId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PropertyFeaturesTableFilterComposer(
            $db: $db,
            $table: $db.propertyFeatures,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> customFieldValuesRefs(
    Expression<bool> Function($$CustomFieldValuesTableFilterComposer f) f,
  ) {
    final $$CustomFieldValuesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.customFieldValues,
      getReferencedColumn: (t) => t.propertyId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CustomFieldValuesTableFilterComposer(
            $db: $db,
            $table: $db.customFieldValues,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> priceHistoryRefs(
    Expression<bool> Function($$PriceHistoryTableFilterComposer f) f,
  ) {
    final $$PriceHistoryTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.priceHistory,
      getReferencedColumn: (t) => t.propertyId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PriceHistoryTableFilterComposer(
            $db: $db,
            $table: $db.priceHistory,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> propertyNotesRefs(
    Expression<bool> Function($$PropertyNotesTableFilterComposer f) f,
  ) {
    final $$PropertyNotesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.propertyNotes,
      getReferencedColumn: (t) => t.propertyId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PropertyNotesTableFilterComposer(
            $db: $db,
            $table: $db.propertyNotes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> customerPropertyLinksRefs(
    Expression<bool> Function($$CustomerPropertyLinksTableFilterComposer f) f,
  ) {
    final $$CustomerPropertyLinksTableFilterComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.customerPropertyLinks,
          getReferencedColumn: (t) => t.propertyId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$CustomerPropertyLinksTableFilterComposer(
                $db: $db,
                $table: $db.customerPropertyLinks,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }

  Expression<bool> propertyVisitsRefs(
    Expression<bool> Function($$PropertyVisitsTableFilterComposer f) f,
  ) {
    final $$PropertyVisitsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.propertyVisits,
      getReferencedColumn: (t) => t.propertyId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PropertyVisitsTableFilterComposer(
            $db: $db,
            $table: $db.propertyVisits,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> remindersRefs(
    Expression<bool> Function($$RemindersTableFilterComposer f) f,
  ) {
    final $$RemindersTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.reminders,
      getReferencedColumn: (t) => t.propertyId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$RemindersTableFilterComposer(
            $db: $db,
            $table: $db.reminders,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> brokerageRecordsRefs(
    Expression<bool> Function($$BrokerageRecordsTableFilterComposer f) f,
  ) {
    final $$BrokerageRecordsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.brokerageRecords,
      getReferencedColumn: (t) => t.propertyId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$BrokerageRecordsTableFilterComposer(
            $db: $db,
            $table: $db.brokerageRecords,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$PropertiesTableOrderingComposer
    extends Composer<_$AppDatabase, $PropertiesTable> {
  $$PropertiesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get code => $composableBuilder(
    column: $table.code,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get category => $composableBuilder(
    column: $table.category,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get purpose => $composableBuilder(
    column: $table.purpose,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isFavorite => $composableBuilder(
    column: $table.isFavorite,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isShortlisted => $composableBuilder(
    column: $table.isShortlisted,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get photoCount => $composableBuilder(
    column: $table.photoCount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get archivedAt => $composableBuilder(
    column: $table.archivedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAtUtc => $composableBuilder(
    column: $table.createdAtUtc,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAtUtc => $composableBuilder(
    column: $table.updatedAtUtc,
    builder: (column) => ColumnOrderings(column),
  );

  $$PropertyCategoriesTableOrderingComposer get customCategoryId {
    final $$PropertyCategoriesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.customCategoryId,
      referencedTable: $db.propertyCategories,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PropertyCategoriesTableOrderingComposer(
            $db: $db,
            $table: $db.propertyCategories,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$PropertiesTableAnnotationComposer
    extends Composer<_$AppDatabase, $PropertiesTable> {
  $$PropertiesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get code =>
      $composableBuilder(column: $table.code, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get category =>
      $composableBuilder(column: $table.category, builder: (column) => column);

  GeneratedColumn<String> get purpose =>
      $composableBuilder(column: $table.purpose, builder: (column) => column);

  GeneratedColumn<String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get isFavorite => $composableBuilder(
    column: $table.isFavorite,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get isShortlisted => $composableBuilder(
    column: $table.isShortlisted,
    builder: (column) => column,
  );

  GeneratedColumn<int> get photoCount => $composableBuilder(
    column: $table.photoCount,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get archivedAt => $composableBuilder(
    column: $table.archivedAt,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get createdAtUtc => $composableBuilder(
    column: $table.createdAtUtc,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get updatedAtUtc => $composableBuilder(
    column: $table.updatedAtUtc,
    builder: (column) => column,
  );

  $$PropertyCategoriesTableAnnotationComposer get customCategoryId {
    final $$PropertyCategoriesTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.customCategoryId,
          referencedTable: $db.propertyCategories,
          getReferencedColumn: (t) => t.id,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$PropertyCategoriesTableAnnotationComposer(
                $db: $db,
                $table: $db.propertyCategories,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return composer;
  }

  Expression<T> propertyLocationsRefs<T extends Object>(
    Expression<T> Function($$PropertyLocationsTableAnnotationComposer a) f,
  ) {
    final $$PropertyLocationsTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.propertyLocations,
          getReferencedColumn: (t) => t.propertyId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$PropertyLocationsTableAnnotationComposer(
                $db: $db,
                $table: $db.propertyLocations,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }

  Expression<T> propertyMeasurementsRefs<T extends Object>(
    Expression<T> Function($$PropertyMeasurementsTableAnnotationComposer a) f,
  ) {
    final $$PropertyMeasurementsTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.propertyMeasurements,
          getReferencedColumn: (t) => t.propertyId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$PropertyMeasurementsTableAnnotationComposer(
                $db: $db,
                $table: $db.propertyMeasurements,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }

  Expression<T> propertyPricesRefs<T extends Object>(
    Expression<T> Function($$PropertyPricesTableAnnotationComposer a) f,
  ) {
    final $$PropertyPricesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.propertyPrices,
      getReferencedColumn: (t) => t.propertyId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PropertyPricesTableAnnotationComposer(
            $db: $db,
            $table: $db.propertyPrices,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> propertyOwnerLinksRefs<T extends Object>(
    Expression<T> Function($$PropertyOwnerLinksTableAnnotationComposer a) f,
  ) {
    final $$PropertyOwnerLinksTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.propertyOwnerLinks,
          getReferencedColumn: (t) => t.propertyId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$PropertyOwnerLinksTableAnnotationComposer(
                $db: $db,
                $table: $db.propertyOwnerLinks,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }

  Expression<T> propertyMediaRefs<T extends Object>(
    Expression<T> Function($$PropertyMediaTableAnnotationComposer a) f,
  ) {
    final $$PropertyMediaTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.propertyMedia,
      getReferencedColumn: (t) => t.propertyId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PropertyMediaTableAnnotationComposer(
            $db: $db,
            $table: $db.propertyMedia,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> propertyDocumentsRefs<T extends Object>(
    Expression<T> Function($$PropertyDocumentsTableAnnotationComposer a) f,
  ) {
    final $$PropertyDocumentsTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.propertyDocuments,
          getReferencedColumn: (t) => t.propertyId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$PropertyDocumentsTableAnnotationComposer(
                $db: $db,
                $table: $db.propertyDocuments,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }

  Expression<T> propertyFeaturesRefs<T extends Object>(
    Expression<T> Function($$PropertyFeaturesTableAnnotationComposer a) f,
  ) {
    final $$PropertyFeaturesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.propertyFeatures,
      getReferencedColumn: (t) => t.propertyId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PropertyFeaturesTableAnnotationComposer(
            $db: $db,
            $table: $db.propertyFeatures,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> customFieldValuesRefs<T extends Object>(
    Expression<T> Function($$CustomFieldValuesTableAnnotationComposer a) f,
  ) {
    final $$CustomFieldValuesTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.customFieldValues,
          getReferencedColumn: (t) => t.propertyId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$CustomFieldValuesTableAnnotationComposer(
                $db: $db,
                $table: $db.customFieldValues,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }

  Expression<T> priceHistoryRefs<T extends Object>(
    Expression<T> Function($$PriceHistoryTableAnnotationComposer a) f,
  ) {
    final $$PriceHistoryTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.priceHistory,
      getReferencedColumn: (t) => t.propertyId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PriceHistoryTableAnnotationComposer(
            $db: $db,
            $table: $db.priceHistory,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> propertyNotesRefs<T extends Object>(
    Expression<T> Function($$PropertyNotesTableAnnotationComposer a) f,
  ) {
    final $$PropertyNotesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.propertyNotes,
      getReferencedColumn: (t) => t.propertyId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PropertyNotesTableAnnotationComposer(
            $db: $db,
            $table: $db.propertyNotes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> customerPropertyLinksRefs<T extends Object>(
    Expression<T> Function($$CustomerPropertyLinksTableAnnotationComposer a) f,
  ) {
    final $$CustomerPropertyLinksTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.customerPropertyLinks,
          getReferencedColumn: (t) => t.propertyId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$CustomerPropertyLinksTableAnnotationComposer(
                $db: $db,
                $table: $db.customerPropertyLinks,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }

  Expression<T> propertyVisitsRefs<T extends Object>(
    Expression<T> Function($$PropertyVisitsTableAnnotationComposer a) f,
  ) {
    final $$PropertyVisitsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.propertyVisits,
      getReferencedColumn: (t) => t.propertyId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PropertyVisitsTableAnnotationComposer(
            $db: $db,
            $table: $db.propertyVisits,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> remindersRefs<T extends Object>(
    Expression<T> Function($$RemindersTableAnnotationComposer a) f,
  ) {
    final $$RemindersTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.reminders,
      getReferencedColumn: (t) => t.propertyId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$RemindersTableAnnotationComposer(
            $db: $db,
            $table: $db.reminders,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> brokerageRecordsRefs<T extends Object>(
    Expression<T> Function($$BrokerageRecordsTableAnnotationComposer a) f,
  ) {
    final $$BrokerageRecordsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.brokerageRecords,
      getReferencedColumn: (t) => t.propertyId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$BrokerageRecordsTableAnnotationComposer(
            $db: $db,
            $table: $db.brokerageRecords,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$PropertiesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $PropertiesTable,
          Property,
          $$PropertiesTableFilterComposer,
          $$PropertiesTableOrderingComposer,
          $$PropertiesTableAnnotationComposer,
          $$PropertiesTableCreateCompanionBuilder,
          $$PropertiesTableUpdateCompanionBuilder,
          (Property, $$PropertiesTableReferences),
          Property,
          PrefetchHooks Function({
            bool customCategoryId,
            bool propertyLocationsRefs,
            bool propertyMeasurementsRefs,
            bool propertyPricesRefs,
            bool propertyOwnerLinksRefs,
            bool propertyMediaRefs,
            bool propertyDocumentsRefs,
            bool propertyFeaturesRefs,
            bool customFieldValuesRefs,
            bool priceHistoryRefs,
            bool propertyNotesRefs,
            bool customerPropertyLinksRefs,
            bool propertyVisitsRefs,
            bool remindersRefs,
            bool brokerageRecordsRefs,
          })
        > {
  $$PropertiesTableTableManager(_$AppDatabase db, $PropertiesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$PropertiesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$PropertiesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$PropertiesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> code = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String> category = const Value.absent(),
                Value<String?> customCategoryId = const Value.absent(),
                Value<String> purpose = const Value.absent(),
                Value<String> status = const Value.absent(),
                Value<String> description = const Value.absent(),
                Value<bool> isFavorite = const Value.absent(),
                Value<bool> isShortlisted = const Value.absent(),
                Value<int> photoCount = const Value.absent(),
                Value<DateTime?> archivedAt = const Value.absent(),
                Value<DateTime> createdAtUtc = const Value.absent(),
                Value<DateTime> updatedAtUtc = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => PropertiesCompanion(
                id: id,
                code: code,
                name: name,
                category: category,
                customCategoryId: customCategoryId,
                purpose: purpose,
                status: status,
                description: description,
                isFavorite: isFavorite,
                isShortlisted: isShortlisted,
                photoCount: photoCount,
                archivedAt: archivedAt,
                createdAtUtc: createdAtUtc,
                updatedAtUtc: updatedAtUtc,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String code,
                required String name,
                required String category,
                Value<String?> customCategoryId = const Value.absent(),
                required String purpose,
                required String status,
                Value<String> description = const Value.absent(),
                Value<bool> isFavorite = const Value.absent(),
                Value<bool> isShortlisted = const Value.absent(),
                Value<int> photoCount = const Value.absent(),
                Value<DateTime?> archivedAt = const Value.absent(),
                required DateTime createdAtUtc,
                required DateTime updatedAtUtc,
                Value<int> rowid = const Value.absent(),
              }) => PropertiesCompanion.insert(
                id: id,
                code: code,
                name: name,
                category: category,
                customCategoryId: customCategoryId,
                purpose: purpose,
                status: status,
                description: description,
                isFavorite: isFavorite,
                isShortlisted: isShortlisted,
                photoCount: photoCount,
                archivedAt: archivedAt,
                createdAtUtc: createdAtUtc,
                updatedAtUtc: updatedAtUtc,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$PropertiesTable, Property>(table),
                  $$PropertiesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                customCategoryId = false,
                propertyLocationsRefs = false,
                propertyMeasurementsRefs = false,
                propertyPricesRefs = false,
                propertyOwnerLinksRefs = false,
                propertyMediaRefs = false,
                propertyDocumentsRefs = false,
                propertyFeaturesRefs = false,
                customFieldValuesRefs = false,
                priceHistoryRefs = false,
                propertyNotesRefs = false,
                customerPropertyLinksRefs = false,
                propertyVisitsRefs = false,
                remindersRefs = false,
                brokerageRecordsRefs = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (propertyLocationsRefs) db.propertyLocations,
                    if (propertyMeasurementsRefs) db.propertyMeasurements,
                    if (propertyPricesRefs) db.propertyPrices,
                    if (propertyOwnerLinksRefs) db.propertyOwnerLinks,
                    if (propertyMediaRefs) db.propertyMedia,
                    if (propertyDocumentsRefs) db.propertyDocuments,
                    if (propertyFeaturesRefs) db.propertyFeatures,
                    if (customFieldValuesRefs) db.customFieldValues,
                    if (priceHistoryRefs) db.priceHistory,
                    if (propertyNotesRefs) db.propertyNotes,
                    if (customerPropertyLinksRefs) db.customerPropertyLinks,
                    if (propertyVisitsRefs) db.propertyVisits,
                    if (remindersRefs) db.reminders,
                    if (brokerageRecordsRefs) db.brokerageRecords,
                  ],
                  addJoins:
                      <
                        T extends TableManagerState<
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic
                        >
                      >(state) {
                        if (customCategoryId) {
                          state = state.withJoin(
                            currentTable: table,
                            currentColumn: table.customCategoryId,
                            referencedTable: $$PropertiesTableReferences
                                ._customCategoryIdTable(db),
                            referencedColumn: $$PropertiesTableReferences
                                ._customCategoryIdTable(db)
                                .id,
                          ) as T;
                        }

                        return state;
                      },
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (propertyLocationsRefs)
                        await $_getPrefetchedDataByColumns<
                          Property,
                          $PropertiesTable,
                          PropertyLocation,
                          $PropertyLocationsTable
                        >(
                          currentTable: table,
                          referencedTable: $$PropertiesTableReferences
                              ._propertyLocationsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$PropertiesTableReferences(
                                db,
                                table,
                                p0,
                              ).propertyLocationsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'property_id',
                          typedResults: items,
                        ),
                      if (propertyMeasurementsRefs)
                        await $_getPrefetchedDataByColumns<
                          Property,
                          $PropertiesTable,
                          PropertyMeasurement,
                          $PropertyMeasurementsTable
                        >(
                          currentTable: table,
                          referencedTable: $$PropertiesTableReferences
                              ._propertyMeasurementsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$PropertiesTableReferences(
                                db,
                                table,
                                p0,
                              ).propertyMeasurementsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'property_id',
                          typedResults: items,
                        ),
                      if (propertyPricesRefs)
                        await $_getPrefetchedDataByColumns<
                          Property,
                          $PropertiesTable,
                          PropertyPrice,
                          $PropertyPricesTable
                        >(
                          currentTable: table,
                          referencedTable: $$PropertiesTableReferences
                              ._propertyPricesRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$PropertiesTableReferences(
                                db,
                                table,
                                p0,
                              ).propertyPricesRefs,
                          currentColumn: 'id',
                          referencedColumn: 'property_id',
                          typedResults: items,
                        ),
                      if (propertyOwnerLinksRefs)
                        await $_getPrefetchedDataByColumns<
                          Property,
                          $PropertiesTable,
                          PropertyOwnerLink,
                          $PropertyOwnerLinksTable
                        >(
                          currentTable: table,
                          referencedTable: $$PropertiesTableReferences
                              ._propertyOwnerLinksRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$PropertiesTableReferences(
                                db,
                                table,
                                p0,
                              ).propertyOwnerLinksRefs,
                          currentColumn: 'id',
                          referencedColumn: 'property_id',
                          typedResults: items,
                        ),
                      if (propertyMediaRefs)
                        await $_getPrefetchedDataByColumns<
                          Property,
                          $PropertiesTable,
                          PropertyMediaData,
                          $PropertyMediaTable
                        >(
                          currentTable: table,
                          referencedTable: $$PropertiesTableReferences
                              ._propertyMediaRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$PropertiesTableReferences(
                                db,
                                table,
                                p0,
                              ).propertyMediaRefs,
                          currentColumn: 'id',
                          referencedColumn: 'property_id',
                          typedResults: items,
                        ),
                      if (propertyDocumentsRefs)
                        await $_getPrefetchedDataByColumns<
                          Property,
                          $PropertiesTable,
                          PropertyDocument,
                          $PropertyDocumentsTable
                        >(
                          currentTable: table,
                          referencedTable: $$PropertiesTableReferences
                              ._propertyDocumentsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$PropertiesTableReferences(
                                db,
                                table,
                                p0,
                              ).propertyDocumentsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'property_id',
                          typedResults: items,
                        ),
                      if (propertyFeaturesRefs)
                        await $_getPrefetchedDataByColumns<
                          Property,
                          $PropertiesTable,
                          PropertyFeature,
                          $PropertyFeaturesTable
                        >(
                          currentTable: table,
                          referencedTable: $$PropertiesTableReferences
                              ._propertyFeaturesRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$PropertiesTableReferences(
                                db,
                                table,
                                p0,
                              ).propertyFeaturesRefs,
                          currentColumn: 'id',
                          referencedColumn: 'property_id',
                          typedResults: items,
                        ),
                      if (customFieldValuesRefs)
                        await $_getPrefetchedDataByColumns<
                          Property,
                          $PropertiesTable,
                          CustomFieldValue,
                          $CustomFieldValuesTable
                        >(
                          currentTable: table,
                          referencedTable: $$PropertiesTableReferences
                              ._customFieldValuesRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$PropertiesTableReferences(
                                db,
                                table,
                                p0,
                              ).customFieldValuesRefs,
                          currentColumn: 'id',
                          referencedColumn: 'property_id',
                          typedResults: items,
                        ),
                      if (priceHistoryRefs)
                        await $_getPrefetchedDataByColumns<
                          Property,
                          $PropertiesTable,
                          PriceHistoryData,
                          $PriceHistoryTable
                        >(
                          currentTable: table,
                          referencedTable: $$PropertiesTableReferences
                              ._priceHistoryRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$PropertiesTableReferences(
                                db,
                                table,
                                p0,
                              ).priceHistoryRefs,
                          currentColumn: 'id',
                          referencedColumn: 'property_id',
                          typedResults: items,
                        ),
                      if (propertyNotesRefs)
                        await $_getPrefetchedDataByColumns<
                          Property,
                          $PropertiesTable,
                          PropertyNote,
                          $PropertyNotesTable
                        >(
                          currentTable: table,
                          referencedTable: $$PropertiesTableReferences
                              ._propertyNotesRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$PropertiesTableReferences(
                                db,
                                table,
                                p0,
                              ).propertyNotesRefs,
                          currentColumn: 'id',
                          referencedColumn: 'property_id',
                          typedResults: items,
                        ),
                      if (customerPropertyLinksRefs)
                        await $_getPrefetchedDataByColumns<
                          Property,
                          $PropertiesTable,
                          CustomerPropertyLink,
                          $CustomerPropertyLinksTable
                        >(
                          currentTable: table,
                          referencedTable: $$PropertiesTableReferences
                              ._customerPropertyLinksRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$PropertiesTableReferences(
                                db,
                                table,
                                p0,
                              ).customerPropertyLinksRefs,
                          currentColumn: 'id',
                          referencedColumn: 'property_id',
                          typedResults: items,
                        ),
                      if (propertyVisitsRefs)
                        await $_getPrefetchedDataByColumns<
                          Property,
                          $PropertiesTable,
                          PropertyVisit,
                          $PropertyVisitsTable
                        >(
                          currentTable: table,
                          referencedTable: $$PropertiesTableReferences
                              ._propertyVisitsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$PropertiesTableReferences(
                                db,
                                table,
                                p0,
                              ).propertyVisitsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'property_id',
                          typedResults: items,
                        ),
                      if (remindersRefs)
                        await $_getPrefetchedDataByColumns<
                          Property,
                          $PropertiesTable,
                          Reminder,
                          $RemindersTable
                        >(
                          currentTable: table,
                          referencedTable: $$PropertiesTableReferences
                              ._remindersRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$PropertiesTableReferences(
                                db,
                                table,
                                p0,
                              ).remindersRefs,
                          currentColumn: 'id',
                          referencedColumn: 'property_id',
                          typedResults: items,
                        ),
                      if (brokerageRecordsRefs)
                        await $_getPrefetchedDataByColumns<
                          Property,
                          $PropertiesTable,
                          BrokerageRecord,
                          $BrokerageRecordsTable
                        >(
                          currentTable: table,
                          referencedTable: $$PropertiesTableReferences
                              ._brokerageRecordsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$PropertiesTableReferences(
                                db,
                                table,
                                p0,
                              ).brokerageRecordsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'property_id',
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$PropertiesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $PropertiesTable,
      Property,
      $$PropertiesTableFilterComposer,
      $$PropertiesTableOrderingComposer,
      $$PropertiesTableAnnotationComposer,
      $$PropertiesTableCreateCompanionBuilder,
      $$PropertiesTableUpdateCompanionBuilder,
      (Property, $$PropertiesTableReferences),
      Property,
      PrefetchHooks Function({
        bool customCategoryId,
        bool propertyLocationsRefs,
        bool propertyMeasurementsRefs,
        bool propertyPricesRefs,
        bool propertyOwnerLinksRefs,
        bool propertyMediaRefs,
        bool propertyDocumentsRefs,
        bool propertyFeaturesRefs,
        bool customFieldValuesRefs,
        bool priceHistoryRefs,
        bool propertyNotesRefs,
        bool customerPropertyLinksRefs,
        bool propertyVisitsRefs,
        bool remindersRefs,
        bool brokerageRecordsRefs,
      })
    >;
typedef $$PropertyLocationsTableCreateCompanionBuilder =
    PropertyLocationsCompanion Function({
      required String id,
      required String propertyId,
      Value<String> stateName,
      Value<String> district,
      Value<String> taluk,
      Value<String> city,
      Value<String> village,
      Value<String> streetArea,
      Value<String> pincode,
      Value<String> landmark,
      Value<String> surveyNumber,
      Value<String> gpsCoordinates,
      Value<double?> latitude,
      Value<double?> longitude,
      Value<String> mapLink,
      Value<int> rowid,
    });
typedef $$PropertyLocationsTableUpdateCompanionBuilder =
    PropertyLocationsCompanion Function({
      Value<String> id,
      Value<String> propertyId,
      Value<String> stateName,
      Value<String> district,
      Value<String> taluk,
      Value<String> city,
      Value<String> village,
      Value<String> streetArea,
      Value<String> pincode,
      Value<String> landmark,
      Value<String> surveyNumber,
      Value<String> gpsCoordinates,
      Value<double?> latitude,
      Value<double?> longitude,
      Value<String> mapLink,
      Value<int> rowid,
    });

final class $$PropertyLocationsTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $PropertyLocationsTable,
          PropertyLocation
        > {
  $$PropertyLocationsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $PropertiesTable _propertyIdTable(_$AppDatabase db) => db.properties
      .createAlias('property_locations__property_id__properties__id');

  $$PropertiesTableProcessedTableManager get propertyId {
    final $_column = $_itemColumn<String>('property_id')!;

    final manager = $$PropertiesTableTableManager(
      $_db,
      $_db.properties,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_propertyIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$PropertyLocationsTableFilterComposer
    extends Composer<_$AppDatabase, $PropertyLocationsTable> {
  $$PropertyLocationsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get stateName => $composableBuilder(
    column: $table.stateName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get district => $composableBuilder(
    column: $table.district,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get taluk => $composableBuilder(
    column: $table.taluk,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get city => $composableBuilder(
    column: $table.city,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get village => $composableBuilder(
    column: $table.village,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get streetArea => $composableBuilder(
    column: $table.streetArea,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get pincode => $composableBuilder(
    column: $table.pincode,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get landmark => $composableBuilder(
    column: $table.landmark,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get surveyNumber => $composableBuilder(
    column: $table.surveyNumber,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get gpsCoordinates => $composableBuilder(
    column: $table.gpsCoordinates,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get latitude => $composableBuilder(
    column: $table.latitude,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get longitude => $composableBuilder(
    column: $table.longitude,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get mapLink => $composableBuilder(
    column: $table.mapLink,
    builder: (column) => ColumnFilters(column),
  );

  $$PropertiesTableFilterComposer get propertyId {
    final $$PropertiesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.propertyId,
      referencedTable: $db.properties,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PropertiesTableFilterComposer(
            $db: $db,
            $table: $db.properties,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$PropertyLocationsTableOrderingComposer
    extends Composer<_$AppDatabase, $PropertyLocationsTable> {
  $$PropertyLocationsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get stateName => $composableBuilder(
    column: $table.stateName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get district => $composableBuilder(
    column: $table.district,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get taluk => $composableBuilder(
    column: $table.taluk,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get city => $composableBuilder(
    column: $table.city,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get village => $composableBuilder(
    column: $table.village,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get streetArea => $composableBuilder(
    column: $table.streetArea,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get pincode => $composableBuilder(
    column: $table.pincode,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get landmark => $composableBuilder(
    column: $table.landmark,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get surveyNumber => $composableBuilder(
    column: $table.surveyNumber,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get gpsCoordinates => $composableBuilder(
    column: $table.gpsCoordinates,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get latitude => $composableBuilder(
    column: $table.latitude,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get longitude => $composableBuilder(
    column: $table.longitude,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get mapLink => $composableBuilder(
    column: $table.mapLink,
    builder: (column) => ColumnOrderings(column),
  );

  $$PropertiesTableOrderingComposer get propertyId {
    final $$PropertiesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.propertyId,
      referencedTable: $db.properties,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PropertiesTableOrderingComposer(
            $db: $db,
            $table: $db.properties,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$PropertyLocationsTableAnnotationComposer
    extends Composer<_$AppDatabase, $PropertyLocationsTable> {
  $$PropertyLocationsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get stateName =>
      $composableBuilder(column: $table.stateName, builder: (column) => column);

  GeneratedColumn<String> get district =>
      $composableBuilder(column: $table.district, builder: (column) => column);

  GeneratedColumn<String> get taluk =>
      $composableBuilder(column: $table.taluk, builder: (column) => column);

  GeneratedColumn<String> get city =>
      $composableBuilder(column: $table.city, builder: (column) => column);

  GeneratedColumn<String> get village =>
      $composableBuilder(column: $table.village, builder: (column) => column);

  GeneratedColumn<String> get streetArea => $composableBuilder(
    column: $table.streetArea,
    builder: (column) => column,
  );

  GeneratedColumn<String> get pincode =>
      $composableBuilder(column: $table.pincode, builder: (column) => column);

  GeneratedColumn<String> get landmark =>
      $composableBuilder(column: $table.landmark, builder: (column) => column);

  GeneratedColumn<String> get surveyNumber => $composableBuilder(
    column: $table.surveyNumber,
    builder: (column) => column,
  );

  GeneratedColumn<String> get gpsCoordinates => $composableBuilder(
    column: $table.gpsCoordinates,
    builder: (column) => column,
  );

  GeneratedColumn<double> get latitude =>
      $composableBuilder(column: $table.latitude, builder: (column) => column);

  GeneratedColumn<double> get longitude =>
      $composableBuilder(column: $table.longitude, builder: (column) => column);

  GeneratedColumn<String> get mapLink =>
      $composableBuilder(column: $table.mapLink, builder: (column) => column);

  $$PropertiesTableAnnotationComposer get propertyId {
    final $$PropertiesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.propertyId,
      referencedTable: $db.properties,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PropertiesTableAnnotationComposer(
            $db: $db,
            $table: $db.properties,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$PropertyLocationsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $PropertyLocationsTable,
          PropertyLocation,
          $$PropertyLocationsTableFilterComposer,
          $$PropertyLocationsTableOrderingComposer,
          $$PropertyLocationsTableAnnotationComposer,
          $$PropertyLocationsTableCreateCompanionBuilder,
          $$PropertyLocationsTableUpdateCompanionBuilder,
          (PropertyLocation, $$PropertyLocationsTableReferences),
          PropertyLocation,
          PrefetchHooks Function({bool propertyId})
        > {
  $$PropertyLocationsTableTableManager(
    _$AppDatabase db,
    $PropertyLocationsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$PropertyLocationsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$PropertyLocationsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$PropertyLocationsTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> propertyId = const Value.absent(),
                Value<String> stateName = const Value.absent(),
                Value<String> district = const Value.absent(),
                Value<String> taluk = const Value.absent(),
                Value<String> city = const Value.absent(),
                Value<String> village = const Value.absent(),
                Value<String> streetArea = const Value.absent(),
                Value<String> pincode = const Value.absent(),
                Value<String> landmark = const Value.absent(),
                Value<String> surveyNumber = const Value.absent(),
                Value<String> gpsCoordinates = const Value.absent(),
                Value<double?> latitude = const Value.absent(),
                Value<double?> longitude = const Value.absent(),
                Value<String> mapLink = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => PropertyLocationsCompanion(
                id: id,
                propertyId: propertyId,
                stateName: stateName,
                district: district,
                taluk: taluk,
                city: city,
                village: village,
                streetArea: streetArea,
                pincode: pincode,
                landmark: landmark,
                surveyNumber: surveyNumber,
                gpsCoordinates: gpsCoordinates,
                latitude: latitude,
                longitude: longitude,
                mapLink: mapLink,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String propertyId,
                Value<String> stateName = const Value.absent(),
                Value<String> district = const Value.absent(),
                Value<String> taluk = const Value.absent(),
                Value<String> city = const Value.absent(),
                Value<String> village = const Value.absent(),
                Value<String> streetArea = const Value.absent(),
                Value<String> pincode = const Value.absent(),
                Value<String> landmark = const Value.absent(),
                Value<String> surveyNumber = const Value.absent(),
                Value<String> gpsCoordinates = const Value.absent(),
                Value<double?> latitude = const Value.absent(),
                Value<double?> longitude = const Value.absent(),
                Value<String> mapLink = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => PropertyLocationsCompanion.insert(
                id: id,
                propertyId: propertyId,
                stateName: stateName,
                district: district,
                taluk: taluk,
                city: city,
                village: village,
                streetArea: streetArea,
                pincode: pincode,
                landmark: landmark,
                surveyNumber: surveyNumber,
                gpsCoordinates: gpsCoordinates,
                latitude: latitude,
                longitude: longitude,
                mapLink: mapLink,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$PropertyLocationsTable, PropertyLocation>(table),
                  $$PropertyLocationsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({propertyId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (propertyId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.propertyId,
                        referencedTable: $$PropertyLocationsTableReferences
                            ._propertyIdTable(db),
                        referencedColumn: $$PropertyLocationsTableReferences
                            ._propertyIdTable(db)
                            .id,
                      ) as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$PropertyLocationsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $PropertyLocationsTable,
      PropertyLocation,
      $$PropertyLocationsTableFilterComposer,
      $$PropertyLocationsTableOrderingComposer,
      $$PropertyLocationsTableAnnotationComposer,
      $$PropertyLocationsTableCreateCompanionBuilder,
      $$PropertyLocationsTableUpdateCompanionBuilder,
      (PropertyLocation, $$PropertyLocationsTableReferences),
      PropertyLocation,
      PrefetchHooks Function({bool propertyId})
    >;
typedef $$PropertyMeasurementsTableCreateCompanionBuilder =
    PropertyMeasurementsCompanion Function({
      required String id,
      required String propertyId,
      required String primaryUnit,
      Value<int> areaSqFtX100,
      Value<int?> builtUpSqFtX100,
      Value<int?> carpetSqFtX100,
      Value<int?> udsSqFtX100,
      Value<double> landAreaCents,
      Value<double?> frontageFt,
      Value<String> dimensions,
      Value<String?> facing,
      Value<String> roadWidthFt,
      Value<String> roadAccess,
      Value<String> landShape,
      Value<String> bedrooms,
      Value<String> bathrooms,
      Value<String> bhk,
      Value<String> floors,
      Value<String> floorNumber,
      Value<String> totalFloors,
      Value<String> buildingAgeYears,
      Value<String> parking,
      Value<String> furnishing,
      Value<String> preferredTenant,
      Value<String> commercialType,
      Value<String> projectName,
      Value<String> plotNumber,
      Value<String> layoutName,
      Value<String> flatNumber,
      Value<String> builderName,
      Value<String> reraNumber,
      Value<String> leaseDuration,
      Value<int> rowid,
    });
typedef $$PropertyMeasurementsTableUpdateCompanionBuilder =
    PropertyMeasurementsCompanion Function({
      Value<String> id,
      Value<String> propertyId,
      Value<String> primaryUnit,
      Value<int> areaSqFtX100,
      Value<int?> builtUpSqFtX100,
      Value<int?> carpetSqFtX100,
      Value<int?> udsSqFtX100,
      Value<double> landAreaCents,
      Value<double?> frontageFt,
      Value<String> dimensions,
      Value<String?> facing,
      Value<String> roadWidthFt,
      Value<String> roadAccess,
      Value<String> landShape,
      Value<String> bedrooms,
      Value<String> bathrooms,
      Value<String> bhk,
      Value<String> floors,
      Value<String> floorNumber,
      Value<String> totalFloors,
      Value<String> buildingAgeYears,
      Value<String> parking,
      Value<String> furnishing,
      Value<String> preferredTenant,
      Value<String> commercialType,
      Value<String> projectName,
      Value<String> plotNumber,
      Value<String> layoutName,
      Value<String> flatNumber,
      Value<String> builderName,
      Value<String> reraNumber,
      Value<String> leaseDuration,
      Value<int> rowid,
    });

final class $$PropertyMeasurementsTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $PropertyMeasurementsTable,
          PropertyMeasurement
        > {
  $$PropertyMeasurementsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $PropertiesTable _propertyIdTable(_$AppDatabase db) => db.properties
      .createAlias('property_measurements__property_id__properties__id');

  $$PropertiesTableProcessedTableManager get propertyId {
    final $_column = $_itemColumn<String>('property_id')!;

    final manager = $$PropertiesTableTableManager(
      $_db,
      $_db.properties,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_propertyIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$PropertyMeasurementsTableFilterComposer
    extends Composer<_$AppDatabase, $PropertyMeasurementsTable> {
  $$PropertyMeasurementsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get primaryUnit => $composableBuilder(
    column: $table.primaryUnit,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get areaSqFtX100 => $composableBuilder(
    column: $table.areaSqFtX100,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get builtUpSqFtX100 => $composableBuilder(
    column: $table.builtUpSqFtX100,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get carpetSqFtX100 => $composableBuilder(
    column: $table.carpetSqFtX100,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get udsSqFtX100 => $composableBuilder(
    column: $table.udsSqFtX100,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get landAreaCents => $composableBuilder(
    column: $table.landAreaCents,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get frontageFt => $composableBuilder(
    column: $table.frontageFt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get dimensions => $composableBuilder(
    column: $table.dimensions,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get facing => $composableBuilder(
    column: $table.facing,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get roadWidthFt => $composableBuilder(
    column: $table.roadWidthFt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get roadAccess => $composableBuilder(
    column: $table.roadAccess,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get landShape => $composableBuilder(
    column: $table.landShape,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get bedrooms => $composableBuilder(
    column: $table.bedrooms,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get bathrooms => $composableBuilder(
    column: $table.bathrooms,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get bhk => $composableBuilder(
    column: $table.bhk,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get floors => $composableBuilder(
    column: $table.floors,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get floorNumber => $composableBuilder(
    column: $table.floorNumber,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get totalFloors => $composableBuilder(
    column: $table.totalFloors,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get buildingAgeYears => $composableBuilder(
    column: $table.buildingAgeYears,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get parking => $composableBuilder(
    column: $table.parking,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get furnishing => $composableBuilder(
    column: $table.furnishing,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get preferredTenant => $composableBuilder(
    column: $table.preferredTenant,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get commercialType => $composableBuilder(
    column: $table.commercialType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get projectName => $composableBuilder(
    column: $table.projectName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get plotNumber => $composableBuilder(
    column: $table.plotNumber,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get layoutName => $composableBuilder(
    column: $table.layoutName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get flatNumber => $composableBuilder(
    column: $table.flatNumber,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get builderName => $composableBuilder(
    column: $table.builderName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get reraNumber => $composableBuilder(
    column: $table.reraNumber,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get leaseDuration => $composableBuilder(
    column: $table.leaseDuration,
    builder: (column) => ColumnFilters(column),
  );

  $$PropertiesTableFilterComposer get propertyId {
    final $$PropertiesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.propertyId,
      referencedTable: $db.properties,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PropertiesTableFilterComposer(
            $db: $db,
            $table: $db.properties,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$PropertyMeasurementsTableOrderingComposer
    extends Composer<_$AppDatabase, $PropertyMeasurementsTable> {
  $$PropertyMeasurementsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get primaryUnit => $composableBuilder(
    column: $table.primaryUnit,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get areaSqFtX100 => $composableBuilder(
    column: $table.areaSqFtX100,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get builtUpSqFtX100 => $composableBuilder(
    column: $table.builtUpSqFtX100,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get carpetSqFtX100 => $composableBuilder(
    column: $table.carpetSqFtX100,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get udsSqFtX100 => $composableBuilder(
    column: $table.udsSqFtX100,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get landAreaCents => $composableBuilder(
    column: $table.landAreaCents,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get frontageFt => $composableBuilder(
    column: $table.frontageFt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get dimensions => $composableBuilder(
    column: $table.dimensions,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get facing => $composableBuilder(
    column: $table.facing,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get roadWidthFt => $composableBuilder(
    column: $table.roadWidthFt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get roadAccess => $composableBuilder(
    column: $table.roadAccess,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get landShape => $composableBuilder(
    column: $table.landShape,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get bedrooms => $composableBuilder(
    column: $table.bedrooms,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get bathrooms => $composableBuilder(
    column: $table.bathrooms,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get bhk => $composableBuilder(
    column: $table.bhk,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get floors => $composableBuilder(
    column: $table.floors,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get floorNumber => $composableBuilder(
    column: $table.floorNumber,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get totalFloors => $composableBuilder(
    column: $table.totalFloors,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get buildingAgeYears => $composableBuilder(
    column: $table.buildingAgeYears,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get parking => $composableBuilder(
    column: $table.parking,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get furnishing => $composableBuilder(
    column: $table.furnishing,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get preferredTenant => $composableBuilder(
    column: $table.preferredTenant,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get commercialType => $composableBuilder(
    column: $table.commercialType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get projectName => $composableBuilder(
    column: $table.projectName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get plotNumber => $composableBuilder(
    column: $table.plotNumber,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get layoutName => $composableBuilder(
    column: $table.layoutName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get flatNumber => $composableBuilder(
    column: $table.flatNumber,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get builderName => $composableBuilder(
    column: $table.builderName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get reraNumber => $composableBuilder(
    column: $table.reraNumber,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get leaseDuration => $composableBuilder(
    column: $table.leaseDuration,
    builder: (column) => ColumnOrderings(column),
  );

  $$PropertiesTableOrderingComposer get propertyId {
    final $$PropertiesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.propertyId,
      referencedTable: $db.properties,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PropertiesTableOrderingComposer(
            $db: $db,
            $table: $db.properties,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$PropertyMeasurementsTableAnnotationComposer
    extends Composer<_$AppDatabase, $PropertyMeasurementsTable> {
  $$PropertyMeasurementsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get primaryUnit => $composableBuilder(
    column: $table.primaryUnit,
    builder: (column) => column,
  );

  GeneratedColumn<int> get areaSqFtX100 => $composableBuilder(
    column: $table.areaSqFtX100,
    builder: (column) => column,
  );

  GeneratedColumn<int> get builtUpSqFtX100 => $composableBuilder(
    column: $table.builtUpSqFtX100,
    builder: (column) => column,
  );

  GeneratedColumn<int> get carpetSqFtX100 => $composableBuilder(
    column: $table.carpetSqFtX100,
    builder: (column) => column,
  );

  GeneratedColumn<int> get udsSqFtX100 => $composableBuilder(
    column: $table.udsSqFtX100,
    builder: (column) => column,
  );

  GeneratedColumn<double> get landAreaCents => $composableBuilder(
    column: $table.landAreaCents,
    builder: (column) => column,
  );

  GeneratedColumn<double> get frontageFt => $composableBuilder(
    column: $table.frontageFt,
    builder: (column) => column,
  );

  GeneratedColumn<String> get dimensions => $composableBuilder(
    column: $table.dimensions,
    builder: (column) => column,
  );

  GeneratedColumn<String> get facing =>
      $composableBuilder(column: $table.facing, builder: (column) => column);

  GeneratedColumn<String> get roadWidthFt => $composableBuilder(
    column: $table.roadWidthFt,
    builder: (column) => column,
  );

  GeneratedColumn<String> get roadAccess => $composableBuilder(
    column: $table.roadAccess,
    builder: (column) => column,
  );

  GeneratedColumn<String> get landShape =>
      $composableBuilder(column: $table.landShape, builder: (column) => column);

  GeneratedColumn<String> get bedrooms =>
      $composableBuilder(column: $table.bedrooms, builder: (column) => column);

  GeneratedColumn<String> get bathrooms =>
      $composableBuilder(column: $table.bathrooms, builder: (column) => column);

  GeneratedColumn<String> get bhk =>
      $composableBuilder(column: $table.bhk, builder: (column) => column);

  GeneratedColumn<String> get floors =>
      $composableBuilder(column: $table.floors, builder: (column) => column);

  GeneratedColumn<String> get floorNumber => $composableBuilder(
    column: $table.floorNumber,
    builder: (column) => column,
  );

  GeneratedColumn<String> get totalFloors => $composableBuilder(
    column: $table.totalFloors,
    builder: (column) => column,
  );

  GeneratedColumn<String> get buildingAgeYears => $composableBuilder(
    column: $table.buildingAgeYears,
    builder: (column) => column,
  );

  GeneratedColumn<String> get parking =>
      $composableBuilder(column: $table.parking, builder: (column) => column);

  GeneratedColumn<String> get furnishing => $composableBuilder(
    column: $table.furnishing,
    builder: (column) => column,
  );

  GeneratedColumn<String> get preferredTenant => $composableBuilder(
    column: $table.preferredTenant,
    builder: (column) => column,
  );

  GeneratedColumn<String> get commercialType => $composableBuilder(
    column: $table.commercialType,
    builder: (column) => column,
  );

  GeneratedColumn<String> get projectName => $composableBuilder(
    column: $table.projectName,
    builder: (column) => column,
  );

  GeneratedColumn<String> get plotNumber => $composableBuilder(
    column: $table.plotNumber,
    builder: (column) => column,
  );

  GeneratedColumn<String> get layoutName => $composableBuilder(
    column: $table.layoutName,
    builder: (column) => column,
  );

  GeneratedColumn<String> get flatNumber => $composableBuilder(
    column: $table.flatNumber,
    builder: (column) => column,
  );

  GeneratedColumn<String> get builderName => $composableBuilder(
    column: $table.builderName,
    builder: (column) => column,
  );

  GeneratedColumn<String> get reraNumber => $composableBuilder(
    column: $table.reraNumber,
    builder: (column) => column,
  );

  GeneratedColumn<String> get leaseDuration => $composableBuilder(
    column: $table.leaseDuration,
    builder: (column) => column,
  );

  $$PropertiesTableAnnotationComposer get propertyId {
    final $$PropertiesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.propertyId,
      referencedTable: $db.properties,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PropertiesTableAnnotationComposer(
            $db: $db,
            $table: $db.properties,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$PropertyMeasurementsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $PropertyMeasurementsTable,
          PropertyMeasurement,
          $$PropertyMeasurementsTableFilterComposer,
          $$PropertyMeasurementsTableOrderingComposer,
          $$PropertyMeasurementsTableAnnotationComposer,
          $$PropertyMeasurementsTableCreateCompanionBuilder,
          $$PropertyMeasurementsTableUpdateCompanionBuilder,
          (PropertyMeasurement, $$PropertyMeasurementsTableReferences),
          PropertyMeasurement,
          PrefetchHooks Function({bool propertyId})
        > {
  $$PropertyMeasurementsTableTableManager(
    _$AppDatabase db,
    $PropertyMeasurementsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$PropertyMeasurementsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$PropertyMeasurementsTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$PropertyMeasurementsTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> propertyId = const Value.absent(),
                Value<String> primaryUnit = const Value.absent(),
                Value<int> areaSqFtX100 = const Value.absent(),
                Value<int?> builtUpSqFtX100 = const Value.absent(),
                Value<int?> carpetSqFtX100 = const Value.absent(),
                Value<int?> udsSqFtX100 = const Value.absent(),
                Value<double> landAreaCents = const Value.absent(),
                Value<double?> frontageFt = const Value.absent(),
                Value<String> dimensions = const Value.absent(),
                Value<String?> facing = const Value.absent(),
                Value<String> roadWidthFt = const Value.absent(),
                Value<String> roadAccess = const Value.absent(),
                Value<String> landShape = const Value.absent(),
                Value<String> bedrooms = const Value.absent(),
                Value<String> bathrooms = const Value.absent(),
                Value<String> bhk = const Value.absent(),
                Value<String> floors = const Value.absent(),
                Value<String> floorNumber = const Value.absent(),
                Value<String> totalFloors = const Value.absent(),
                Value<String> buildingAgeYears = const Value.absent(),
                Value<String> parking = const Value.absent(),
                Value<String> furnishing = const Value.absent(),
                Value<String> preferredTenant = const Value.absent(),
                Value<String> commercialType = const Value.absent(),
                Value<String> projectName = const Value.absent(),
                Value<String> plotNumber = const Value.absent(),
                Value<String> layoutName = const Value.absent(),
                Value<String> flatNumber = const Value.absent(),
                Value<String> builderName = const Value.absent(),
                Value<String> reraNumber = const Value.absent(),
                Value<String> leaseDuration = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => PropertyMeasurementsCompanion(
                id: id,
                propertyId: propertyId,
                primaryUnit: primaryUnit,
                areaSqFtX100: areaSqFtX100,
                builtUpSqFtX100: builtUpSqFtX100,
                carpetSqFtX100: carpetSqFtX100,
                udsSqFtX100: udsSqFtX100,
                landAreaCents: landAreaCents,
                frontageFt: frontageFt,
                dimensions: dimensions,
                facing: facing,
                roadWidthFt: roadWidthFt,
                roadAccess: roadAccess,
                landShape: landShape,
                bedrooms: bedrooms,
                bathrooms: bathrooms,
                bhk: bhk,
                floors: floors,
                floorNumber: floorNumber,
                totalFloors: totalFloors,
                buildingAgeYears: buildingAgeYears,
                parking: parking,
                furnishing: furnishing,
                preferredTenant: preferredTenant,
                commercialType: commercialType,
                projectName: projectName,
                plotNumber: plotNumber,
                layoutName: layoutName,
                flatNumber: flatNumber,
                builderName: builderName,
                reraNumber: reraNumber,
                leaseDuration: leaseDuration,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String propertyId,
                required String primaryUnit,
                Value<int> areaSqFtX100 = const Value.absent(),
                Value<int?> builtUpSqFtX100 = const Value.absent(),
                Value<int?> carpetSqFtX100 = const Value.absent(),
                Value<int?> udsSqFtX100 = const Value.absent(),
                Value<double> landAreaCents = const Value.absent(),
                Value<double?> frontageFt = const Value.absent(),
                Value<String> dimensions = const Value.absent(),
                Value<String?> facing = const Value.absent(),
                Value<String> roadWidthFt = const Value.absent(),
                Value<String> roadAccess = const Value.absent(),
                Value<String> landShape = const Value.absent(),
                Value<String> bedrooms = const Value.absent(),
                Value<String> bathrooms = const Value.absent(),
                Value<String> bhk = const Value.absent(),
                Value<String> floors = const Value.absent(),
                Value<String> floorNumber = const Value.absent(),
                Value<String> totalFloors = const Value.absent(),
                Value<String> buildingAgeYears = const Value.absent(),
                Value<String> parking = const Value.absent(),
                Value<String> furnishing = const Value.absent(),
                Value<String> preferredTenant = const Value.absent(),
                Value<String> commercialType = const Value.absent(),
                Value<String> projectName = const Value.absent(),
                Value<String> plotNumber = const Value.absent(),
                Value<String> layoutName = const Value.absent(),
                Value<String> flatNumber = const Value.absent(),
                Value<String> builderName = const Value.absent(),
                Value<String> reraNumber = const Value.absent(),
                Value<String> leaseDuration = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => PropertyMeasurementsCompanion.insert(
                id: id,
                propertyId: propertyId,
                primaryUnit: primaryUnit,
                areaSqFtX100: areaSqFtX100,
                builtUpSqFtX100: builtUpSqFtX100,
                carpetSqFtX100: carpetSqFtX100,
                udsSqFtX100: udsSqFtX100,
                landAreaCents: landAreaCents,
                frontageFt: frontageFt,
                dimensions: dimensions,
                facing: facing,
                roadWidthFt: roadWidthFt,
                roadAccess: roadAccess,
                landShape: landShape,
                bedrooms: bedrooms,
                bathrooms: bathrooms,
                bhk: bhk,
                floors: floors,
                floorNumber: floorNumber,
                totalFloors: totalFloors,
                buildingAgeYears: buildingAgeYears,
                parking: parking,
                furnishing: furnishing,
                preferredTenant: preferredTenant,
                commercialType: commercialType,
                projectName: projectName,
                plotNumber: plotNumber,
                layoutName: layoutName,
                flatNumber: flatNumber,
                builderName: builderName,
                reraNumber: reraNumber,
                leaseDuration: leaseDuration,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$PropertyMeasurementsTable, PropertyMeasurement>(
                    table,
                  ),
                  $$PropertyMeasurementsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({propertyId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (propertyId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.propertyId,
                        referencedTable: $$PropertyMeasurementsTableReferences
                            ._propertyIdTable(db),
                        referencedColumn: $$PropertyMeasurementsTableReferences
                            ._propertyIdTable(db)
                            .id,
                      ) as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$PropertyMeasurementsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $PropertyMeasurementsTable,
      PropertyMeasurement,
      $$PropertyMeasurementsTableFilterComposer,
      $$PropertyMeasurementsTableOrderingComposer,
      $$PropertyMeasurementsTableAnnotationComposer,
      $$PropertyMeasurementsTableCreateCompanionBuilder,
      $$PropertyMeasurementsTableUpdateCompanionBuilder,
      (PropertyMeasurement, $$PropertyMeasurementsTableReferences),
      PropertyMeasurement,
      PrefetchHooks Function({bool propertyId})
    >;
typedef $$PropertyPricesTableCreateCompanionBuilder =
    PropertyPricesCompanion Function({
      required String id,
      required String propertyId,
      Value<int> askingPricePaise,
      Value<int> negotiationPricePaise,
      Value<int> guidelineValuePaise,
      Value<int> marketValuePaise,
      Value<int> advancePaise,
      Value<int> maintenancePaise,
      Value<int> securityDepositPaise,
      Value<int> expectedRentPaise,
      Value<double> brokeragePercent,
      Value<bool> bankLoanAvailable,
      Value<String> bankName,
      Value<String> loanNotes,
      Value<int> rowid,
    });
typedef $$PropertyPricesTableUpdateCompanionBuilder =
    PropertyPricesCompanion Function({
      Value<String> id,
      Value<String> propertyId,
      Value<int> askingPricePaise,
      Value<int> negotiationPricePaise,
      Value<int> guidelineValuePaise,
      Value<int> marketValuePaise,
      Value<int> advancePaise,
      Value<int> maintenancePaise,
      Value<int> securityDepositPaise,
      Value<int> expectedRentPaise,
      Value<double> brokeragePercent,
      Value<bool> bankLoanAvailable,
      Value<String> bankName,
      Value<String> loanNotes,
      Value<int> rowid,
    });

final class $$PropertyPricesTableReferences
    extends BaseReferences<_$AppDatabase, $PropertyPricesTable, PropertyPrice> {
  $$PropertyPricesTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $PropertiesTable _propertyIdTable(_$AppDatabase db) =>
      db.properties.createAlias('property_prices__property_id__properties__id');

  $$PropertiesTableProcessedTableManager get propertyId {
    final $_column = $_itemColumn<String>('property_id')!;

    final manager = $$PropertiesTableTableManager(
      $_db,
      $_db.properties,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_propertyIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$PropertyPricesTableFilterComposer
    extends Composer<_$AppDatabase, $PropertyPricesTable> {
  $$PropertyPricesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get askingPricePaise => $composableBuilder(
    column: $table.askingPricePaise,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get negotiationPricePaise => $composableBuilder(
    column: $table.negotiationPricePaise,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get guidelineValuePaise => $composableBuilder(
    column: $table.guidelineValuePaise,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get marketValuePaise => $composableBuilder(
    column: $table.marketValuePaise,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get advancePaise => $composableBuilder(
    column: $table.advancePaise,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get maintenancePaise => $composableBuilder(
    column: $table.maintenancePaise,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get securityDepositPaise => $composableBuilder(
    column: $table.securityDepositPaise,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get expectedRentPaise => $composableBuilder(
    column: $table.expectedRentPaise,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get brokeragePercent => $composableBuilder(
    column: $table.brokeragePercent,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get bankLoanAvailable => $composableBuilder(
    column: $table.bankLoanAvailable,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get bankName => $composableBuilder(
    column: $table.bankName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get loanNotes => $composableBuilder(
    column: $table.loanNotes,
    builder: (column) => ColumnFilters(column),
  );

  $$PropertiesTableFilterComposer get propertyId {
    final $$PropertiesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.propertyId,
      referencedTable: $db.properties,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PropertiesTableFilterComposer(
            $db: $db,
            $table: $db.properties,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$PropertyPricesTableOrderingComposer
    extends Composer<_$AppDatabase, $PropertyPricesTable> {
  $$PropertyPricesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get askingPricePaise => $composableBuilder(
    column: $table.askingPricePaise,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get negotiationPricePaise => $composableBuilder(
    column: $table.negotiationPricePaise,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get guidelineValuePaise => $composableBuilder(
    column: $table.guidelineValuePaise,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get marketValuePaise => $composableBuilder(
    column: $table.marketValuePaise,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get advancePaise => $composableBuilder(
    column: $table.advancePaise,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get maintenancePaise => $composableBuilder(
    column: $table.maintenancePaise,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get securityDepositPaise => $composableBuilder(
    column: $table.securityDepositPaise,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get expectedRentPaise => $composableBuilder(
    column: $table.expectedRentPaise,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get brokeragePercent => $composableBuilder(
    column: $table.brokeragePercent,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get bankLoanAvailable => $composableBuilder(
    column: $table.bankLoanAvailable,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get bankName => $composableBuilder(
    column: $table.bankName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get loanNotes => $composableBuilder(
    column: $table.loanNotes,
    builder: (column) => ColumnOrderings(column),
  );

  $$PropertiesTableOrderingComposer get propertyId {
    final $$PropertiesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.propertyId,
      referencedTable: $db.properties,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PropertiesTableOrderingComposer(
            $db: $db,
            $table: $db.properties,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$PropertyPricesTableAnnotationComposer
    extends Composer<_$AppDatabase, $PropertyPricesTable> {
  $$PropertyPricesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get askingPricePaise => $composableBuilder(
    column: $table.askingPricePaise,
    builder: (column) => column,
  );

  GeneratedColumn<int> get negotiationPricePaise => $composableBuilder(
    column: $table.negotiationPricePaise,
    builder: (column) => column,
  );

  GeneratedColumn<int> get guidelineValuePaise => $composableBuilder(
    column: $table.guidelineValuePaise,
    builder: (column) => column,
  );

  GeneratedColumn<int> get marketValuePaise => $composableBuilder(
    column: $table.marketValuePaise,
    builder: (column) => column,
  );

  GeneratedColumn<int> get advancePaise => $composableBuilder(
    column: $table.advancePaise,
    builder: (column) => column,
  );

  GeneratedColumn<int> get maintenancePaise => $composableBuilder(
    column: $table.maintenancePaise,
    builder: (column) => column,
  );

  GeneratedColumn<int> get securityDepositPaise => $composableBuilder(
    column: $table.securityDepositPaise,
    builder: (column) => column,
  );

  GeneratedColumn<int> get expectedRentPaise => $composableBuilder(
    column: $table.expectedRentPaise,
    builder: (column) => column,
  );

  GeneratedColumn<double> get brokeragePercent => $composableBuilder(
    column: $table.brokeragePercent,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get bankLoanAvailable => $composableBuilder(
    column: $table.bankLoanAvailable,
    builder: (column) => column,
  );

  GeneratedColumn<String> get bankName =>
      $composableBuilder(column: $table.bankName, builder: (column) => column);

  GeneratedColumn<String> get loanNotes =>
      $composableBuilder(column: $table.loanNotes, builder: (column) => column);

  $$PropertiesTableAnnotationComposer get propertyId {
    final $$PropertiesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.propertyId,
      referencedTable: $db.properties,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PropertiesTableAnnotationComposer(
            $db: $db,
            $table: $db.properties,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$PropertyPricesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $PropertyPricesTable,
          PropertyPrice,
          $$PropertyPricesTableFilterComposer,
          $$PropertyPricesTableOrderingComposer,
          $$PropertyPricesTableAnnotationComposer,
          $$PropertyPricesTableCreateCompanionBuilder,
          $$PropertyPricesTableUpdateCompanionBuilder,
          (PropertyPrice, $$PropertyPricesTableReferences),
          PropertyPrice,
          PrefetchHooks Function({bool propertyId})
        > {
  $$PropertyPricesTableTableManager(
    _$AppDatabase db,
    $PropertyPricesTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$PropertyPricesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$PropertyPricesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$PropertyPricesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> propertyId = const Value.absent(),
                Value<int> askingPricePaise = const Value.absent(),
                Value<int> negotiationPricePaise = const Value.absent(),
                Value<int> guidelineValuePaise = const Value.absent(),
                Value<int> marketValuePaise = const Value.absent(),
                Value<int> advancePaise = const Value.absent(),
                Value<int> maintenancePaise = const Value.absent(),
                Value<int> securityDepositPaise = const Value.absent(),
                Value<int> expectedRentPaise = const Value.absent(),
                Value<double> brokeragePercent = const Value.absent(),
                Value<bool> bankLoanAvailable = const Value.absent(),
                Value<String> bankName = const Value.absent(),
                Value<String> loanNotes = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => PropertyPricesCompanion(
                id: id,
                propertyId: propertyId,
                askingPricePaise: askingPricePaise,
                negotiationPricePaise: negotiationPricePaise,
                guidelineValuePaise: guidelineValuePaise,
                marketValuePaise: marketValuePaise,
                advancePaise: advancePaise,
                maintenancePaise: maintenancePaise,
                securityDepositPaise: securityDepositPaise,
                expectedRentPaise: expectedRentPaise,
                brokeragePercent: brokeragePercent,
                bankLoanAvailable: bankLoanAvailable,
                bankName: bankName,
                loanNotes: loanNotes,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String propertyId,
                Value<int> askingPricePaise = const Value.absent(),
                Value<int> negotiationPricePaise = const Value.absent(),
                Value<int> guidelineValuePaise = const Value.absent(),
                Value<int> marketValuePaise = const Value.absent(),
                Value<int> advancePaise = const Value.absent(),
                Value<int> maintenancePaise = const Value.absent(),
                Value<int> securityDepositPaise = const Value.absent(),
                Value<int> expectedRentPaise = const Value.absent(),
                Value<double> brokeragePercent = const Value.absent(),
                Value<bool> bankLoanAvailable = const Value.absent(),
                Value<String> bankName = const Value.absent(),
                Value<String> loanNotes = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => PropertyPricesCompanion.insert(
                id: id,
                propertyId: propertyId,
                askingPricePaise: askingPricePaise,
                negotiationPricePaise: negotiationPricePaise,
                guidelineValuePaise: guidelineValuePaise,
                marketValuePaise: marketValuePaise,
                advancePaise: advancePaise,
                maintenancePaise: maintenancePaise,
                securityDepositPaise: securityDepositPaise,
                expectedRentPaise: expectedRentPaise,
                brokeragePercent: brokeragePercent,
                bankLoanAvailable: bankLoanAvailable,
                bankName: bankName,
                loanNotes: loanNotes,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$PropertyPricesTable, PropertyPrice>(table),
                  $$PropertyPricesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({propertyId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (propertyId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.propertyId,
                        referencedTable: $$PropertyPricesTableReferences
                            ._propertyIdTable(db),
                        referencedColumn: $$PropertyPricesTableReferences
                            ._propertyIdTable(db)
                            .id,
                      ) as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$PropertyPricesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $PropertyPricesTable,
      PropertyPrice,
      $$PropertyPricesTableFilterComposer,
      $$PropertyPricesTableOrderingComposer,
      $$PropertyPricesTableAnnotationComposer,
      $$PropertyPricesTableCreateCompanionBuilder,
      $$PropertyPricesTableUpdateCompanionBuilder,
      (PropertyPrice, $$PropertyPricesTableReferences),
      PropertyPrice,
      PrefetchHooks Function({bool propertyId})
    >;
typedef $$PropertyOwnersTableCreateCompanionBuilder =
    PropertyOwnersCompanion Function({
      required String id,
      required String name,
      Value<String> phone,
      Value<String> whatsapp,
      Value<String> alternatePhone,
      Value<String> address,
      Value<String> villageOrArea,
      Value<String> district,
      Value<String> notes,
      required DateTime createdAtUtc,
      required DateTime updatedAtUtc,
      Value<int> rowid,
    });
typedef $$PropertyOwnersTableUpdateCompanionBuilder =
    PropertyOwnersCompanion Function({
      Value<String> id,
      Value<String> name,
      Value<String> phone,
      Value<String> whatsapp,
      Value<String> alternatePhone,
      Value<String> address,
      Value<String> villageOrArea,
      Value<String> district,
      Value<String> notes,
      Value<DateTime> createdAtUtc,
      Value<DateTime> updatedAtUtc,
      Value<int> rowid,
    });

final class $$PropertyOwnersTableReferences
    extends BaseReferences<_$AppDatabase, $PropertyOwnersTable, PropertyOwner> {
  $$PropertyOwnersTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static MultiTypedResultKey<$PropertyOwnerLinksTable, List<PropertyOwnerLink>>
  _propertyOwnerLinksRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.propertyOwnerLinks,
        aliasName: 'property_owners__id__property_owner_links__owner_id',
      );

  $$PropertyOwnerLinksTableProcessedTableManager get propertyOwnerLinksRefs {
    final manager = $$PropertyOwnerLinksTableTableManager(
      $_db,
      $_db.propertyOwnerLinks,
    ).filter((f) => f.ownerId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _propertyOwnerLinksRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$PropertyOwnersTableFilterComposer
    extends Composer<_$AppDatabase, $PropertyOwnersTable> {
  $$PropertyOwnersTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get phone => $composableBuilder(
    column: $table.phone,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get whatsapp => $composableBuilder(
    column: $table.whatsapp,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get alternatePhone => $composableBuilder(
    column: $table.alternatePhone,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get address => $composableBuilder(
    column: $table.address,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get villageOrArea => $composableBuilder(
    column: $table.villageOrArea,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get district => $composableBuilder(
    column: $table.district,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAtUtc => $composableBuilder(
    column: $table.createdAtUtc,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAtUtc => $composableBuilder(
    column: $table.updatedAtUtc,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> propertyOwnerLinksRefs(
    Expression<bool> Function($$PropertyOwnerLinksTableFilterComposer f) f,
  ) {
    final $$PropertyOwnerLinksTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.propertyOwnerLinks,
      getReferencedColumn: (t) => t.ownerId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PropertyOwnerLinksTableFilterComposer(
            $db: $db,
            $table: $db.propertyOwnerLinks,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$PropertyOwnersTableOrderingComposer
    extends Composer<_$AppDatabase, $PropertyOwnersTable> {
  $$PropertyOwnersTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get phone => $composableBuilder(
    column: $table.phone,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get whatsapp => $composableBuilder(
    column: $table.whatsapp,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get alternatePhone => $composableBuilder(
    column: $table.alternatePhone,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get address => $composableBuilder(
    column: $table.address,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get villageOrArea => $composableBuilder(
    column: $table.villageOrArea,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get district => $composableBuilder(
    column: $table.district,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAtUtc => $composableBuilder(
    column: $table.createdAtUtc,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAtUtc => $composableBuilder(
    column: $table.updatedAtUtc,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$PropertyOwnersTableAnnotationComposer
    extends Composer<_$AppDatabase, $PropertyOwnersTable> {
  $$PropertyOwnersTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get phone =>
      $composableBuilder(column: $table.phone, builder: (column) => column);

  GeneratedColumn<String> get whatsapp =>
      $composableBuilder(column: $table.whatsapp, builder: (column) => column);

  GeneratedColumn<String> get alternatePhone => $composableBuilder(
    column: $table.alternatePhone,
    builder: (column) => column,
  );

  GeneratedColumn<String> get address =>
      $composableBuilder(column: $table.address, builder: (column) => column);

  GeneratedColumn<String> get villageOrArea => $composableBuilder(
    column: $table.villageOrArea,
    builder: (column) => column,
  );

  GeneratedColumn<String> get district =>
      $composableBuilder(column: $table.district, builder: (column) => column);

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAtUtc => $composableBuilder(
    column: $table.createdAtUtc,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get updatedAtUtc => $composableBuilder(
    column: $table.updatedAtUtc,
    builder: (column) => column,
  );

  Expression<T> propertyOwnerLinksRefs<T extends Object>(
    Expression<T> Function($$PropertyOwnerLinksTableAnnotationComposer a) f,
  ) {
    final $$PropertyOwnerLinksTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.propertyOwnerLinks,
          getReferencedColumn: (t) => t.ownerId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$PropertyOwnerLinksTableAnnotationComposer(
                $db: $db,
                $table: $db.propertyOwnerLinks,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }
}

class $$PropertyOwnersTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $PropertyOwnersTable,
          PropertyOwner,
          $$PropertyOwnersTableFilterComposer,
          $$PropertyOwnersTableOrderingComposer,
          $$PropertyOwnersTableAnnotationComposer,
          $$PropertyOwnersTableCreateCompanionBuilder,
          $$PropertyOwnersTableUpdateCompanionBuilder,
          (PropertyOwner, $$PropertyOwnersTableReferences),
          PropertyOwner,
          PrefetchHooks Function({bool propertyOwnerLinksRefs})
        > {
  $$PropertyOwnersTableTableManager(
    _$AppDatabase db,
    $PropertyOwnersTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$PropertyOwnersTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$PropertyOwnersTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$PropertyOwnersTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String> phone = const Value.absent(),
                Value<String> whatsapp = const Value.absent(),
                Value<String> alternatePhone = const Value.absent(),
                Value<String> address = const Value.absent(),
                Value<String> villageOrArea = const Value.absent(),
                Value<String> district = const Value.absent(),
                Value<String> notes = const Value.absent(),
                Value<DateTime> createdAtUtc = const Value.absent(),
                Value<DateTime> updatedAtUtc = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => PropertyOwnersCompanion(
                id: id,
                name: name,
                phone: phone,
                whatsapp: whatsapp,
                alternatePhone: alternatePhone,
                address: address,
                villageOrArea: villageOrArea,
                district: district,
                notes: notes,
                createdAtUtc: createdAtUtc,
                updatedAtUtc: updatedAtUtc,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String name,
                Value<String> phone = const Value.absent(),
                Value<String> whatsapp = const Value.absent(),
                Value<String> alternatePhone = const Value.absent(),
                Value<String> address = const Value.absent(),
                Value<String> villageOrArea = const Value.absent(),
                Value<String> district = const Value.absent(),
                Value<String> notes = const Value.absent(),
                required DateTime createdAtUtc,
                required DateTime updatedAtUtc,
                Value<int> rowid = const Value.absent(),
              }) => PropertyOwnersCompanion.insert(
                id: id,
                name: name,
                phone: phone,
                whatsapp: whatsapp,
                alternatePhone: alternatePhone,
                address: address,
                villageOrArea: villageOrArea,
                district: district,
                notes: notes,
                createdAtUtc: createdAtUtc,
                updatedAtUtc: updatedAtUtc,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$PropertyOwnersTable, PropertyOwner>(table),
                  $$PropertyOwnersTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({propertyOwnerLinksRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [
                if (propertyOwnerLinksRefs) db.propertyOwnerLinks,
              ],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (propertyOwnerLinksRefs)
                    await $_getPrefetchedDataByColumns<
                      PropertyOwner,
                      $PropertyOwnersTable,
                      PropertyOwnerLink,
                      $PropertyOwnerLinksTable
                    >(
                      currentTable: table,
                      referencedTable: $$PropertyOwnersTableReferences
                          ._propertyOwnerLinksRefsTable(db),
                      managerFromTypedResult: (p0) =>
                          $$PropertyOwnersTableReferences(
                            db,
                            table,
                            p0,
                          ).propertyOwnerLinksRefs,
                      currentColumn: 'id',
                      referencedColumn: 'owner_id',
                      typedResults: items,
                    ),
                ];
              },
            );
          },
        ),
      );
}

typedef $$PropertyOwnersTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $PropertyOwnersTable,
      PropertyOwner,
      $$PropertyOwnersTableFilterComposer,
      $$PropertyOwnersTableOrderingComposer,
      $$PropertyOwnersTableAnnotationComposer,
      $$PropertyOwnersTableCreateCompanionBuilder,
      $$PropertyOwnersTableUpdateCompanionBuilder,
      (PropertyOwner, $$PropertyOwnersTableReferences),
      PropertyOwner,
      PrefetchHooks Function({bool propertyOwnerLinksRefs})
    >;
typedef $$PropertyOwnerLinksTableCreateCompanionBuilder =
    PropertyOwnerLinksCompanion Function({
      required String id,
      required String propertyId,
      required String ownerId,
      Value<bool> isPrimary,
      Value<int> rowid,
    });
typedef $$PropertyOwnerLinksTableUpdateCompanionBuilder =
    PropertyOwnerLinksCompanion Function({
      Value<String> id,
      Value<String> propertyId,
      Value<String> ownerId,
      Value<bool> isPrimary,
      Value<int> rowid,
    });

final class $$PropertyOwnerLinksTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $PropertyOwnerLinksTable,
          PropertyOwnerLink
        > {
  $$PropertyOwnerLinksTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $PropertiesTable _propertyIdTable(_$AppDatabase db) => db.properties
      .createAlias('property_owner_links__property_id__properties__id');

  $$PropertiesTableProcessedTableManager get propertyId {
    final $_column = $_itemColumn<String>('property_id')!;

    final manager = $$PropertiesTableTableManager(
      $_db,
      $_db.properties,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_propertyIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $PropertyOwnersTable _ownerIdTable(_$AppDatabase db) => db
      .propertyOwners
      .createAlias('property_owner_links__owner_id__property_owners__id');

  $$PropertyOwnersTableProcessedTableManager get ownerId {
    final $_column = $_itemColumn<String>('owner_id')!;

    final manager = $$PropertyOwnersTableTableManager(
      $_db,
      $_db.propertyOwners,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_ownerIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$PropertyOwnerLinksTableFilterComposer
    extends Composer<_$AppDatabase, $PropertyOwnerLinksTable> {
  $$PropertyOwnerLinksTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isPrimary => $composableBuilder(
    column: $table.isPrimary,
    builder: (column) => ColumnFilters(column),
  );

  $$PropertiesTableFilterComposer get propertyId {
    final $$PropertiesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.propertyId,
      referencedTable: $db.properties,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PropertiesTableFilterComposer(
            $db: $db,
            $table: $db.properties,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$PropertyOwnersTableFilterComposer get ownerId {
    final $$PropertyOwnersTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.ownerId,
      referencedTable: $db.propertyOwners,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PropertyOwnersTableFilterComposer(
            $db: $db,
            $table: $db.propertyOwners,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$PropertyOwnerLinksTableOrderingComposer
    extends Composer<_$AppDatabase, $PropertyOwnerLinksTable> {
  $$PropertyOwnerLinksTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isPrimary => $composableBuilder(
    column: $table.isPrimary,
    builder: (column) => ColumnOrderings(column),
  );

  $$PropertiesTableOrderingComposer get propertyId {
    final $$PropertiesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.propertyId,
      referencedTable: $db.properties,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PropertiesTableOrderingComposer(
            $db: $db,
            $table: $db.properties,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$PropertyOwnersTableOrderingComposer get ownerId {
    final $$PropertyOwnersTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.ownerId,
      referencedTable: $db.propertyOwners,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PropertyOwnersTableOrderingComposer(
            $db: $db,
            $table: $db.propertyOwners,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$PropertyOwnerLinksTableAnnotationComposer
    extends Composer<_$AppDatabase, $PropertyOwnerLinksTable> {
  $$PropertyOwnerLinksTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<bool> get isPrimary =>
      $composableBuilder(column: $table.isPrimary, builder: (column) => column);

  $$PropertiesTableAnnotationComposer get propertyId {
    final $$PropertiesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.propertyId,
      referencedTable: $db.properties,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PropertiesTableAnnotationComposer(
            $db: $db,
            $table: $db.properties,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$PropertyOwnersTableAnnotationComposer get ownerId {
    final $$PropertyOwnersTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.ownerId,
      referencedTable: $db.propertyOwners,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PropertyOwnersTableAnnotationComposer(
            $db: $db,
            $table: $db.propertyOwners,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$PropertyOwnerLinksTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $PropertyOwnerLinksTable,
          PropertyOwnerLink,
          $$PropertyOwnerLinksTableFilterComposer,
          $$PropertyOwnerLinksTableOrderingComposer,
          $$PropertyOwnerLinksTableAnnotationComposer,
          $$PropertyOwnerLinksTableCreateCompanionBuilder,
          $$PropertyOwnerLinksTableUpdateCompanionBuilder,
          (PropertyOwnerLink, $$PropertyOwnerLinksTableReferences),
          PropertyOwnerLink,
          PrefetchHooks Function({bool propertyId, bool ownerId})
        > {
  $$PropertyOwnerLinksTableTableManager(
    _$AppDatabase db,
    $PropertyOwnerLinksTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$PropertyOwnerLinksTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$PropertyOwnerLinksTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$PropertyOwnerLinksTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> propertyId = const Value.absent(),
                Value<String> ownerId = const Value.absent(),
                Value<bool> isPrimary = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => PropertyOwnerLinksCompanion(
                id: id,
                propertyId: propertyId,
                ownerId: ownerId,
                isPrimary: isPrimary,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String propertyId,
                required String ownerId,
                Value<bool> isPrimary = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => PropertyOwnerLinksCompanion.insert(
                id: id,
                propertyId: propertyId,
                ownerId: ownerId,
                isPrimary: isPrimary,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$PropertyOwnerLinksTable, PropertyOwnerLink>(
                    table,
                  ),
                  $$PropertyOwnerLinksTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({propertyId = false, ownerId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (propertyId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.propertyId,
                        referencedTable: $$PropertyOwnerLinksTableReferences
                            ._propertyIdTable(db),
                        referencedColumn: $$PropertyOwnerLinksTableReferences
                            ._propertyIdTable(db)
                            .id,
                      ) as T;
                    }
                    if (ownerId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.ownerId,
                        referencedTable: $$PropertyOwnerLinksTableReferences
                            ._ownerIdTable(db),
                        referencedColumn: $$PropertyOwnerLinksTableReferences
                            ._ownerIdTable(db)
                            .id,
                      ) as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$PropertyOwnerLinksTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $PropertyOwnerLinksTable,
      PropertyOwnerLink,
      $$PropertyOwnerLinksTableFilterComposer,
      $$PropertyOwnerLinksTableOrderingComposer,
      $$PropertyOwnerLinksTableAnnotationComposer,
      $$PropertyOwnerLinksTableCreateCompanionBuilder,
      $$PropertyOwnerLinksTableUpdateCompanionBuilder,
      (PropertyOwnerLink, $$PropertyOwnerLinksTableReferences),
      PropertyOwnerLink,
      PrefetchHooks Function({bool propertyId, bool ownerId})
    >;
typedef $$PropertyMediaTableCreateCompanionBuilder =
    PropertyMediaCompanion Function({
      required String id,
      required String propertyId,
      required String mediaType,
      required String relativePath,
      Value<String> thumbnailPath,
      required String fileName,
      required String mimeType,
      Value<String> documentTypeLabel,
      Value<String> caption,
      Value<int> sizeBytes,
      Value<int> durationMs,
      Value<int> sortOrder,
      Value<bool> isCover,
      required DateTime createdAtUtc,
      Value<int> rowid,
    });
typedef $$PropertyMediaTableUpdateCompanionBuilder =
    PropertyMediaCompanion Function({
      Value<String> id,
      Value<String> propertyId,
      Value<String> mediaType,
      Value<String> relativePath,
      Value<String> thumbnailPath,
      Value<String> fileName,
      Value<String> mimeType,
      Value<String> documentTypeLabel,
      Value<String> caption,
      Value<int> sizeBytes,
      Value<int> durationMs,
      Value<int> sortOrder,
      Value<bool> isCover,
      Value<DateTime> createdAtUtc,
      Value<int> rowid,
    });

final class $$PropertyMediaTableReferences
    extends
        BaseReferences<_$AppDatabase, $PropertyMediaTable, PropertyMediaData> {
  $$PropertyMediaTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $PropertiesTable _propertyIdTable(_$AppDatabase db) =>
      db.properties.createAlias('property_media__property_id__properties__id');

  $$PropertiesTableProcessedTableManager get propertyId {
    final $_column = $_itemColumn<String>('property_id')!;

    final manager = $$PropertiesTableTableManager(
      $_db,
      $_db.properties,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_propertyIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$PropertyMediaTableFilterComposer
    extends Composer<_$AppDatabase, $PropertyMediaTable> {
  $$PropertyMediaTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get mediaType => $composableBuilder(
    column: $table.mediaType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get relativePath => $composableBuilder(
    column: $table.relativePath,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get thumbnailPath => $composableBuilder(
    column: $table.thumbnailPath,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get fileName => $composableBuilder(
    column: $table.fileName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get mimeType => $composableBuilder(
    column: $table.mimeType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get documentTypeLabel => $composableBuilder(
    column: $table.documentTypeLabel,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get caption => $composableBuilder(
    column: $table.caption,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get sizeBytes => $composableBuilder(
    column: $table.sizeBytes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get durationMs => $composableBuilder(
    column: $table.durationMs,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get sortOrder => $composableBuilder(
    column: $table.sortOrder,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isCover => $composableBuilder(
    column: $table.isCover,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAtUtc => $composableBuilder(
    column: $table.createdAtUtc,
    builder: (column) => ColumnFilters(column),
  );

  $$PropertiesTableFilterComposer get propertyId {
    final $$PropertiesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.propertyId,
      referencedTable: $db.properties,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PropertiesTableFilterComposer(
            $db: $db,
            $table: $db.properties,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$PropertyMediaTableOrderingComposer
    extends Composer<_$AppDatabase, $PropertyMediaTable> {
  $$PropertyMediaTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get mediaType => $composableBuilder(
    column: $table.mediaType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get relativePath => $composableBuilder(
    column: $table.relativePath,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get thumbnailPath => $composableBuilder(
    column: $table.thumbnailPath,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get fileName => $composableBuilder(
    column: $table.fileName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get mimeType => $composableBuilder(
    column: $table.mimeType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get documentTypeLabel => $composableBuilder(
    column: $table.documentTypeLabel,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get caption => $composableBuilder(
    column: $table.caption,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get sizeBytes => $composableBuilder(
    column: $table.sizeBytes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get durationMs => $composableBuilder(
    column: $table.durationMs,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get sortOrder => $composableBuilder(
    column: $table.sortOrder,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isCover => $composableBuilder(
    column: $table.isCover,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAtUtc => $composableBuilder(
    column: $table.createdAtUtc,
    builder: (column) => ColumnOrderings(column),
  );

  $$PropertiesTableOrderingComposer get propertyId {
    final $$PropertiesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.propertyId,
      referencedTable: $db.properties,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PropertiesTableOrderingComposer(
            $db: $db,
            $table: $db.properties,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$PropertyMediaTableAnnotationComposer
    extends Composer<_$AppDatabase, $PropertyMediaTable> {
  $$PropertyMediaTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get mediaType =>
      $composableBuilder(column: $table.mediaType, builder: (column) => column);

  GeneratedColumn<String> get relativePath => $composableBuilder(
    column: $table.relativePath,
    builder: (column) => column,
  );

  GeneratedColumn<String> get thumbnailPath => $composableBuilder(
    column: $table.thumbnailPath,
    builder: (column) => column,
  );

  GeneratedColumn<String> get fileName =>
      $composableBuilder(column: $table.fileName, builder: (column) => column);

  GeneratedColumn<String> get mimeType =>
      $composableBuilder(column: $table.mimeType, builder: (column) => column);

  GeneratedColumn<String> get documentTypeLabel => $composableBuilder(
    column: $table.documentTypeLabel,
    builder: (column) => column,
  );

  GeneratedColumn<String> get caption =>
      $composableBuilder(column: $table.caption, builder: (column) => column);

  GeneratedColumn<int> get sizeBytes =>
      $composableBuilder(column: $table.sizeBytes, builder: (column) => column);

  GeneratedColumn<int> get durationMs => $composableBuilder(
    column: $table.durationMs,
    builder: (column) => column,
  );

  GeneratedColumn<int> get sortOrder =>
      $composableBuilder(column: $table.sortOrder, builder: (column) => column);

  GeneratedColumn<bool> get isCover =>
      $composableBuilder(column: $table.isCover, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAtUtc => $composableBuilder(
    column: $table.createdAtUtc,
    builder: (column) => column,
  );

  $$PropertiesTableAnnotationComposer get propertyId {
    final $$PropertiesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.propertyId,
      referencedTable: $db.properties,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PropertiesTableAnnotationComposer(
            $db: $db,
            $table: $db.properties,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$PropertyMediaTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $PropertyMediaTable,
          PropertyMediaData,
          $$PropertyMediaTableFilterComposer,
          $$PropertyMediaTableOrderingComposer,
          $$PropertyMediaTableAnnotationComposer,
          $$PropertyMediaTableCreateCompanionBuilder,
          $$PropertyMediaTableUpdateCompanionBuilder,
          (PropertyMediaData, $$PropertyMediaTableReferences),
          PropertyMediaData,
          PrefetchHooks Function({bool propertyId})
        > {
  $$PropertyMediaTableTableManager(_$AppDatabase db, $PropertyMediaTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$PropertyMediaTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$PropertyMediaTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$PropertyMediaTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> propertyId = const Value.absent(),
                Value<String> mediaType = const Value.absent(),
                Value<String> relativePath = const Value.absent(),
                Value<String> thumbnailPath = const Value.absent(),
                Value<String> fileName = const Value.absent(),
                Value<String> mimeType = const Value.absent(),
                Value<String> documentTypeLabel = const Value.absent(),
                Value<String> caption = const Value.absent(),
                Value<int> sizeBytes = const Value.absent(),
                Value<int> durationMs = const Value.absent(),
                Value<int> sortOrder = const Value.absent(),
                Value<bool> isCover = const Value.absent(),
                Value<DateTime> createdAtUtc = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => PropertyMediaCompanion(
                id: id,
                propertyId: propertyId,
                mediaType: mediaType,
                relativePath: relativePath,
                thumbnailPath: thumbnailPath,
                fileName: fileName,
                mimeType: mimeType,
                documentTypeLabel: documentTypeLabel,
                caption: caption,
                sizeBytes: sizeBytes,
                durationMs: durationMs,
                sortOrder: sortOrder,
                isCover: isCover,
                createdAtUtc: createdAtUtc,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String propertyId,
                required String mediaType,
                required String relativePath,
                Value<String> thumbnailPath = const Value.absent(),
                required String fileName,
                required String mimeType,
                Value<String> documentTypeLabel = const Value.absent(),
                Value<String> caption = const Value.absent(),
                Value<int> sizeBytes = const Value.absent(),
                Value<int> durationMs = const Value.absent(),
                Value<int> sortOrder = const Value.absent(),
                Value<bool> isCover = const Value.absent(),
                required DateTime createdAtUtc,
                Value<int> rowid = const Value.absent(),
              }) => PropertyMediaCompanion.insert(
                id: id,
                propertyId: propertyId,
                mediaType: mediaType,
                relativePath: relativePath,
                thumbnailPath: thumbnailPath,
                fileName: fileName,
                mimeType: mimeType,
                documentTypeLabel: documentTypeLabel,
                caption: caption,
                sizeBytes: sizeBytes,
                durationMs: durationMs,
                sortOrder: sortOrder,
                isCover: isCover,
                createdAtUtc: createdAtUtc,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$PropertyMediaTable, PropertyMediaData>(table),
                  $$PropertyMediaTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({propertyId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (propertyId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.propertyId,
                        referencedTable: $$PropertyMediaTableReferences
                            ._propertyIdTable(db),
                        referencedColumn: $$PropertyMediaTableReferences
                            ._propertyIdTable(db)
                            .id,
                      ) as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$PropertyMediaTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $PropertyMediaTable,
      PropertyMediaData,
      $$PropertyMediaTableFilterComposer,
      $$PropertyMediaTableOrderingComposer,
      $$PropertyMediaTableAnnotationComposer,
      $$PropertyMediaTableCreateCompanionBuilder,
      $$PropertyMediaTableUpdateCompanionBuilder,
      (PropertyMediaData, $$PropertyMediaTableReferences),
      PropertyMediaData,
      PrefetchHooks Function({bool propertyId})
    >;
typedef $$PropertyDocumentsTableCreateCompanionBuilder =
    PropertyDocumentsCompanion Function({
      required String id,
      required String propertyId,
      required String docName,
      required String status,
      Value<String> notes,
      Value<String> legalVerificationStatus,
      Value<int> rowid,
    });
typedef $$PropertyDocumentsTableUpdateCompanionBuilder =
    PropertyDocumentsCompanion Function({
      Value<String> id,
      Value<String> propertyId,
      Value<String> docName,
      Value<String> status,
      Value<String> notes,
      Value<String> legalVerificationStatus,
      Value<int> rowid,
    });

final class $$PropertyDocumentsTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $PropertyDocumentsTable,
          PropertyDocument
        > {
  $$PropertyDocumentsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $PropertiesTable _propertyIdTable(_$AppDatabase db) => db.properties
      .createAlias('property_documents__property_id__properties__id');

  $$PropertiesTableProcessedTableManager get propertyId {
    final $_column = $_itemColumn<String>('property_id')!;

    final manager = $$PropertiesTableTableManager(
      $_db,
      $_db.properties,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_propertyIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$PropertyDocumentsTableFilterComposer
    extends Composer<_$AppDatabase, $PropertyDocumentsTable> {
  $$PropertyDocumentsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get docName => $composableBuilder(
    column: $table.docName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get legalVerificationStatus => $composableBuilder(
    column: $table.legalVerificationStatus,
    builder: (column) => ColumnFilters(column),
  );

  $$PropertiesTableFilterComposer get propertyId {
    final $$PropertiesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.propertyId,
      referencedTable: $db.properties,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PropertiesTableFilterComposer(
            $db: $db,
            $table: $db.properties,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$PropertyDocumentsTableOrderingComposer
    extends Composer<_$AppDatabase, $PropertyDocumentsTable> {
  $$PropertyDocumentsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get docName => $composableBuilder(
    column: $table.docName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get legalVerificationStatus => $composableBuilder(
    column: $table.legalVerificationStatus,
    builder: (column) => ColumnOrderings(column),
  );

  $$PropertiesTableOrderingComposer get propertyId {
    final $$PropertiesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.propertyId,
      referencedTable: $db.properties,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PropertiesTableOrderingComposer(
            $db: $db,
            $table: $db.properties,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$PropertyDocumentsTableAnnotationComposer
    extends Composer<_$AppDatabase, $PropertyDocumentsTable> {
  $$PropertyDocumentsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get docName =>
      $composableBuilder(column: $table.docName, builder: (column) => column);

  GeneratedColumn<String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);

  GeneratedColumn<String> get legalVerificationStatus => $composableBuilder(
    column: $table.legalVerificationStatus,
    builder: (column) => column,
  );

  $$PropertiesTableAnnotationComposer get propertyId {
    final $$PropertiesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.propertyId,
      referencedTable: $db.properties,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PropertiesTableAnnotationComposer(
            $db: $db,
            $table: $db.properties,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$PropertyDocumentsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $PropertyDocumentsTable,
          PropertyDocument,
          $$PropertyDocumentsTableFilterComposer,
          $$PropertyDocumentsTableOrderingComposer,
          $$PropertyDocumentsTableAnnotationComposer,
          $$PropertyDocumentsTableCreateCompanionBuilder,
          $$PropertyDocumentsTableUpdateCompanionBuilder,
          (PropertyDocument, $$PropertyDocumentsTableReferences),
          PropertyDocument,
          PrefetchHooks Function({bool propertyId})
        > {
  $$PropertyDocumentsTableTableManager(
    _$AppDatabase db,
    $PropertyDocumentsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$PropertyDocumentsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$PropertyDocumentsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$PropertyDocumentsTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> propertyId = const Value.absent(),
                Value<String> docName = const Value.absent(),
                Value<String> status = const Value.absent(),
                Value<String> notes = const Value.absent(),
                Value<String> legalVerificationStatus = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => PropertyDocumentsCompanion(
                id: id,
                propertyId: propertyId,
                docName: docName,
                status: status,
                notes: notes,
                legalVerificationStatus: legalVerificationStatus,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String propertyId,
                required String docName,
                required String status,
                Value<String> notes = const Value.absent(),
                Value<String> legalVerificationStatus = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => PropertyDocumentsCompanion.insert(
                id: id,
                propertyId: propertyId,
                docName: docName,
                status: status,
                notes: notes,
                legalVerificationStatus: legalVerificationStatus,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$PropertyDocumentsTable, PropertyDocument>(table),
                  $$PropertyDocumentsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({propertyId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (propertyId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.propertyId,
                        referencedTable: $$PropertyDocumentsTableReferences
                            ._propertyIdTable(db),
                        referencedColumn: $$PropertyDocumentsTableReferences
                            ._propertyIdTable(db)
                            .id,
                      ) as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$PropertyDocumentsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $PropertyDocumentsTable,
      PropertyDocument,
      $$PropertyDocumentsTableFilterComposer,
      $$PropertyDocumentsTableOrderingComposer,
      $$PropertyDocumentsTableAnnotationComposer,
      $$PropertyDocumentsTableCreateCompanionBuilder,
      $$PropertyDocumentsTableUpdateCompanionBuilder,
      (PropertyDocument, $$PropertyDocumentsTableReferences),
      PropertyDocument,
      PrefetchHooks Function({bool propertyId})
    >;
typedef $$PropertyFeaturesTableCreateCompanionBuilder =
    PropertyFeaturesCompanion Function({
      required String id,
      required String propertyId,
      required String featureName,
      Value<String> featureValue,
      Value<int> rowid,
    });
typedef $$PropertyFeaturesTableUpdateCompanionBuilder =
    PropertyFeaturesCompanion Function({
      Value<String> id,
      Value<String> propertyId,
      Value<String> featureName,
      Value<String> featureValue,
      Value<int> rowid,
    });

final class $$PropertyFeaturesTableReferences
    extends
        BaseReferences<_$AppDatabase, $PropertyFeaturesTable, PropertyFeature> {
  $$PropertyFeaturesTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $PropertiesTable _propertyIdTable(_$AppDatabase db) => db.properties
      .createAlias('property_features__property_id__properties__id');

  $$PropertiesTableProcessedTableManager get propertyId {
    final $_column = $_itemColumn<String>('property_id')!;

    final manager = $$PropertiesTableTableManager(
      $_db,
      $_db.properties,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_propertyIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$PropertyFeaturesTableFilterComposer
    extends Composer<_$AppDatabase, $PropertyFeaturesTable> {
  $$PropertyFeaturesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get featureName => $composableBuilder(
    column: $table.featureName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get featureValue => $composableBuilder(
    column: $table.featureValue,
    builder: (column) => ColumnFilters(column),
  );

  $$PropertiesTableFilterComposer get propertyId {
    final $$PropertiesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.propertyId,
      referencedTable: $db.properties,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PropertiesTableFilterComposer(
            $db: $db,
            $table: $db.properties,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$PropertyFeaturesTableOrderingComposer
    extends Composer<_$AppDatabase, $PropertyFeaturesTable> {
  $$PropertyFeaturesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get featureName => $composableBuilder(
    column: $table.featureName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get featureValue => $composableBuilder(
    column: $table.featureValue,
    builder: (column) => ColumnOrderings(column),
  );

  $$PropertiesTableOrderingComposer get propertyId {
    final $$PropertiesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.propertyId,
      referencedTable: $db.properties,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PropertiesTableOrderingComposer(
            $db: $db,
            $table: $db.properties,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$PropertyFeaturesTableAnnotationComposer
    extends Composer<_$AppDatabase, $PropertyFeaturesTable> {
  $$PropertyFeaturesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get featureName => $composableBuilder(
    column: $table.featureName,
    builder: (column) => column,
  );

  GeneratedColumn<String> get featureValue => $composableBuilder(
    column: $table.featureValue,
    builder: (column) => column,
  );

  $$PropertiesTableAnnotationComposer get propertyId {
    final $$PropertiesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.propertyId,
      referencedTable: $db.properties,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PropertiesTableAnnotationComposer(
            $db: $db,
            $table: $db.properties,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$PropertyFeaturesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $PropertyFeaturesTable,
          PropertyFeature,
          $$PropertyFeaturesTableFilterComposer,
          $$PropertyFeaturesTableOrderingComposer,
          $$PropertyFeaturesTableAnnotationComposer,
          $$PropertyFeaturesTableCreateCompanionBuilder,
          $$PropertyFeaturesTableUpdateCompanionBuilder,
          (PropertyFeature, $$PropertyFeaturesTableReferences),
          PropertyFeature,
          PrefetchHooks Function({bool propertyId})
        > {
  $$PropertyFeaturesTableTableManager(
    _$AppDatabase db,
    $PropertyFeaturesTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$PropertyFeaturesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$PropertyFeaturesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$PropertyFeaturesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> propertyId = const Value.absent(),
                Value<String> featureName = const Value.absent(),
                Value<String> featureValue = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => PropertyFeaturesCompanion(
                id: id,
                propertyId: propertyId,
                featureName: featureName,
                featureValue: featureValue,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String propertyId,
                required String featureName,
                Value<String> featureValue = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => PropertyFeaturesCompanion.insert(
                id: id,
                propertyId: propertyId,
                featureName: featureName,
                featureValue: featureValue,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$PropertyFeaturesTable, PropertyFeature>(table),
                  $$PropertyFeaturesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({propertyId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (propertyId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.propertyId,
                        referencedTable: $$PropertyFeaturesTableReferences
                            ._propertyIdTable(db),
                        referencedColumn: $$PropertyFeaturesTableReferences
                            ._propertyIdTable(db)
                            .id,
                      ) as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$PropertyFeaturesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $PropertyFeaturesTable,
      PropertyFeature,
      $$PropertyFeaturesTableFilterComposer,
      $$PropertyFeaturesTableOrderingComposer,
      $$PropertyFeaturesTableAnnotationComposer,
      $$PropertyFeaturesTableCreateCompanionBuilder,
      $$PropertyFeaturesTableUpdateCompanionBuilder,
      (PropertyFeature, $$PropertyFeaturesTableReferences),
      PropertyFeature,
      PrefetchHooks Function({bool propertyId})
    >;
typedef $$CustomFieldsTableCreateCompanionBuilder =
    CustomFieldsCompanion Function({
      required String id,
      required String categoryId,
      required String name,
      required String fieldType,
      Value<bool> isRequired,
      Value<String> optionsJson,
      Value<int> sortOrder,
      Value<int> rowid,
    });
typedef $$CustomFieldsTableUpdateCompanionBuilder =
    CustomFieldsCompanion Function({
      Value<String> id,
      Value<String> categoryId,
      Value<String> name,
      Value<String> fieldType,
      Value<bool> isRequired,
      Value<String> optionsJson,
      Value<int> sortOrder,
      Value<int> rowid,
    });

final class $$CustomFieldsTableReferences
    extends BaseReferences<_$AppDatabase, $CustomFieldsTable, CustomField> {
  $$CustomFieldsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $PropertyCategoriesTable _categoryIdTable(_$AppDatabase db) => db
      .propertyCategories
      .createAlias('custom_fields__category_id__property_categories__id');

  $$PropertyCategoriesTableProcessedTableManager get categoryId {
    final $_column = $_itemColumn<String>('category_id')!;

    final manager = $$PropertyCategoriesTableTableManager(
      $_db,
      $_db.propertyCategories,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_categoryIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static MultiTypedResultKey<$CustomFieldValuesTable, List<CustomFieldValue>>
  _customFieldValuesRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.customFieldValues,
        aliasName: 'custom_fields__id__custom_field_values__field_id',
      );

  $$CustomFieldValuesTableProcessedTableManager get customFieldValuesRefs {
    final manager = $$CustomFieldValuesTableTableManager(
      $_db,
      $_db.customFieldValues,
    ).filter((f) => f.fieldId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _customFieldValuesRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$CustomFieldsTableFilterComposer
    extends Composer<_$AppDatabase, $CustomFieldsTable> {
  $$CustomFieldsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get fieldType => $composableBuilder(
    column: $table.fieldType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isRequired => $composableBuilder(
    column: $table.isRequired,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get optionsJson => $composableBuilder(
    column: $table.optionsJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get sortOrder => $composableBuilder(
    column: $table.sortOrder,
    builder: (column) => ColumnFilters(column),
  );

  $$PropertyCategoriesTableFilterComposer get categoryId {
    final $$PropertyCategoriesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.categoryId,
      referencedTable: $db.propertyCategories,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PropertyCategoriesTableFilterComposer(
            $db: $db,
            $table: $db.propertyCategories,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<bool> customFieldValuesRefs(
    Expression<bool> Function($$CustomFieldValuesTableFilterComposer f) f,
  ) {
    final $$CustomFieldValuesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.customFieldValues,
      getReferencedColumn: (t) => t.fieldId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CustomFieldValuesTableFilterComposer(
            $db: $db,
            $table: $db.customFieldValues,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$CustomFieldsTableOrderingComposer
    extends Composer<_$AppDatabase, $CustomFieldsTable> {
  $$CustomFieldsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get fieldType => $composableBuilder(
    column: $table.fieldType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isRequired => $composableBuilder(
    column: $table.isRequired,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get optionsJson => $composableBuilder(
    column: $table.optionsJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get sortOrder => $composableBuilder(
    column: $table.sortOrder,
    builder: (column) => ColumnOrderings(column),
  );

  $$PropertyCategoriesTableOrderingComposer get categoryId {
    final $$PropertyCategoriesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.categoryId,
      referencedTable: $db.propertyCategories,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PropertyCategoriesTableOrderingComposer(
            $db: $db,
            $table: $db.propertyCategories,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$CustomFieldsTableAnnotationComposer
    extends Composer<_$AppDatabase, $CustomFieldsTable> {
  $$CustomFieldsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get fieldType =>
      $composableBuilder(column: $table.fieldType, builder: (column) => column);

  GeneratedColumn<bool> get isRequired => $composableBuilder(
    column: $table.isRequired,
    builder: (column) => column,
  );

  GeneratedColumn<String> get optionsJson => $composableBuilder(
    column: $table.optionsJson,
    builder: (column) => column,
  );

  GeneratedColumn<int> get sortOrder =>
      $composableBuilder(column: $table.sortOrder, builder: (column) => column);

  $$PropertyCategoriesTableAnnotationComposer get categoryId {
    final $$PropertyCategoriesTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.categoryId,
          referencedTable: $db.propertyCategories,
          getReferencedColumn: (t) => t.id,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$PropertyCategoriesTableAnnotationComposer(
                $db: $db,
                $table: $db.propertyCategories,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return composer;
  }

  Expression<T> customFieldValuesRefs<T extends Object>(
    Expression<T> Function($$CustomFieldValuesTableAnnotationComposer a) f,
  ) {
    final $$CustomFieldValuesTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.customFieldValues,
          getReferencedColumn: (t) => t.fieldId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$CustomFieldValuesTableAnnotationComposer(
                $db: $db,
                $table: $db.customFieldValues,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }
}

class $$CustomFieldsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $CustomFieldsTable,
          CustomField,
          $$CustomFieldsTableFilterComposer,
          $$CustomFieldsTableOrderingComposer,
          $$CustomFieldsTableAnnotationComposer,
          $$CustomFieldsTableCreateCompanionBuilder,
          $$CustomFieldsTableUpdateCompanionBuilder,
          (CustomField, $$CustomFieldsTableReferences),
          CustomField,
          PrefetchHooks Function({bool categoryId, bool customFieldValuesRefs})
        > {
  $$CustomFieldsTableTableManager(_$AppDatabase db, $CustomFieldsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$CustomFieldsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$CustomFieldsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$CustomFieldsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> categoryId = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String> fieldType = const Value.absent(),
                Value<bool> isRequired = const Value.absent(),
                Value<String> optionsJson = const Value.absent(),
                Value<int> sortOrder = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => CustomFieldsCompanion(
                id: id,
                categoryId: categoryId,
                name: name,
                fieldType: fieldType,
                isRequired: isRequired,
                optionsJson: optionsJson,
                sortOrder: sortOrder,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String categoryId,
                required String name,
                required String fieldType,
                Value<bool> isRequired = const Value.absent(),
                Value<String> optionsJson = const Value.absent(),
                Value<int> sortOrder = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => CustomFieldsCompanion.insert(
                id: id,
                categoryId: categoryId,
                name: name,
                fieldType: fieldType,
                isRequired: isRequired,
                optionsJson: optionsJson,
                sortOrder: sortOrder,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$CustomFieldsTable, CustomField>(table),
                  $$CustomFieldsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({categoryId = false, customFieldValuesRefs = false}) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (customFieldValuesRefs) db.customFieldValues,
                  ],
                  addJoins:
                      <
                        T extends TableManagerState<
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic
                        >
                      >(state) {
                        if (categoryId) {
                          state = state.withJoin(
                            currentTable: table,
                            currentColumn: table.categoryId,
                            referencedTable: $$CustomFieldsTableReferences
                                ._categoryIdTable(db),
                            referencedColumn: $$CustomFieldsTableReferences
                                ._categoryIdTable(db)
                                .id,
                          ) as T;
                        }

                        return state;
                      },
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (customFieldValuesRefs)
                        await $_getPrefetchedDataByColumns<
                          CustomField,
                          $CustomFieldsTable,
                          CustomFieldValue,
                          $CustomFieldValuesTable
                        >(
                          currentTable: table,
                          referencedTable: $$CustomFieldsTableReferences
                              ._customFieldValuesRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$CustomFieldsTableReferences(
                                db,
                                table,
                                p0,
                              ).customFieldValuesRefs,
                          currentColumn: 'id',
                          referencedColumn: 'field_id',
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$CustomFieldsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $CustomFieldsTable,
      CustomField,
      $$CustomFieldsTableFilterComposer,
      $$CustomFieldsTableOrderingComposer,
      $$CustomFieldsTableAnnotationComposer,
      $$CustomFieldsTableCreateCompanionBuilder,
      $$CustomFieldsTableUpdateCompanionBuilder,
      (CustomField, $$CustomFieldsTableReferences),
      CustomField,
      PrefetchHooks Function({bool categoryId, bool customFieldValuesRefs})
    >;
typedef $$CustomFieldValuesTableCreateCompanionBuilder =
    CustomFieldValuesCompanion Function({
      required String id,
      required String propertyId,
      required String fieldId,
      Value<String> valueText,
      Value<int> rowid,
    });
typedef $$CustomFieldValuesTableUpdateCompanionBuilder =
    CustomFieldValuesCompanion Function({
      Value<String> id,
      Value<String> propertyId,
      Value<String> fieldId,
      Value<String> valueText,
      Value<int> rowid,
    });

final class $$CustomFieldValuesTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $CustomFieldValuesTable,
          CustomFieldValue
        > {
  $$CustomFieldValuesTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $PropertiesTable _propertyIdTable(_$AppDatabase db) => db.properties
      .createAlias('custom_field_values__property_id__properties__id');

  $$PropertiesTableProcessedTableManager get propertyId {
    final $_column = $_itemColumn<String>('property_id')!;

    final manager = $$PropertiesTableTableManager(
      $_db,
      $_db.properties,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_propertyIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $CustomFieldsTable _fieldIdTable(_$AppDatabase db) => db.customFields
      .createAlias('custom_field_values__field_id__custom_fields__id');

  $$CustomFieldsTableProcessedTableManager get fieldId {
    final $_column = $_itemColumn<String>('field_id')!;

    final manager = $$CustomFieldsTableTableManager(
      $_db,
      $_db.customFields,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_fieldIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$CustomFieldValuesTableFilterComposer
    extends Composer<_$AppDatabase, $CustomFieldValuesTable> {
  $$CustomFieldValuesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get valueText => $composableBuilder(
    column: $table.valueText,
    builder: (column) => ColumnFilters(column),
  );

  $$PropertiesTableFilterComposer get propertyId {
    final $$PropertiesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.propertyId,
      referencedTable: $db.properties,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PropertiesTableFilterComposer(
            $db: $db,
            $table: $db.properties,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$CustomFieldsTableFilterComposer get fieldId {
    final $$CustomFieldsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.fieldId,
      referencedTable: $db.customFields,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CustomFieldsTableFilterComposer(
            $db: $db,
            $table: $db.customFields,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$CustomFieldValuesTableOrderingComposer
    extends Composer<_$AppDatabase, $CustomFieldValuesTable> {
  $$CustomFieldValuesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get valueText => $composableBuilder(
    column: $table.valueText,
    builder: (column) => ColumnOrderings(column),
  );

  $$PropertiesTableOrderingComposer get propertyId {
    final $$PropertiesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.propertyId,
      referencedTable: $db.properties,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PropertiesTableOrderingComposer(
            $db: $db,
            $table: $db.properties,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$CustomFieldsTableOrderingComposer get fieldId {
    final $$CustomFieldsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.fieldId,
      referencedTable: $db.customFields,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CustomFieldsTableOrderingComposer(
            $db: $db,
            $table: $db.customFields,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$CustomFieldValuesTableAnnotationComposer
    extends Composer<_$AppDatabase, $CustomFieldValuesTable> {
  $$CustomFieldValuesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get valueText =>
      $composableBuilder(column: $table.valueText, builder: (column) => column);

  $$PropertiesTableAnnotationComposer get propertyId {
    final $$PropertiesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.propertyId,
      referencedTable: $db.properties,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PropertiesTableAnnotationComposer(
            $db: $db,
            $table: $db.properties,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$CustomFieldsTableAnnotationComposer get fieldId {
    final $$CustomFieldsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.fieldId,
      referencedTable: $db.customFields,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CustomFieldsTableAnnotationComposer(
            $db: $db,
            $table: $db.customFields,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$CustomFieldValuesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $CustomFieldValuesTable,
          CustomFieldValue,
          $$CustomFieldValuesTableFilterComposer,
          $$CustomFieldValuesTableOrderingComposer,
          $$CustomFieldValuesTableAnnotationComposer,
          $$CustomFieldValuesTableCreateCompanionBuilder,
          $$CustomFieldValuesTableUpdateCompanionBuilder,
          (CustomFieldValue, $$CustomFieldValuesTableReferences),
          CustomFieldValue,
          PrefetchHooks Function({bool propertyId, bool fieldId})
        > {
  $$CustomFieldValuesTableTableManager(
    _$AppDatabase db,
    $CustomFieldValuesTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$CustomFieldValuesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$CustomFieldValuesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$CustomFieldValuesTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> propertyId = const Value.absent(),
                Value<String> fieldId = const Value.absent(),
                Value<String> valueText = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => CustomFieldValuesCompanion(
                id: id,
                propertyId: propertyId,
                fieldId: fieldId,
                valueText: valueText,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String propertyId,
                required String fieldId,
                Value<String> valueText = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => CustomFieldValuesCompanion.insert(
                id: id,
                propertyId: propertyId,
                fieldId: fieldId,
                valueText: valueText,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$CustomFieldValuesTable, CustomFieldValue>(table),
                  $$CustomFieldValuesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({propertyId = false, fieldId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (propertyId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.propertyId,
                        referencedTable: $$CustomFieldValuesTableReferences
                            ._propertyIdTable(db),
                        referencedColumn: $$CustomFieldValuesTableReferences
                            ._propertyIdTable(db)
                            .id,
                      ) as T;
                    }
                    if (fieldId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.fieldId,
                        referencedTable: $$CustomFieldValuesTableReferences
                            ._fieldIdTable(db),
                        referencedColumn: $$CustomFieldValuesTableReferences
                            ._fieldIdTable(db)
                            .id,
                      ) as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$CustomFieldValuesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $CustomFieldValuesTable,
      CustomFieldValue,
      $$CustomFieldValuesTableFilterComposer,
      $$CustomFieldValuesTableOrderingComposer,
      $$CustomFieldValuesTableAnnotationComposer,
      $$CustomFieldValuesTableCreateCompanionBuilder,
      $$CustomFieldValuesTableUpdateCompanionBuilder,
      (CustomFieldValue, $$CustomFieldValuesTableReferences),
      CustomFieldValue,
      PrefetchHooks Function({bool propertyId, bool fieldId})
    >;
typedef $$PriceHistoryTableCreateCompanionBuilder =
    PriceHistoryCompanion Function({
      required String id,
      required String propertyId,
      required int pricePaise,
      Value<String> statusSnapshot,
      required DateTime recordedAtUtc,
      Value<int> rowid,
    });
typedef $$PriceHistoryTableUpdateCompanionBuilder =
    PriceHistoryCompanion Function({
      Value<String> id,
      Value<String> propertyId,
      Value<int> pricePaise,
      Value<String> statusSnapshot,
      Value<DateTime> recordedAtUtc,
      Value<int> rowid,
    });

final class $$PriceHistoryTableReferences
    extends
        BaseReferences<_$AppDatabase, $PriceHistoryTable, PriceHistoryData> {
  $$PriceHistoryTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $PropertiesTable _propertyIdTable(_$AppDatabase db) =>
      db.properties.createAlias('price_history__property_id__properties__id');

  $$PropertiesTableProcessedTableManager get propertyId {
    final $_column = $_itemColumn<String>('property_id')!;

    final manager = $$PropertiesTableTableManager(
      $_db,
      $_db.properties,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_propertyIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$PriceHistoryTableFilterComposer
    extends Composer<_$AppDatabase, $PriceHistoryTable> {
  $$PriceHistoryTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get pricePaise => $composableBuilder(
    column: $table.pricePaise,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get statusSnapshot => $composableBuilder(
    column: $table.statusSnapshot,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get recordedAtUtc => $composableBuilder(
    column: $table.recordedAtUtc,
    builder: (column) => ColumnFilters(column),
  );

  $$PropertiesTableFilterComposer get propertyId {
    final $$PropertiesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.propertyId,
      referencedTable: $db.properties,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PropertiesTableFilterComposer(
            $db: $db,
            $table: $db.properties,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$PriceHistoryTableOrderingComposer
    extends Composer<_$AppDatabase, $PriceHistoryTable> {
  $$PriceHistoryTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get pricePaise => $composableBuilder(
    column: $table.pricePaise,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get statusSnapshot => $composableBuilder(
    column: $table.statusSnapshot,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get recordedAtUtc => $composableBuilder(
    column: $table.recordedAtUtc,
    builder: (column) => ColumnOrderings(column),
  );

  $$PropertiesTableOrderingComposer get propertyId {
    final $$PropertiesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.propertyId,
      referencedTable: $db.properties,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PropertiesTableOrderingComposer(
            $db: $db,
            $table: $db.properties,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$PriceHistoryTableAnnotationComposer
    extends Composer<_$AppDatabase, $PriceHistoryTable> {
  $$PriceHistoryTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get pricePaise => $composableBuilder(
    column: $table.pricePaise,
    builder: (column) => column,
  );

  GeneratedColumn<String> get statusSnapshot => $composableBuilder(
    column: $table.statusSnapshot,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get recordedAtUtc => $composableBuilder(
    column: $table.recordedAtUtc,
    builder: (column) => column,
  );

  $$PropertiesTableAnnotationComposer get propertyId {
    final $$PropertiesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.propertyId,
      referencedTable: $db.properties,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PropertiesTableAnnotationComposer(
            $db: $db,
            $table: $db.properties,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$PriceHistoryTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $PriceHistoryTable,
          PriceHistoryData,
          $$PriceHistoryTableFilterComposer,
          $$PriceHistoryTableOrderingComposer,
          $$PriceHistoryTableAnnotationComposer,
          $$PriceHistoryTableCreateCompanionBuilder,
          $$PriceHistoryTableUpdateCompanionBuilder,
          (PriceHistoryData, $$PriceHistoryTableReferences),
          PriceHistoryData,
          PrefetchHooks Function({bool propertyId})
        > {
  $$PriceHistoryTableTableManager(_$AppDatabase db, $PriceHistoryTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$PriceHistoryTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$PriceHistoryTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$PriceHistoryTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> propertyId = const Value.absent(),
                Value<int> pricePaise = const Value.absent(),
                Value<String> statusSnapshot = const Value.absent(),
                Value<DateTime> recordedAtUtc = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => PriceHistoryCompanion(
                id: id,
                propertyId: propertyId,
                pricePaise: pricePaise,
                statusSnapshot: statusSnapshot,
                recordedAtUtc: recordedAtUtc,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String propertyId,
                required int pricePaise,
                Value<String> statusSnapshot = const Value.absent(),
                required DateTime recordedAtUtc,
                Value<int> rowid = const Value.absent(),
              }) => PriceHistoryCompanion.insert(
                id: id,
                propertyId: propertyId,
                pricePaise: pricePaise,
                statusSnapshot: statusSnapshot,
                recordedAtUtc: recordedAtUtc,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$PriceHistoryTable, PriceHistoryData>(table),
                  $$PriceHistoryTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({propertyId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (propertyId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.propertyId,
                        referencedTable: $$PriceHistoryTableReferences
                            ._propertyIdTable(db),
                        referencedColumn: $$PriceHistoryTableReferences
                            ._propertyIdTable(db)
                            .id,
                      ) as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$PriceHistoryTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $PriceHistoryTable,
      PriceHistoryData,
      $$PriceHistoryTableFilterComposer,
      $$PriceHistoryTableOrderingComposer,
      $$PriceHistoryTableAnnotationComposer,
      $$PriceHistoryTableCreateCompanionBuilder,
      $$PriceHistoryTableUpdateCompanionBuilder,
      (PriceHistoryData, $$PriceHistoryTableReferences),
      PriceHistoryData,
      PrefetchHooks Function({bool propertyId})
    >;
typedef $$PropertyNotesTableCreateCompanionBuilder =
    PropertyNotesCompanion Function({
      required String id,
      required String propertyId,
      Value<String> noteText,
      Value<bool> isPrivate,
      required DateTime createdAtUtc,
      required DateTime updatedAtUtc,
      Value<int> rowid,
    });
typedef $$PropertyNotesTableUpdateCompanionBuilder =
    PropertyNotesCompanion Function({
      Value<String> id,
      Value<String> propertyId,
      Value<String> noteText,
      Value<bool> isPrivate,
      Value<DateTime> createdAtUtc,
      Value<DateTime> updatedAtUtc,
      Value<int> rowid,
    });

final class $$PropertyNotesTableReferences
    extends BaseReferences<_$AppDatabase, $PropertyNotesTable, PropertyNote> {
  $$PropertyNotesTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $PropertiesTable _propertyIdTable(_$AppDatabase db) =>
      db.properties.createAlias('property_notes__property_id__properties__id');

  $$PropertiesTableProcessedTableManager get propertyId {
    final $_column = $_itemColumn<String>('property_id')!;

    final manager = $$PropertiesTableTableManager(
      $_db,
      $_db.properties,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_propertyIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$PropertyNotesTableFilterComposer
    extends Composer<_$AppDatabase, $PropertyNotesTable> {
  $$PropertyNotesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get noteText => $composableBuilder(
    column: $table.noteText,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isPrivate => $composableBuilder(
    column: $table.isPrivate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAtUtc => $composableBuilder(
    column: $table.createdAtUtc,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAtUtc => $composableBuilder(
    column: $table.updatedAtUtc,
    builder: (column) => ColumnFilters(column),
  );

  $$PropertiesTableFilterComposer get propertyId {
    final $$PropertiesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.propertyId,
      referencedTable: $db.properties,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PropertiesTableFilterComposer(
            $db: $db,
            $table: $db.properties,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$PropertyNotesTableOrderingComposer
    extends Composer<_$AppDatabase, $PropertyNotesTable> {
  $$PropertyNotesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get noteText => $composableBuilder(
    column: $table.noteText,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isPrivate => $composableBuilder(
    column: $table.isPrivate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAtUtc => $composableBuilder(
    column: $table.createdAtUtc,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAtUtc => $composableBuilder(
    column: $table.updatedAtUtc,
    builder: (column) => ColumnOrderings(column),
  );

  $$PropertiesTableOrderingComposer get propertyId {
    final $$PropertiesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.propertyId,
      referencedTable: $db.properties,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PropertiesTableOrderingComposer(
            $db: $db,
            $table: $db.properties,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$PropertyNotesTableAnnotationComposer
    extends Composer<_$AppDatabase, $PropertyNotesTable> {
  $$PropertyNotesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get noteText =>
      $composableBuilder(column: $table.noteText, builder: (column) => column);

  GeneratedColumn<bool> get isPrivate =>
      $composableBuilder(column: $table.isPrivate, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAtUtc => $composableBuilder(
    column: $table.createdAtUtc,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get updatedAtUtc => $composableBuilder(
    column: $table.updatedAtUtc,
    builder: (column) => column,
  );

  $$PropertiesTableAnnotationComposer get propertyId {
    final $$PropertiesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.propertyId,
      referencedTable: $db.properties,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PropertiesTableAnnotationComposer(
            $db: $db,
            $table: $db.properties,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$PropertyNotesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $PropertyNotesTable,
          PropertyNote,
          $$PropertyNotesTableFilterComposer,
          $$PropertyNotesTableOrderingComposer,
          $$PropertyNotesTableAnnotationComposer,
          $$PropertyNotesTableCreateCompanionBuilder,
          $$PropertyNotesTableUpdateCompanionBuilder,
          (PropertyNote, $$PropertyNotesTableReferences),
          PropertyNote,
          PrefetchHooks Function({bool propertyId})
        > {
  $$PropertyNotesTableTableManager(_$AppDatabase db, $PropertyNotesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$PropertyNotesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$PropertyNotesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$PropertyNotesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> propertyId = const Value.absent(),
                Value<String> noteText = const Value.absent(),
                Value<bool> isPrivate = const Value.absent(),
                Value<DateTime> createdAtUtc = const Value.absent(),
                Value<DateTime> updatedAtUtc = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => PropertyNotesCompanion(
                id: id,
                propertyId: propertyId,
                noteText: noteText,
                isPrivate: isPrivate,
                createdAtUtc: createdAtUtc,
                updatedAtUtc: updatedAtUtc,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String propertyId,
                Value<String> noteText = const Value.absent(),
                Value<bool> isPrivate = const Value.absent(),
                required DateTime createdAtUtc,
                required DateTime updatedAtUtc,
                Value<int> rowid = const Value.absent(),
              }) => PropertyNotesCompanion.insert(
                id: id,
                propertyId: propertyId,
                noteText: noteText,
                isPrivate: isPrivate,
                createdAtUtc: createdAtUtc,
                updatedAtUtc: updatedAtUtc,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$PropertyNotesTable, PropertyNote>(table),
                  $$PropertyNotesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({propertyId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (propertyId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.propertyId,
                        referencedTable: $$PropertyNotesTableReferences
                            ._propertyIdTable(db),
                        referencedColumn: $$PropertyNotesTableReferences
                            ._propertyIdTable(db)
                            .id,
                      ) as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$PropertyNotesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $PropertyNotesTable,
      PropertyNote,
      $$PropertyNotesTableFilterComposer,
      $$PropertyNotesTableOrderingComposer,
      $$PropertyNotesTableAnnotationComposer,
      $$PropertyNotesTableCreateCompanionBuilder,
      $$PropertyNotesTableUpdateCompanionBuilder,
      (PropertyNote, $$PropertyNotesTableReferences),
      PropertyNote,
      PrefetchHooks Function({bool propertyId})
    >;
typedef $$CustomersTableCreateCompanionBuilder = CustomersCompanion Function({
  required String id,
  required String name,
  Value<String> phone,
  Value<String> email,
  Value<String> place,
  Value<String> district,
  Value<String> lookFor,
  Value<String> notes,
  Value<String> lastContactLabel,
  required DateTime createdAtUtc,
  required DateTime updatedAtUtc,
  Value<int> rowid,
});
typedef $$CustomersTableUpdateCompanionBuilder = CustomersCompanion Function({
  Value<String> id,
  Value<String> name,
  Value<String> phone,
  Value<String> email,
  Value<String> place,
  Value<String> district,
  Value<String> lookFor,
  Value<String> notes,
  Value<String> lastContactLabel,
  Value<DateTime> createdAtUtc,
  Value<DateTime> updatedAtUtc,
  Value<int> rowid,
});

final class $$CustomersTableReferences
    extends BaseReferences<_$AppDatabase, $CustomersTable, Customer> {
  $$CustomersTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<
    $CustomerRequirementsTable,
    List<CustomerRequirement>
  >
  _customerRequirementsRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.customerRequirements,
        aliasName: 'customers__id__customer_requirements__customer_id',
      );

  $$CustomerRequirementsTableProcessedTableManager
  get customerRequirementsRefs {
    final manager = $$CustomerRequirementsTableTableManager(
      $_db,
      $_db.customerRequirements,
    ).filter((f) => f.customerId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _customerRequirementsRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<
    $CustomerPropertyLinksTable,
    List<CustomerPropertyLink>
  >
  _customerPropertyLinksRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.customerPropertyLinks,
        aliasName: 'customers__id__customer_property_links__customer_id',
      );

  $$CustomerPropertyLinksTableProcessedTableManager
  get customerPropertyLinksRefs {
    final manager = $$CustomerPropertyLinksTableTableManager(
      $_db,
      $_db.customerPropertyLinks,
    ).filter((f) => f.customerId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _customerPropertyLinksRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$PropertyVisitsTable, List<PropertyVisit>>
  _propertyVisitsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.propertyVisits,
    aliasName: 'customers__id__property_visits__customer_id',
  );

  $$PropertyVisitsTableProcessedTableManager get propertyVisitsRefs {
    final manager = $$PropertyVisitsTableTableManager(
      $_db,
      $_db.propertyVisits,
    ).filter((f) => f.customerId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_propertyVisitsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$RemindersTable, List<Reminder>>
  _remindersRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.reminders,
    aliasName: 'customers__id__reminders__customer_id',
  );

  $$RemindersTableProcessedTableManager get remindersRefs {
    final manager = $$RemindersTableTableManager(
      $_db,
      $_db.reminders,
    ).filter((f) => f.customerId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_remindersRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$CustomersTableFilterComposer
    extends Composer<_$AppDatabase, $CustomersTable> {
  $$CustomersTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get phone => $composableBuilder(
    column: $table.phone,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get email => $composableBuilder(
    column: $table.email,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get place => $composableBuilder(
    column: $table.place,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get district => $composableBuilder(
    column: $table.district,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get lookFor => $composableBuilder(
    column: $table.lookFor,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get lastContactLabel => $composableBuilder(
    column: $table.lastContactLabel,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAtUtc => $composableBuilder(
    column: $table.createdAtUtc,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAtUtc => $composableBuilder(
    column: $table.updatedAtUtc,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> customerRequirementsRefs(
    Expression<bool> Function($$CustomerRequirementsTableFilterComposer f) f,
  ) {
    final $$CustomerRequirementsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.customerRequirements,
      getReferencedColumn: (t) => t.customerId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CustomerRequirementsTableFilterComposer(
            $db: $db,
            $table: $db.customerRequirements,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> customerPropertyLinksRefs(
    Expression<bool> Function($$CustomerPropertyLinksTableFilterComposer f) f,
  ) {
    final $$CustomerPropertyLinksTableFilterComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.customerPropertyLinks,
          getReferencedColumn: (t) => t.customerId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$CustomerPropertyLinksTableFilterComposer(
                $db: $db,
                $table: $db.customerPropertyLinks,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }

  Expression<bool> propertyVisitsRefs(
    Expression<bool> Function($$PropertyVisitsTableFilterComposer f) f,
  ) {
    final $$PropertyVisitsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.propertyVisits,
      getReferencedColumn: (t) => t.customerId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PropertyVisitsTableFilterComposer(
            $db: $db,
            $table: $db.propertyVisits,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> remindersRefs(
    Expression<bool> Function($$RemindersTableFilterComposer f) f,
  ) {
    final $$RemindersTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.reminders,
      getReferencedColumn: (t) => t.customerId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$RemindersTableFilterComposer(
            $db: $db,
            $table: $db.reminders,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$CustomersTableOrderingComposer
    extends Composer<_$AppDatabase, $CustomersTable> {
  $$CustomersTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get phone => $composableBuilder(
    column: $table.phone,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get email => $composableBuilder(
    column: $table.email,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get place => $composableBuilder(
    column: $table.place,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get district => $composableBuilder(
    column: $table.district,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get lookFor => $composableBuilder(
    column: $table.lookFor,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get lastContactLabel => $composableBuilder(
    column: $table.lastContactLabel,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAtUtc => $composableBuilder(
    column: $table.createdAtUtc,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAtUtc => $composableBuilder(
    column: $table.updatedAtUtc,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$CustomersTableAnnotationComposer
    extends Composer<_$AppDatabase, $CustomersTable> {
  $$CustomersTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get phone =>
      $composableBuilder(column: $table.phone, builder: (column) => column);

  GeneratedColumn<String> get email =>
      $composableBuilder(column: $table.email, builder: (column) => column);

  GeneratedColumn<String> get place =>
      $composableBuilder(column: $table.place, builder: (column) => column);

  GeneratedColumn<String> get district =>
      $composableBuilder(column: $table.district, builder: (column) => column);

  GeneratedColumn<String> get lookFor =>
      $composableBuilder(column: $table.lookFor, builder: (column) => column);

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);

  GeneratedColumn<String> get lastContactLabel => $composableBuilder(
    column: $table.lastContactLabel,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get createdAtUtc => $composableBuilder(
    column: $table.createdAtUtc,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get updatedAtUtc => $composableBuilder(
    column: $table.updatedAtUtc,
    builder: (column) => column,
  );

  Expression<T> customerRequirementsRefs<T extends Object>(
    Expression<T> Function($$CustomerRequirementsTableAnnotationComposer a) f,
  ) {
    final $$CustomerRequirementsTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.customerRequirements,
          getReferencedColumn: (t) => t.customerId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$CustomerRequirementsTableAnnotationComposer(
                $db: $db,
                $table: $db.customerRequirements,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }

  Expression<T> customerPropertyLinksRefs<T extends Object>(
    Expression<T> Function($$CustomerPropertyLinksTableAnnotationComposer a) f,
  ) {
    final $$CustomerPropertyLinksTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.customerPropertyLinks,
          getReferencedColumn: (t) => t.customerId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$CustomerPropertyLinksTableAnnotationComposer(
                $db: $db,
                $table: $db.customerPropertyLinks,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }

  Expression<T> propertyVisitsRefs<T extends Object>(
    Expression<T> Function($$PropertyVisitsTableAnnotationComposer a) f,
  ) {
    final $$PropertyVisitsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.propertyVisits,
      getReferencedColumn: (t) => t.customerId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PropertyVisitsTableAnnotationComposer(
            $db: $db,
            $table: $db.propertyVisits,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> remindersRefs<T extends Object>(
    Expression<T> Function($$RemindersTableAnnotationComposer a) f,
  ) {
    final $$RemindersTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.reminders,
      getReferencedColumn: (t) => t.customerId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$RemindersTableAnnotationComposer(
            $db: $db,
            $table: $db.reminders,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$CustomersTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $CustomersTable,
          Customer,
          $$CustomersTableFilterComposer,
          $$CustomersTableOrderingComposer,
          $$CustomersTableAnnotationComposer,
          $$CustomersTableCreateCompanionBuilder,
          $$CustomersTableUpdateCompanionBuilder,
          (Customer, $$CustomersTableReferences),
          Customer,
          PrefetchHooks Function({
            bool customerRequirementsRefs,
            bool customerPropertyLinksRefs,
            bool propertyVisitsRefs,
            bool remindersRefs,
          })
        > {
  $$CustomersTableTableManager(_$AppDatabase db, $CustomersTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$CustomersTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$CustomersTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$CustomersTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String> phone = const Value.absent(),
                Value<String> email = const Value.absent(),
                Value<String> place = const Value.absent(),
                Value<String> district = const Value.absent(),
                Value<String> lookFor = const Value.absent(),
                Value<String> notes = const Value.absent(),
                Value<String> lastContactLabel = const Value.absent(),
                Value<DateTime> createdAtUtc = const Value.absent(),
                Value<DateTime> updatedAtUtc = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => CustomersCompanion(
                id: id,
                name: name,
                phone: phone,
                email: email,
                place: place,
                district: district,
                lookFor: lookFor,
                notes: notes,
                lastContactLabel: lastContactLabel,
                createdAtUtc: createdAtUtc,
                updatedAtUtc: updatedAtUtc,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String name,
                Value<String> phone = const Value.absent(),
                Value<String> email = const Value.absent(),
                Value<String> place = const Value.absent(),
                Value<String> district = const Value.absent(),
                Value<String> lookFor = const Value.absent(),
                Value<String> notes = const Value.absent(),
                Value<String> lastContactLabel = const Value.absent(),
                required DateTime createdAtUtc,
                required DateTime updatedAtUtc,
                Value<int> rowid = const Value.absent(),
              }) => CustomersCompanion.insert(
                id: id,
                name: name,
                phone: phone,
                email: email,
                place: place,
                district: district,
                lookFor: lookFor,
                notes: notes,
                lastContactLabel: lastContactLabel,
                createdAtUtc: createdAtUtc,
                updatedAtUtc: updatedAtUtc,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$CustomersTable, Customer>(table),
                  $$CustomersTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                customerRequirementsRefs = false,
                customerPropertyLinksRefs = false,
                propertyVisitsRefs = false,
                remindersRefs = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (customerRequirementsRefs) db.customerRequirements,
                    if (customerPropertyLinksRefs) db.customerPropertyLinks,
                    if (propertyVisitsRefs) db.propertyVisits,
                    if (remindersRefs) db.reminders,
                  ],
                  addJoins: null,
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (customerRequirementsRefs)
                        await $_getPrefetchedDataByColumns<
                          Customer,
                          $CustomersTable,
                          CustomerRequirement,
                          $CustomerRequirementsTable
                        >(
                          currentTable: table,
                          referencedTable: $$CustomersTableReferences
                              ._customerRequirementsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$CustomersTableReferences(
                                db,
                                table,
                                p0,
                              ).customerRequirementsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'customer_id',
                          typedResults: items,
                        ),
                      if (customerPropertyLinksRefs)
                        await $_getPrefetchedDataByColumns<
                          Customer,
                          $CustomersTable,
                          CustomerPropertyLink,
                          $CustomerPropertyLinksTable
                        >(
                          currentTable: table,
                          referencedTable: $$CustomersTableReferences
                              ._customerPropertyLinksRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$CustomersTableReferences(
                                db,
                                table,
                                p0,
                              ).customerPropertyLinksRefs,
                          currentColumn: 'id',
                          referencedColumn: 'customer_id',
                          typedResults: items,
                        ),
                      if (propertyVisitsRefs)
                        await $_getPrefetchedDataByColumns<
                          Customer,
                          $CustomersTable,
                          PropertyVisit,
                          $PropertyVisitsTable
                        >(
                          currentTable: table,
                          referencedTable: $$CustomersTableReferences
                              ._propertyVisitsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$CustomersTableReferences(
                                db,
                                table,
                                p0,
                              ).propertyVisitsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'customer_id',
                          typedResults: items,
                        ),
                      if (remindersRefs)
                        await $_getPrefetchedDataByColumns<
                          Customer,
                          $CustomersTable,
                          Reminder,
                          $RemindersTable
                        >(
                          currentTable: table,
                          referencedTable: $$CustomersTableReferences
                              ._remindersRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$CustomersTableReferences(
                                db,
                                table,
                                p0,
                              ).remindersRefs,
                          currentColumn: 'id',
                          referencedColumn: 'customer_id',
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$CustomersTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $CustomersTable,
      Customer,
      $$CustomersTableFilterComposer,
      $$CustomersTableOrderingComposer,
      $$CustomersTableAnnotationComposer,
      $$CustomersTableCreateCompanionBuilder,
      $$CustomersTableUpdateCompanionBuilder,
      (Customer, $$CustomersTableReferences),
      Customer,
      PrefetchHooks Function({
        bool customerRequirementsRefs,
        bool customerPropertyLinksRefs,
        bool propertyVisitsRefs,
        bool remindersRefs,
      })
    >;
typedef $$CustomerRequirementsTableCreateCompanionBuilder =
    CustomerRequirementsCompanion Function({
      required String id,
      required String customerId,
      Value<String> preferredCategory,
      Value<int> minBudgetPaise,
      Value<int> maxBudgetPaise,
      Value<String> preferredVillagesJson,
      Value<int> minAreaSqFtX100,
      Value<int> maxAreaSqFtX100,
      Value<String?> preferredFacing,
      Value<bool> bankLoanRequired,
      Value<String> additionalRequirements,
      Value<int> rowid,
    });
typedef $$CustomerRequirementsTableUpdateCompanionBuilder =
    CustomerRequirementsCompanion Function({
      Value<String> id,
      Value<String> customerId,
      Value<String> preferredCategory,
      Value<int> minBudgetPaise,
      Value<int> maxBudgetPaise,
      Value<String> preferredVillagesJson,
      Value<int> minAreaSqFtX100,
      Value<int> maxAreaSqFtX100,
      Value<String?> preferredFacing,
      Value<bool> bankLoanRequired,
      Value<String> additionalRequirements,
      Value<int> rowid,
    });

final class $$CustomerRequirementsTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $CustomerRequirementsTable,
          CustomerRequirement
        > {
  $$CustomerRequirementsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $CustomersTable _customerIdTable(_$AppDatabase db) => db.customers
      .createAlias('customer_requirements__customer_id__customers__id');

  $$CustomersTableProcessedTableManager get customerId {
    final $_column = $_itemColumn<String>('customer_id')!;

    final manager = $$CustomersTableTableManager(
      $_db,
      $_db.customers,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_customerIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$CustomerRequirementsTableFilterComposer
    extends Composer<_$AppDatabase, $CustomerRequirementsTable> {
  $$CustomerRequirementsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get preferredCategory => $composableBuilder(
    column: $table.preferredCategory,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get minBudgetPaise => $composableBuilder(
    column: $table.minBudgetPaise,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get maxBudgetPaise => $composableBuilder(
    column: $table.maxBudgetPaise,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get preferredVillagesJson => $composableBuilder(
    column: $table.preferredVillagesJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get minAreaSqFtX100 => $composableBuilder(
    column: $table.minAreaSqFtX100,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get maxAreaSqFtX100 => $composableBuilder(
    column: $table.maxAreaSqFtX100,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get preferredFacing => $composableBuilder(
    column: $table.preferredFacing,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get bankLoanRequired => $composableBuilder(
    column: $table.bankLoanRequired,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get additionalRequirements => $composableBuilder(
    column: $table.additionalRequirements,
    builder: (column) => ColumnFilters(column),
  );

  $$CustomersTableFilterComposer get customerId {
    final $$CustomersTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.customerId,
      referencedTable: $db.customers,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CustomersTableFilterComposer(
            $db: $db,
            $table: $db.customers,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$CustomerRequirementsTableOrderingComposer
    extends Composer<_$AppDatabase, $CustomerRequirementsTable> {
  $$CustomerRequirementsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get preferredCategory => $composableBuilder(
    column: $table.preferredCategory,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get minBudgetPaise => $composableBuilder(
    column: $table.minBudgetPaise,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get maxBudgetPaise => $composableBuilder(
    column: $table.maxBudgetPaise,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get preferredVillagesJson => $composableBuilder(
    column: $table.preferredVillagesJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get minAreaSqFtX100 => $composableBuilder(
    column: $table.minAreaSqFtX100,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get maxAreaSqFtX100 => $composableBuilder(
    column: $table.maxAreaSqFtX100,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get preferredFacing => $composableBuilder(
    column: $table.preferredFacing,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get bankLoanRequired => $composableBuilder(
    column: $table.bankLoanRequired,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get additionalRequirements => $composableBuilder(
    column: $table.additionalRequirements,
    builder: (column) => ColumnOrderings(column),
  );

  $$CustomersTableOrderingComposer get customerId {
    final $$CustomersTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.customerId,
      referencedTable: $db.customers,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CustomersTableOrderingComposer(
            $db: $db,
            $table: $db.customers,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$CustomerRequirementsTableAnnotationComposer
    extends Composer<_$AppDatabase, $CustomerRequirementsTable> {
  $$CustomerRequirementsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get preferredCategory => $composableBuilder(
    column: $table.preferredCategory,
    builder: (column) => column,
  );

  GeneratedColumn<int> get minBudgetPaise => $composableBuilder(
    column: $table.minBudgetPaise,
    builder: (column) => column,
  );

  GeneratedColumn<int> get maxBudgetPaise => $composableBuilder(
    column: $table.maxBudgetPaise,
    builder: (column) => column,
  );

  GeneratedColumn<String> get preferredVillagesJson => $composableBuilder(
    column: $table.preferredVillagesJson,
    builder: (column) => column,
  );

  GeneratedColumn<int> get minAreaSqFtX100 => $composableBuilder(
    column: $table.minAreaSqFtX100,
    builder: (column) => column,
  );

  GeneratedColumn<int> get maxAreaSqFtX100 => $composableBuilder(
    column: $table.maxAreaSqFtX100,
    builder: (column) => column,
  );

  GeneratedColumn<String> get preferredFacing => $composableBuilder(
    column: $table.preferredFacing,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get bankLoanRequired => $composableBuilder(
    column: $table.bankLoanRequired,
    builder: (column) => column,
  );

  GeneratedColumn<String> get additionalRequirements => $composableBuilder(
    column: $table.additionalRequirements,
    builder: (column) => column,
  );

  $$CustomersTableAnnotationComposer get customerId {
    final $$CustomersTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.customerId,
      referencedTable: $db.customers,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CustomersTableAnnotationComposer(
            $db: $db,
            $table: $db.customers,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$CustomerRequirementsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $CustomerRequirementsTable,
          CustomerRequirement,
          $$CustomerRequirementsTableFilterComposer,
          $$CustomerRequirementsTableOrderingComposer,
          $$CustomerRequirementsTableAnnotationComposer,
          $$CustomerRequirementsTableCreateCompanionBuilder,
          $$CustomerRequirementsTableUpdateCompanionBuilder,
          (CustomerRequirement, $$CustomerRequirementsTableReferences),
          CustomerRequirement,
          PrefetchHooks Function({bool customerId})
        > {
  $$CustomerRequirementsTableTableManager(
    _$AppDatabase db,
    $CustomerRequirementsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$CustomerRequirementsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$CustomerRequirementsTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$CustomerRequirementsTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> customerId = const Value.absent(),
                Value<String> preferredCategory = const Value.absent(),
                Value<int> minBudgetPaise = const Value.absent(),
                Value<int> maxBudgetPaise = const Value.absent(),
                Value<String> preferredVillagesJson = const Value.absent(),
                Value<int> minAreaSqFtX100 = const Value.absent(),
                Value<int> maxAreaSqFtX100 = const Value.absent(),
                Value<String?> preferredFacing = const Value.absent(),
                Value<bool> bankLoanRequired = const Value.absent(),
                Value<String> additionalRequirements = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => CustomerRequirementsCompanion(
                id: id,
                customerId: customerId,
                preferredCategory: preferredCategory,
                minBudgetPaise: minBudgetPaise,
                maxBudgetPaise: maxBudgetPaise,
                preferredVillagesJson: preferredVillagesJson,
                minAreaSqFtX100: minAreaSqFtX100,
                maxAreaSqFtX100: maxAreaSqFtX100,
                preferredFacing: preferredFacing,
                bankLoanRequired: bankLoanRequired,
                additionalRequirements: additionalRequirements,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String customerId,
                Value<String> preferredCategory = const Value.absent(),
                Value<int> minBudgetPaise = const Value.absent(),
                Value<int> maxBudgetPaise = const Value.absent(),
                Value<String> preferredVillagesJson = const Value.absent(),
                Value<int> minAreaSqFtX100 = const Value.absent(),
                Value<int> maxAreaSqFtX100 = const Value.absent(),
                Value<String?> preferredFacing = const Value.absent(),
                Value<bool> bankLoanRequired = const Value.absent(),
                Value<String> additionalRequirements = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => CustomerRequirementsCompanion.insert(
                id: id,
                customerId: customerId,
                preferredCategory: preferredCategory,
                minBudgetPaise: minBudgetPaise,
                maxBudgetPaise: maxBudgetPaise,
                preferredVillagesJson: preferredVillagesJson,
                minAreaSqFtX100: minAreaSqFtX100,
                maxAreaSqFtX100: maxAreaSqFtX100,
                preferredFacing: preferredFacing,
                bankLoanRequired: bankLoanRequired,
                additionalRequirements: additionalRequirements,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$CustomerRequirementsTable, CustomerRequirement>(
                    table,
                  ),
                  $$CustomerRequirementsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({customerId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (customerId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.customerId,
                        referencedTable: $$CustomerRequirementsTableReferences
                            ._customerIdTable(db),
                        referencedColumn: $$CustomerRequirementsTableReferences
                            ._customerIdTable(db)
                            .id,
                      ) as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$CustomerRequirementsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $CustomerRequirementsTable,
      CustomerRequirement,
      $$CustomerRequirementsTableFilterComposer,
      $$CustomerRequirementsTableOrderingComposer,
      $$CustomerRequirementsTableAnnotationComposer,
      $$CustomerRequirementsTableCreateCompanionBuilder,
      $$CustomerRequirementsTableUpdateCompanionBuilder,
      (CustomerRequirement, $$CustomerRequirementsTableReferences),
      CustomerRequirement,
      PrefetchHooks Function({bool customerId})
    >;
typedef $$CustomerPropertyLinksTableCreateCompanionBuilder =
    CustomerPropertyLinksCompanion Function({
      required String id,
      required String customerId,
      required String propertyId,
      Value<String> interest,
      required DateTime updatedAtUtc,
      Value<int> rowid,
    });
typedef $$CustomerPropertyLinksTableUpdateCompanionBuilder =
    CustomerPropertyLinksCompanion Function({
      Value<String> id,
      Value<String> customerId,
      Value<String> propertyId,
      Value<String> interest,
      Value<DateTime> updatedAtUtc,
      Value<int> rowid,
    });

final class $$CustomerPropertyLinksTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $CustomerPropertyLinksTable,
          CustomerPropertyLink
        > {
  $$CustomerPropertyLinksTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $CustomersTable _customerIdTable(_$AppDatabase db) => db.customers
      .createAlias('customer_property_links__customer_id__customers__id');

  $$CustomersTableProcessedTableManager get customerId {
    final $_column = $_itemColumn<String>('customer_id')!;

    final manager = $$CustomersTableTableManager(
      $_db,
      $_db.customers,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_customerIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $PropertiesTable _propertyIdTable(_$AppDatabase db) => db.properties
      .createAlias('customer_property_links__property_id__properties__id');

  $$PropertiesTableProcessedTableManager get propertyId {
    final $_column = $_itemColumn<String>('property_id')!;

    final manager = $$PropertiesTableTableManager(
      $_db,
      $_db.properties,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_propertyIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$CustomerPropertyLinksTableFilterComposer
    extends Composer<_$AppDatabase, $CustomerPropertyLinksTable> {
  $$CustomerPropertyLinksTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get interest => $composableBuilder(
    column: $table.interest,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAtUtc => $composableBuilder(
    column: $table.updatedAtUtc,
    builder: (column) => ColumnFilters(column),
  );

  $$CustomersTableFilterComposer get customerId {
    final $$CustomersTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.customerId,
      referencedTable: $db.customers,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CustomersTableFilterComposer(
            $db: $db,
            $table: $db.customers,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$PropertiesTableFilterComposer get propertyId {
    final $$PropertiesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.propertyId,
      referencedTable: $db.properties,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PropertiesTableFilterComposer(
            $db: $db,
            $table: $db.properties,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$CustomerPropertyLinksTableOrderingComposer
    extends Composer<_$AppDatabase, $CustomerPropertyLinksTable> {
  $$CustomerPropertyLinksTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get interest => $composableBuilder(
    column: $table.interest,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAtUtc => $composableBuilder(
    column: $table.updatedAtUtc,
    builder: (column) => ColumnOrderings(column),
  );

  $$CustomersTableOrderingComposer get customerId {
    final $$CustomersTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.customerId,
      referencedTable: $db.customers,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CustomersTableOrderingComposer(
            $db: $db,
            $table: $db.customers,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$PropertiesTableOrderingComposer get propertyId {
    final $$PropertiesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.propertyId,
      referencedTable: $db.properties,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PropertiesTableOrderingComposer(
            $db: $db,
            $table: $db.properties,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$CustomerPropertyLinksTableAnnotationComposer
    extends Composer<_$AppDatabase, $CustomerPropertyLinksTable> {
  $$CustomerPropertyLinksTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get interest =>
      $composableBuilder(column: $table.interest, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAtUtc => $composableBuilder(
    column: $table.updatedAtUtc,
    builder: (column) => column,
  );

  $$CustomersTableAnnotationComposer get customerId {
    final $$CustomersTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.customerId,
      referencedTable: $db.customers,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CustomersTableAnnotationComposer(
            $db: $db,
            $table: $db.customers,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$PropertiesTableAnnotationComposer get propertyId {
    final $$PropertiesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.propertyId,
      referencedTable: $db.properties,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PropertiesTableAnnotationComposer(
            $db: $db,
            $table: $db.properties,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$CustomerPropertyLinksTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $CustomerPropertyLinksTable,
          CustomerPropertyLink,
          $$CustomerPropertyLinksTableFilterComposer,
          $$CustomerPropertyLinksTableOrderingComposer,
          $$CustomerPropertyLinksTableAnnotationComposer,
          $$CustomerPropertyLinksTableCreateCompanionBuilder,
          $$CustomerPropertyLinksTableUpdateCompanionBuilder,
          (CustomerPropertyLink, $$CustomerPropertyLinksTableReferences),
          CustomerPropertyLink,
          PrefetchHooks Function({bool customerId, bool propertyId})
        > {
  $$CustomerPropertyLinksTableTableManager(
    _$AppDatabase db,
    $CustomerPropertyLinksTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$CustomerPropertyLinksTableFilterComposer(
                $db: db,
                $table: table,
              ),
          createOrderingComposer: () =>
              $$CustomerPropertyLinksTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$CustomerPropertyLinksTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> customerId = const Value.absent(),
                Value<String> propertyId = const Value.absent(),
                Value<String> interest = const Value.absent(),
                Value<DateTime> updatedAtUtc = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => CustomerPropertyLinksCompanion(
                id: id,
                customerId: customerId,
                propertyId: propertyId,
                interest: interest,
                updatedAtUtc: updatedAtUtc,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String customerId,
                required String propertyId,
                Value<String> interest = const Value.absent(),
                required DateTime updatedAtUtc,
                Value<int> rowid = const Value.absent(),
              }) => CustomerPropertyLinksCompanion.insert(
                id: id,
                customerId: customerId,
                propertyId: propertyId,
                interest: interest,
                updatedAtUtc: updatedAtUtc,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<
                    $CustomerPropertyLinksTable,
                    CustomerPropertyLink
                  >(table),
                  $$CustomerPropertyLinksTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({customerId = false, propertyId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (customerId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.customerId,
                        referencedTable: $$CustomerPropertyLinksTableReferences
                            ._customerIdTable(db),
                        referencedColumn: $$CustomerPropertyLinksTableReferences
                            ._customerIdTable(db)
                            .id,
                      ) as T;
                    }
                    if (propertyId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.propertyId,
                        referencedTable: $$CustomerPropertyLinksTableReferences
                            ._propertyIdTable(db),
                        referencedColumn: $$CustomerPropertyLinksTableReferences
                            ._propertyIdTable(db)
                            .id,
                      ) as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$CustomerPropertyLinksTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $CustomerPropertyLinksTable,
      CustomerPropertyLink,
      $$CustomerPropertyLinksTableFilterComposer,
      $$CustomerPropertyLinksTableOrderingComposer,
      $$CustomerPropertyLinksTableAnnotationComposer,
      $$CustomerPropertyLinksTableCreateCompanionBuilder,
      $$CustomerPropertyLinksTableUpdateCompanionBuilder,
      (CustomerPropertyLink, $$CustomerPropertyLinksTableReferences),
      CustomerPropertyLink,
      PrefetchHooks Function({bool customerId, bool propertyId})
    >;
typedef $$PropertyVisitsTableCreateCompanionBuilder =
    PropertyVisitsCompanion Function({
      required String id,
      Value<String?> propertyId,
      Value<String> propertyCode,
      Value<String?> customerId,
      required String customerName,
      required DateTime visitDateUtc,
      Value<String> visitTime,
      Value<int> rating,
      Value<String?> outcome,
      Value<String> comments,
      Value<String> notes,
      required DateTime createdAtUtc,
      Value<int> rowid,
    });
typedef $$PropertyVisitsTableUpdateCompanionBuilder =
    PropertyVisitsCompanion Function({
      Value<String> id,
      Value<String?> propertyId,
      Value<String> propertyCode,
      Value<String?> customerId,
      Value<String> customerName,
      Value<DateTime> visitDateUtc,
      Value<String> visitTime,
      Value<int> rating,
      Value<String?> outcome,
      Value<String> comments,
      Value<String> notes,
      Value<DateTime> createdAtUtc,
      Value<int> rowid,
    });

final class $$PropertyVisitsTableReferences
    extends BaseReferences<_$AppDatabase, $PropertyVisitsTable, PropertyVisit> {
  $$PropertyVisitsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $PropertiesTable _propertyIdTable(_$AppDatabase db) =>
      db.properties.createAlias('property_visits__property_id__properties__id');

  $$PropertiesTableProcessedTableManager? get propertyId {
    final $_column = $_itemColumn<String>('property_id');
    if ($_column == null) return null;
    final manager = $$PropertiesTableTableManager(
      $_db,
      $_db.properties,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_propertyIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $CustomersTable _customerIdTable(_$AppDatabase db) =>
      db.customers.createAlias('property_visits__customer_id__customers__id');

  $$CustomersTableProcessedTableManager? get customerId {
    final $_column = $_itemColumn<String>('customer_id');
    if ($_column == null) return null;
    final manager = $$CustomersTableTableManager(
      $_db,
      $_db.customers,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_customerIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$PropertyVisitsTableFilterComposer
    extends Composer<_$AppDatabase, $PropertyVisitsTable> {
  $$PropertyVisitsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get propertyCode => $composableBuilder(
    column: $table.propertyCode,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get customerName => $composableBuilder(
    column: $table.customerName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get visitDateUtc => $composableBuilder(
    column: $table.visitDateUtc,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get visitTime => $composableBuilder(
    column: $table.visitTime,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get rating => $composableBuilder(
    column: $table.rating,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get outcome => $composableBuilder(
    column: $table.outcome,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get comments => $composableBuilder(
    column: $table.comments,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAtUtc => $composableBuilder(
    column: $table.createdAtUtc,
    builder: (column) => ColumnFilters(column),
  );

  $$PropertiesTableFilterComposer get propertyId {
    final $$PropertiesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.propertyId,
      referencedTable: $db.properties,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PropertiesTableFilterComposer(
            $db: $db,
            $table: $db.properties,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$CustomersTableFilterComposer get customerId {
    final $$CustomersTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.customerId,
      referencedTable: $db.customers,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CustomersTableFilterComposer(
            $db: $db,
            $table: $db.customers,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$PropertyVisitsTableOrderingComposer
    extends Composer<_$AppDatabase, $PropertyVisitsTable> {
  $$PropertyVisitsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get propertyCode => $composableBuilder(
    column: $table.propertyCode,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get customerName => $composableBuilder(
    column: $table.customerName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get visitDateUtc => $composableBuilder(
    column: $table.visitDateUtc,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get visitTime => $composableBuilder(
    column: $table.visitTime,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get rating => $composableBuilder(
    column: $table.rating,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get outcome => $composableBuilder(
    column: $table.outcome,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get comments => $composableBuilder(
    column: $table.comments,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAtUtc => $composableBuilder(
    column: $table.createdAtUtc,
    builder: (column) => ColumnOrderings(column),
  );

  $$PropertiesTableOrderingComposer get propertyId {
    final $$PropertiesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.propertyId,
      referencedTable: $db.properties,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PropertiesTableOrderingComposer(
            $db: $db,
            $table: $db.properties,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$CustomersTableOrderingComposer get customerId {
    final $$CustomersTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.customerId,
      referencedTable: $db.customers,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CustomersTableOrderingComposer(
            $db: $db,
            $table: $db.customers,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$PropertyVisitsTableAnnotationComposer
    extends Composer<_$AppDatabase, $PropertyVisitsTable> {
  $$PropertyVisitsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get propertyCode => $composableBuilder(
    column: $table.propertyCode,
    builder: (column) => column,
  );

  GeneratedColumn<String> get customerName => $composableBuilder(
    column: $table.customerName,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get visitDateUtc => $composableBuilder(
    column: $table.visitDateUtc,
    builder: (column) => column,
  );

  GeneratedColumn<String> get visitTime =>
      $composableBuilder(column: $table.visitTime, builder: (column) => column);

  GeneratedColumn<int> get rating =>
      $composableBuilder(column: $table.rating, builder: (column) => column);

  GeneratedColumn<String> get outcome =>
      $composableBuilder(column: $table.outcome, builder: (column) => column);

  GeneratedColumn<String> get comments =>
      $composableBuilder(column: $table.comments, builder: (column) => column);

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAtUtc => $composableBuilder(
    column: $table.createdAtUtc,
    builder: (column) => column,
  );

  $$PropertiesTableAnnotationComposer get propertyId {
    final $$PropertiesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.propertyId,
      referencedTable: $db.properties,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PropertiesTableAnnotationComposer(
            $db: $db,
            $table: $db.properties,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$CustomersTableAnnotationComposer get customerId {
    final $$CustomersTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.customerId,
      referencedTable: $db.customers,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CustomersTableAnnotationComposer(
            $db: $db,
            $table: $db.customers,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$PropertyVisitsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $PropertyVisitsTable,
          PropertyVisit,
          $$PropertyVisitsTableFilterComposer,
          $$PropertyVisitsTableOrderingComposer,
          $$PropertyVisitsTableAnnotationComposer,
          $$PropertyVisitsTableCreateCompanionBuilder,
          $$PropertyVisitsTableUpdateCompanionBuilder,
          (PropertyVisit, $$PropertyVisitsTableReferences),
          PropertyVisit,
          PrefetchHooks Function({bool propertyId, bool customerId})
        > {
  $$PropertyVisitsTableTableManager(
    _$AppDatabase db,
    $PropertyVisitsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$PropertyVisitsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$PropertyVisitsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$PropertyVisitsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String?> propertyId = const Value.absent(),
                Value<String> propertyCode = const Value.absent(),
                Value<String?> customerId = const Value.absent(),
                Value<String> customerName = const Value.absent(),
                Value<DateTime> visitDateUtc = const Value.absent(),
                Value<String> visitTime = const Value.absent(),
                Value<int> rating = const Value.absent(),
                Value<String?> outcome = const Value.absent(),
                Value<String> comments = const Value.absent(),
                Value<String> notes = const Value.absent(),
                Value<DateTime> createdAtUtc = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => PropertyVisitsCompanion(
                id: id,
                propertyId: propertyId,
                propertyCode: propertyCode,
                customerId: customerId,
                customerName: customerName,
                visitDateUtc: visitDateUtc,
                visitTime: visitTime,
                rating: rating,
                outcome: outcome,
                comments: comments,
                notes: notes,
                createdAtUtc: createdAtUtc,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                Value<String?> propertyId = const Value.absent(),
                Value<String> propertyCode = const Value.absent(),
                Value<String?> customerId = const Value.absent(),
                required String customerName,
                required DateTime visitDateUtc,
                Value<String> visitTime = const Value.absent(),
                Value<int> rating = const Value.absent(),
                Value<String?> outcome = const Value.absent(),
                Value<String> comments = const Value.absent(),
                Value<String> notes = const Value.absent(),
                required DateTime createdAtUtc,
                Value<int> rowid = const Value.absent(),
              }) => PropertyVisitsCompanion.insert(
                id: id,
                propertyId: propertyId,
                propertyCode: propertyCode,
                customerId: customerId,
                customerName: customerName,
                visitDateUtc: visitDateUtc,
                visitTime: visitTime,
                rating: rating,
                outcome: outcome,
                comments: comments,
                notes: notes,
                createdAtUtc: createdAtUtc,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$PropertyVisitsTable, PropertyVisit>(table),
                  $$PropertyVisitsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({propertyId = false, customerId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (propertyId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.propertyId,
                        referencedTable: $$PropertyVisitsTableReferences
                            ._propertyIdTable(db),
                        referencedColumn: $$PropertyVisitsTableReferences
                            ._propertyIdTable(db)
                            .id,
                      ) as T;
                    }
                    if (customerId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.customerId,
                        referencedTable: $$PropertyVisitsTableReferences
                            ._customerIdTable(db),
                        referencedColumn: $$PropertyVisitsTableReferences
                            ._customerIdTable(db)
                            .id,
                      ) as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$PropertyVisitsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $PropertyVisitsTable,
      PropertyVisit,
      $$PropertyVisitsTableFilterComposer,
      $$PropertyVisitsTableOrderingComposer,
      $$PropertyVisitsTableAnnotationComposer,
      $$PropertyVisitsTableCreateCompanionBuilder,
      $$PropertyVisitsTableUpdateCompanionBuilder,
      (PropertyVisit, $$PropertyVisitsTableReferences),
      PropertyVisit,
      PrefetchHooks Function({bool propertyId, bool customerId})
    >;
typedef $$RemindersTableCreateCompanionBuilder = RemindersCompanion Function({
  required String id,
  required String title,
  required String reminderType,
  required DateTime dueDateUtc,
  Value<String?> dueTime,
  Value<String?> propertyId,
  Value<String?> propertyCode,
  Value<String?> customerId,
  Value<String> repeatMode,
  Value<String> notes,
  Value<bool> isDone,
  required DateTime createdAtUtc,
  Value<int> rowid,
});
typedef $$RemindersTableUpdateCompanionBuilder = RemindersCompanion Function({
  Value<String> id,
  Value<String> title,
  Value<String> reminderType,
  Value<DateTime> dueDateUtc,
  Value<String?> dueTime,
  Value<String?> propertyId,
  Value<String?> propertyCode,
  Value<String?> customerId,
  Value<String> repeatMode,
  Value<String> notes,
  Value<bool> isDone,
  Value<DateTime> createdAtUtc,
  Value<int> rowid,
});

final class $$RemindersTableReferences
    extends BaseReferences<_$AppDatabase, $RemindersTable, Reminder> {
  $$RemindersTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $PropertiesTable _propertyIdTable(_$AppDatabase db) =>
      db.properties.createAlias('reminders__property_id__properties__id');

  $$PropertiesTableProcessedTableManager? get propertyId {
    final $_column = $_itemColumn<String>('property_id');
    if ($_column == null) return null;
    final manager = $$PropertiesTableTableManager(
      $_db,
      $_db.properties,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_propertyIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $CustomersTable _customerIdTable(_$AppDatabase db) =>
      db.customers.createAlias('reminders__customer_id__customers__id');

  $$CustomersTableProcessedTableManager? get customerId {
    final $_column = $_itemColumn<String>('customer_id');
    if ($_column == null) return null;
    final manager = $$CustomersTableTableManager(
      $_db,
      $_db.customers,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_customerIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$RemindersTableFilterComposer
    extends Composer<_$AppDatabase, $RemindersTable> {
  $$RemindersTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get reminderType => $composableBuilder(
    column: $table.reminderType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get dueDateUtc => $composableBuilder(
    column: $table.dueDateUtc,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get dueTime => $composableBuilder(
    column: $table.dueTime,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get propertyCode => $composableBuilder(
    column: $table.propertyCode,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get repeatMode => $composableBuilder(
    column: $table.repeatMode,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isDone => $composableBuilder(
    column: $table.isDone,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAtUtc => $composableBuilder(
    column: $table.createdAtUtc,
    builder: (column) => ColumnFilters(column),
  );

  $$PropertiesTableFilterComposer get propertyId {
    final $$PropertiesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.propertyId,
      referencedTable: $db.properties,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PropertiesTableFilterComposer(
            $db: $db,
            $table: $db.properties,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$CustomersTableFilterComposer get customerId {
    final $$CustomersTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.customerId,
      referencedTable: $db.customers,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CustomersTableFilterComposer(
            $db: $db,
            $table: $db.customers,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$RemindersTableOrderingComposer
    extends Composer<_$AppDatabase, $RemindersTable> {
  $$RemindersTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get reminderType => $composableBuilder(
    column: $table.reminderType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get dueDateUtc => $composableBuilder(
    column: $table.dueDateUtc,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get dueTime => $composableBuilder(
    column: $table.dueTime,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get propertyCode => $composableBuilder(
    column: $table.propertyCode,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get repeatMode => $composableBuilder(
    column: $table.repeatMode,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isDone => $composableBuilder(
    column: $table.isDone,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAtUtc => $composableBuilder(
    column: $table.createdAtUtc,
    builder: (column) => ColumnOrderings(column),
  );

  $$PropertiesTableOrderingComposer get propertyId {
    final $$PropertiesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.propertyId,
      referencedTable: $db.properties,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PropertiesTableOrderingComposer(
            $db: $db,
            $table: $db.properties,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$CustomersTableOrderingComposer get customerId {
    final $$CustomersTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.customerId,
      referencedTable: $db.customers,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CustomersTableOrderingComposer(
            $db: $db,
            $table: $db.customers,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$RemindersTableAnnotationComposer
    extends Composer<_$AppDatabase, $RemindersTable> {
  $$RemindersTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get title =>
      $composableBuilder(column: $table.title, builder: (column) => column);

  GeneratedColumn<String> get reminderType => $composableBuilder(
    column: $table.reminderType,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get dueDateUtc => $composableBuilder(
    column: $table.dueDateUtc,
    builder: (column) => column,
  );

  GeneratedColumn<String> get dueTime =>
      $composableBuilder(column: $table.dueTime, builder: (column) => column);

  GeneratedColumn<String> get propertyCode => $composableBuilder(
    column: $table.propertyCode,
    builder: (column) => column,
  );

  GeneratedColumn<String> get repeatMode => $composableBuilder(
    column: $table.repeatMode,
    builder: (column) => column,
  );

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);

  GeneratedColumn<bool> get isDone =>
      $composableBuilder(column: $table.isDone, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAtUtc => $composableBuilder(
    column: $table.createdAtUtc,
    builder: (column) => column,
  );

  $$PropertiesTableAnnotationComposer get propertyId {
    final $$PropertiesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.propertyId,
      referencedTable: $db.properties,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PropertiesTableAnnotationComposer(
            $db: $db,
            $table: $db.properties,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$CustomersTableAnnotationComposer get customerId {
    final $$CustomersTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.customerId,
      referencedTable: $db.customers,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CustomersTableAnnotationComposer(
            $db: $db,
            $table: $db.customers,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$RemindersTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $RemindersTable,
          Reminder,
          $$RemindersTableFilterComposer,
          $$RemindersTableOrderingComposer,
          $$RemindersTableAnnotationComposer,
          $$RemindersTableCreateCompanionBuilder,
          $$RemindersTableUpdateCompanionBuilder,
          (Reminder, $$RemindersTableReferences),
          Reminder,
          PrefetchHooks Function({bool propertyId, bool customerId})
        > {
  $$RemindersTableTableManager(_$AppDatabase db, $RemindersTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$RemindersTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$RemindersTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$RemindersTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> title = const Value.absent(),
                Value<String> reminderType = const Value.absent(),
                Value<DateTime> dueDateUtc = const Value.absent(),
                Value<String?> dueTime = const Value.absent(),
                Value<String?> propertyId = const Value.absent(),
                Value<String?> propertyCode = const Value.absent(),
                Value<String?> customerId = const Value.absent(),
                Value<String> repeatMode = const Value.absent(),
                Value<String> notes = const Value.absent(),
                Value<bool> isDone = const Value.absent(),
                Value<DateTime> createdAtUtc = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => RemindersCompanion(
                id: id,
                title: title,
                reminderType: reminderType,
                dueDateUtc: dueDateUtc,
                dueTime: dueTime,
                propertyId: propertyId,
                propertyCode: propertyCode,
                customerId: customerId,
                repeatMode: repeatMode,
                notes: notes,
                isDone: isDone,
                createdAtUtc: createdAtUtc,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String title,
                required String reminderType,
                required DateTime dueDateUtc,
                Value<String?> dueTime = const Value.absent(),
                Value<String?> propertyId = const Value.absent(),
                Value<String?> propertyCode = const Value.absent(),
                Value<String?> customerId = const Value.absent(),
                Value<String> repeatMode = const Value.absent(),
                Value<String> notes = const Value.absent(),
                Value<bool> isDone = const Value.absent(),
                required DateTime createdAtUtc,
                Value<int> rowid = const Value.absent(),
              }) => RemindersCompanion.insert(
                id: id,
                title: title,
                reminderType: reminderType,
                dueDateUtc: dueDateUtc,
                dueTime: dueTime,
                propertyId: propertyId,
                propertyCode: propertyCode,
                customerId: customerId,
                repeatMode: repeatMode,
                notes: notes,
                isDone: isDone,
                createdAtUtc: createdAtUtc,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$RemindersTable, Reminder>(table),
                  $$RemindersTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({propertyId = false, customerId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (propertyId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.propertyId,
                        referencedTable: $$RemindersTableReferences
                            ._propertyIdTable(db),
                        referencedColumn: $$RemindersTableReferences
                            ._propertyIdTable(db)
                            .id,
                      ) as T;
                    }
                    if (customerId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.customerId,
                        referencedTable: $$RemindersTableReferences
                            ._customerIdTable(db),
                        referencedColumn: $$RemindersTableReferences
                            ._customerIdTable(db)
                            .id,
                      ) as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$RemindersTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $RemindersTable,
      Reminder,
      $$RemindersTableFilterComposer,
      $$RemindersTableOrderingComposer,
      $$RemindersTableAnnotationComposer,
      $$RemindersTableCreateCompanionBuilder,
      $$RemindersTableUpdateCompanionBuilder,
      (Reminder, $$RemindersTableReferences),
      Reminder,
      PrefetchHooks Function({bool propertyId, bool customerId})
    >;
typedef $$BrokerageRecordsTableCreateCompanionBuilder =
    BrokerageRecordsCompanion Function({
      required String id,
      Value<String?> propertyId,
      required String propertyCode,
      Value<String> payer,
      Value<int> salePricePaise,
      Value<String> commissionType,
      Value<double> percentageRate,
      Value<int> fixedAmountPaise,
      Value<int> initialReceivedPaise,
      Value<String> paymentStatus,
      required DateTime dealDateUtc,
      Value<String> notes,
      required DateTime createdAtUtc,
      Value<int> rowid,
    });
typedef $$BrokerageRecordsTableUpdateCompanionBuilder =
    BrokerageRecordsCompanion Function({
      Value<String> id,
      Value<String?> propertyId,
      Value<String> propertyCode,
      Value<String> payer,
      Value<int> salePricePaise,
      Value<String> commissionType,
      Value<double> percentageRate,
      Value<int> fixedAmountPaise,
      Value<int> initialReceivedPaise,
      Value<String> paymentStatus,
      Value<DateTime> dealDateUtc,
      Value<String> notes,
      Value<DateTime> createdAtUtc,
      Value<int> rowid,
    });

final class $$BrokerageRecordsTableReferences
    extends
        BaseReferences<_$AppDatabase, $BrokerageRecordsTable, BrokerageRecord> {
  $$BrokerageRecordsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $PropertiesTable _propertyIdTable(_$AppDatabase db) => db.properties
      .createAlias('brokerage_records__property_id__properties__id');

  $$PropertiesTableProcessedTableManager? get propertyId {
    final $_column = $_itemColumn<String>('property_id');
    if ($_column == null) return null;
    final manager = $$PropertiesTableTableManager(
      $_db,
      $_db.properties,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_propertyIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static MultiTypedResultKey<$BrokeragePaymentsTable, List<BrokeragePayment>>
  _brokeragePaymentsRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.brokeragePayments,
        aliasName: 'brokerage_records__id__brokerage_payments__brokerage_id',
      );

  $$BrokeragePaymentsTableProcessedTableManager get brokeragePaymentsRefs {
    final manager = $$BrokeragePaymentsTableTableManager(
      $_db,
      $_db.brokeragePayments,
    ).filter((f) => f.brokerageId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _brokeragePaymentsRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$BrokerageRecordsTableFilterComposer
    extends Composer<_$AppDatabase, $BrokerageRecordsTable> {
  $$BrokerageRecordsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get propertyCode => $composableBuilder(
    column: $table.propertyCode,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get payer => $composableBuilder(
    column: $table.payer,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get salePricePaise => $composableBuilder(
    column: $table.salePricePaise,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get commissionType => $composableBuilder(
    column: $table.commissionType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get percentageRate => $composableBuilder(
    column: $table.percentageRate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get fixedAmountPaise => $composableBuilder(
    column: $table.fixedAmountPaise,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get initialReceivedPaise => $composableBuilder(
    column: $table.initialReceivedPaise,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get paymentStatus => $composableBuilder(
    column: $table.paymentStatus,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get dealDateUtc => $composableBuilder(
    column: $table.dealDateUtc,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAtUtc => $composableBuilder(
    column: $table.createdAtUtc,
    builder: (column) => ColumnFilters(column),
  );

  $$PropertiesTableFilterComposer get propertyId {
    final $$PropertiesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.propertyId,
      referencedTable: $db.properties,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PropertiesTableFilterComposer(
            $db: $db,
            $table: $db.properties,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<bool> brokeragePaymentsRefs(
    Expression<bool> Function($$BrokeragePaymentsTableFilterComposer f) f,
  ) {
    final $$BrokeragePaymentsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.brokeragePayments,
      getReferencedColumn: (t) => t.brokerageId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$BrokeragePaymentsTableFilterComposer(
            $db: $db,
            $table: $db.brokeragePayments,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$BrokerageRecordsTableOrderingComposer
    extends Composer<_$AppDatabase, $BrokerageRecordsTable> {
  $$BrokerageRecordsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get propertyCode => $composableBuilder(
    column: $table.propertyCode,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get payer => $composableBuilder(
    column: $table.payer,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get salePricePaise => $composableBuilder(
    column: $table.salePricePaise,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get commissionType => $composableBuilder(
    column: $table.commissionType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get percentageRate => $composableBuilder(
    column: $table.percentageRate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get fixedAmountPaise => $composableBuilder(
    column: $table.fixedAmountPaise,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get initialReceivedPaise => $composableBuilder(
    column: $table.initialReceivedPaise,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get paymentStatus => $composableBuilder(
    column: $table.paymentStatus,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get dealDateUtc => $composableBuilder(
    column: $table.dealDateUtc,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAtUtc => $composableBuilder(
    column: $table.createdAtUtc,
    builder: (column) => ColumnOrderings(column),
  );

  $$PropertiesTableOrderingComposer get propertyId {
    final $$PropertiesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.propertyId,
      referencedTable: $db.properties,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PropertiesTableOrderingComposer(
            $db: $db,
            $table: $db.properties,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$BrokerageRecordsTableAnnotationComposer
    extends Composer<_$AppDatabase, $BrokerageRecordsTable> {
  $$BrokerageRecordsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get propertyCode => $composableBuilder(
    column: $table.propertyCode,
    builder: (column) => column,
  );

  GeneratedColumn<String> get payer =>
      $composableBuilder(column: $table.payer, builder: (column) => column);

  GeneratedColumn<int> get salePricePaise => $composableBuilder(
    column: $table.salePricePaise,
    builder: (column) => column,
  );

  GeneratedColumn<String> get commissionType => $composableBuilder(
    column: $table.commissionType,
    builder: (column) => column,
  );

  GeneratedColumn<double> get percentageRate => $composableBuilder(
    column: $table.percentageRate,
    builder: (column) => column,
  );

  GeneratedColumn<int> get fixedAmountPaise => $composableBuilder(
    column: $table.fixedAmountPaise,
    builder: (column) => column,
  );

  GeneratedColumn<int> get initialReceivedPaise => $composableBuilder(
    column: $table.initialReceivedPaise,
    builder: (column) => column,
  );

  GeneratedColumn<String> get paymentStatus => $composableBuilder(
    column: $table.paymentStatus,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get dealDateUtc => $composableBuilder(
    column: $table.dealDateUtc,
    builder: (column) => column,
  );

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAtUtc => $composableBuilder(
    column: $table.createdAtUtc,
    builder: (column) => column,
  );

  $$PropertiesTableAnnotationComposer get propertyId {
    final $$PropertiesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.propertyId,
      referencedTable: $db.properties,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PropertiesTableAnnotationComposer(
            $db: $db,
            $table: $db.properties,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<T> brokeragePaymentsRefs<T extends Object>(
    Expression<T> Function($$BrokeragePaymentsTableAnnotationComposer a) f,
  ) {
    final $$BrokeragePaymentsTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.brokeragePayments,
          getReferencedColumn: (t) => t.brokerageId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$BrokeragePaymentsTableAnnotationComposer(
                $db: $db,
                $table: $db.brokeragePayments,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }
}

class $$BrokerageRecordsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $BrokerageRecordsTable,
          BrokerageRecord,
          $$BrokerageRecordsTableFilterComposer,
          $$BrokerageRecordsTableOrderingComposer,
          $$BrokerageRecordsTableAnnotationComposer,
          $$BrokerageRecordsTableCreateCompanionBuilder,
          $$BrokerageRecordsTableUpdateCompanionBuilder,
          (BrokerageRecord, $$BrokerageRecordsTableReferences),
          BrokerageRecord,
          PrefetchHooks Function({bool propertyId, bool brokeragePaymentsRefs})
        > {
  $$BrokerageRecordsTableTableManager(
    _$AppDatabase db,
    $BrokerageRecordsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$BrokerageRecordsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$BrokerageRecordsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$BrokerageRecordsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String?> propertyId = const Value.absent(),
                Value<String> propertyCode = const Value.absent(),
                Value<String> payer = const Value.absent(),
                Value<int> salePricePaise = const Value.absent(),
                Value<String> commissionType = const Value.absent(),
                Value<double> percentageRate = const Value.absent(),
                Value<int> fixedAmountPaise = const Value.absent(),
                Value<int> initialReceivedPaise = const Value.absent(),
                Value<String> paymentStatus = const Value.absent(),
                Value<DateTime> dealDateUtc = const Value.absent(),
                Value<String> notes = const Value.absent(),
                Value<DateTime> createdAtUtc = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => BrokerageRecordsCompanion(
                id: id,
                propertyId: propertyId,
                propertyCode: propertyCode,
                payer: payer,
                salePricePaise: salePricePaise,
                commissionType: commissionType,
                percentageRate: percentageRate,
                fixedAmountPaise: fixedAmountPaise,
                initialReceivedPaise: initialReceivedPaise,
                paymentStatus: paymentStatus,
                dealDateUtc: dealDateUtc,
                notes: notes,
                createdAtUtc: createdAtUtc,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                Value<String?> propertyId = const Value.absent(),
                required String propertyCode,
                Value<String> payer = const Value.absent(),
                Value<int> salePricePaise = const Value.absent(),
                Value<String> commissionType = const Value.absent(),
                Value<double> percentageRate = const Value.absent(),
                Value<int> fixedAmountPaise = const Value.absent(),
                Value<int> initialReceivedPaise = const Value.absent(),
                Value<String> paymentStatus = const Value.absent(),
                required DateTime dealDateUtc,
                Value<String> notes = const Value.absent(),
                required DateTime createdAtUtc,
                Value<int> rowid = const Value.absent(),
              }) => BrokerageRecordsCompanion.insert(
                id: id,
                propertyId: propertyId,
                propertyCode: propertyCode,
                payer: payer,
                salePricePaise: salePricePaise,
                commissionType: commissionType,
                percentageRate: percentageRate,
                fixedAmountPaise: fixedAmountPaise,
                initialReceivedPaise: initialReceivedPaise,
                paymentStatus: paymentStatus,
                dealDateUtc: dealDateUtc,
                notes: notes,
                createdAtUtc: createdAtUtc,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$BrokerageRecordsTable, BrokerageRecord>(table),
                  $$BrokerageRecordsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({propertyId = false, brokeragePaymentsRefs = false}) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (brokeragePaymentsRefs) db.brokeragePayments,
                  ],
                  addJoins:
                      <
                        T extends TableManagerState<
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic
                        >
                      >(state) {
                        if (propertyId) {
                          state = state.withJoin(
                            currentTable: table,
                            currentColumn: table.propertyId,
                            referencedTable: $$BrokerageRecordsTableReferences
                                ._propertyIdTable(db),
                            referencedColumn: $$BrokerageRecordsTableReferences
                                ._propertyIdTable(db)
                                .id,
                          ) as T;
                        }

                        return state;
                      },
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (brokeragePaymentsRefs)
                        await $_getPrefetchedDataByColumns<
                          BrokerageRecord,
                          $BrokerageRecordsTable,
                          BrokeragePayment,
                          $BrokeragePaymentsTable
                        >(
                          currentTable: table,
                          referencedTable: $$BrokerageRecordsTableReferences
                              ._brokeragePaymentsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$BrokerageRecordsTableReferences(
                                db,
                                table,
                                p0,
                              ).brokeragePaymentsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'brokerage_id',
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$BrokerageRecordsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $BrokerageRecordsTable,
      BrokerageRecord,
      $$BrokerageRecordsTableFilterComposer,
      $$BrokerageRecordsTableOrderingComposer,
      $$BrokerageRecordsTableAnnotationComposer,
      $$BrokerageRecordsTableCreateCompanionBuilder,
      $$BrokerageRecordsTableUpdateCompanionBuilder,
      (BrokerageRecord, $$BrokerageRecordsTableReferences),
      BrokerageRecord,
      PrefetchHooks Function({bool propertyId, bool brokeragePaymentsRefs})
    >;
typedef $$BrokeragePaymentsTableCreateCompanionBuilder =
    BrokeragePaymentsCompanion Function({
      required String id,
      required String brokerageId,
      required int amountPaise,
      required DateTime paidDateUtc,
      Value<String> note,
      required DateTime createdAtUtc,
      Value<int> rowid,
    });
typedef $$BrokeragePaymentsTableUpdateCompanionBuilder =
    BrokeragePaymentsCompanion Function({
      Value<String> id,
      Value<String> brokerageId,
      Value<int> amountPaise,
      Value<DateTime> paidDateUtc,
      Value<String> note,
      Value<DateTime> createdAtUtc,
      Value<int> rowid,
    });

final class $$BrokeragePaymentsTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $BrokeragePaymentsTable,
          BrokeragePayment
        > {
  $$BrokeragePaymentsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $BrokerageRecordsTable _brokerageIdTable(_$AppDatabase db) => db
      .brokerageRecords
      .createAlias('brokerage_payments__brokerage_id__brokerage_records__id');

  $$BrokerageRecordsTableProcessedTableManager get brokerageId {
    final $_column = $_itemColumn<String>('brokerage_id')!;

    final manager = $$BrokerageRecordsTableTableManager(
      $_db,
      $_db.brokerageRecords,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_brokerageIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$BrokeragePaymentsTableFilterComposer
    extends Composer<_$AppDatabase, $BrokeragePaymentsTable> {
  $$BrokeragePaymentsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get amountPaise => $composableBuilder(
    column: $table.amountPaise,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get paidDateUtc => $composableBuilder(
    column: $table.paidDateUtc,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get note => $composableBuilder(
    column: $table.note,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAtUtc => $composableBuilder(
    column: $table.createdAtUtc,
    builder: (column) => ColumnFilters(column),
  );

  $$BrokerageRecordsTableFilterComposer get brokerageId {
    final $$BrokerageRecordsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.brokerageId,
      referencedTable: $db.brokerageRecords,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$BrokerageRecordsTableFilterComposer(
            $db: $db,
            $table: $db.brokerageRecords,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$BrokeragePaymentsTableOrderingComposer
    extends Composer<_$AppDatabase, $BrokeragePaymentsTable> {
  $$BrokeragePaymentsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get amountPaise => $composableBuilder(
    column: $table.amountPaise,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get paidDateUtc => $composableBuilder(
    column: $table.paidDateUtc,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get note => $composableBuilder(
    column: $table.note,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAtUtc => $composableBuilder(
    column: $table.createdAtUtc,
    builder: (column) => ColumnOrderings(column),
  );

  $$BrokerageRecordsTableOrderingComposer get brokerageId {
    final $$BrokerageRecordsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.brokerageId,
      referencedTable: $db.brokerageRecords,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$BrokerageRecordsTableOrderingComposer(
            $db: $db,
            $table: $db.brokerageRecords,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$BrokeragePaymentsTableAnnotationComposer
    extends Composer<_$AppDatabase, $BrokeragePaymentsTable> {
  $$BrokeragePaymentsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get amountPaise => $composableBuilder(
    column: $table.amountPaise,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get paidDateUtc => $composableBuilder(
    column: $table.paidDateUtc,
    builder: (column) => column,
  );

  GeneratedColumn<String> get note =>
      $composableBuilder(column: $table.note, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAtUtc => $composableBuilder(
    column: $table.createdAtUtc,
    builder: (column) => column,
  );

  $$BrokerageRecordsTableAnnotationComposer get brokerageId {
    final $$BrokerageRecordsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.brokerageId,
      referencedTable: $db.brokerageRecords,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$BrokerageRecordsTableAnnotationComposer(
            $db: $db,
            $table: $db.brokerageRecords,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$BrokeragePaymentsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $BrokeragePaymentsTable,
          BrokeragePayment,
          $$BrokeragePaymentsTableFilterComposer,
          $$BrokeragePaymentsTableOrderingComposer,
          $$BrokeragePaymentsTableAnnotationComposer,
          $$BrokeragePaymentsTableCreateCompanionBuilder,
          $$BrokeragePaymentsTableUpdateCompanionBuilder,
          (BrokeragePayment, $$BrokeragePaymentsTableReferences),
          BrokeragePayment,
          PrefetchHooks Function({bool brokerageId})
        > {
  $$BrokeragePaymentsTableTableManager(
    _$AppDatabase db,
    $BrokeragePaymentsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$BrokeragePaymentsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$BrokeragePaymentsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$BrokeragePaymentsTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> brokerageId = const Value.absent(),
                Value<int> amountPaise = const Value.absent(),
                Value<DateTime> paidDateUtc = const Value.absent(),
                Value<String> note = const Value.absent(),
                Value<DateTime> createdAtUtc = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => BrokeragePaymentsCompanion(
                id: id,
                brokerageId: brokerageId,
                amountPaise: amountPaise,
                paidDateUtc: paidDateUtc,
                note: note,
                createdAtUtc: createdAtUtc,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String brokerageId,
                required int amountPaise,
                required DateTime paidDateUtc,
                Value<String> note = const Value.absent(),
                required DateTime createdAtUtc,
                Value<int> rowid = const Value.absent(),
              }) => BrokeragePaymentsCompanion.insert(
                id: id,
                brokerageId: brokerageId,
                amountPaise: amountPaise,
                paidDateUtc: paidDateUtc,
                note: note,
                createdAtUtc: createdAtUtc,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$BrokeragePaymentsTable, BrokeragePayment>(table),
                  $$BrokeragePaymentsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({brokerageId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (brokerageId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.brokerageId,
                        referencedTable: $$BrokeragePaymentsTableReferences
                            ._brokerageIdTable(db),
                        referencedColumn: $$BrokeragePaymentsTableReferences
                            ._brokerageIdTable(db)
                            .id,
                      ) as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$BrokeragePaymentsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $BrokeragePaymentsTable,
      BrokeragePayment,
      $$BrokeragePaymentsTableFilterComposer,
      $$BrokeragePaymentsTableOrderingComposer,
      $$BrokeragePaymentsTableAnnotationComposer,
      $$BrokeragePaymentsTableCreateCompanionBuilder,
      $$BrokeragePaymentsTableUpdateCompanionBuilder,
      (BrokeragePayment, $$BrokeragePaymentsTableReferences),
      BrokeragePayment,
      PrefetchHooks Function({bool brokerageId})
    >;
typedef $$AppSettingsTableCreateCompanionBuilder =
    AppSettingsCompanion Function({
      required String settingKey,
      required String settingValue,
      required DateTime updatedAtUtc,
      Value<int> rowid,
    });
typedef $$AppSettingsTableUpdateCompanionBuilder =
    AppSettingsCompanion Function({
      Value<String> settingKey,
      Value<String> settingValue,
      Value<DateTime> updatedAtUtc,
      Value<int> rowid,
    });

class $$AppSettingsTableFilterComposer
    extends Composer<_$AppDatabase, $AppSettingsTable> {
  $$AppSettingsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get settingKey => $composableBuilder(
    column: $table.settingKey,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get settingValue => $composableBuilder(
    column: $table.settingValue,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAtUtc => $composableBuilder(
    column: $table.updatedAtUtc,
    builder: (column) => ColumnFilters(column),
  );
}

class $$AppSettingsTableOrderingComposer
    extends Composer<_$AppDatabase, $AppSettingsTable> {
  $$AppSettingsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get settingKey => $composableBuilder(
    column: $table.settingKey,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get settingValue => $composableBuilder(
    column: $table.settingValue,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAtUtc => $composableBuilder(
    column: $table.updatedAtUtc,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$AppSettingsTableAnnotationComposer
    extends Composer<_$AppDatabase, $AppSettingsTable> {
  $$AppSettingsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get settingKey => $composableBuilder(
    column: $table.settingKey,
    builder: (column) => column,
  );

  GeneratedColumn<String> get settingValue => $composableBuilder(
    column: $table.settingValue,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get updatedAtUtc => $composableBuilder(
    column: $table.updatedAtUtc,
    builder: (column) => column,
  );
}

class $$AppSettingsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $AppSettingsTable,
          AppSetting,
          $$AppSettingsTableFilterComposer,
          $$AppSettingsTableOrderingComposer,
          $$AppSettingsTableAnnotationComposer,
          $$AppSettingsTableCreateCompanionBuilder,
          $$AppSettingsTableUpdateCompanionBuilder,
          (
            AppSetting,
            BaseReferences<_$AppDatabase, $AppSettingsTable, AppSetting>,
          ),
          AppSetting,
          PrefetchHooks Function()
        > {
  $$AppSettingsTableTableManager(_$AppDatabase db, $AppSettingsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$AppSettingsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$AppSettingsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$AppSettingsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> settingKey = const Value.absent(),
                Value<String> settingValue = const Value.absent(),
                Value<DateTime> updatedAtUtc = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => AppSettingsCompanion(
                settingKey: settingKey,
                settingValue: settingValue,
                updatedAtUtc: updatedAtUtc,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String settingKey,
                required String settingValue,
                required DateTime updatedAtUtc,
                Value<int> rowid = const Value.absent(),
              }) => AppSettingsCompanion.insert(
                settingKey: settingKey,
                settingValue: settingValue,
                updatedAtUtc: updatedAtUtc,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$AppSettingsTable, AppSetting>(table),
                  BaseReferences<_$AppDatabase, $AppSettingsTable, AppSetting>(
                    db,
                    table,
                    e,
                  ),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$AppSettingsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $AppSettingsTable,
      AppSetting,
      $$AppSettingsTableFilterComposer,
      $$AppSettingsTableOrderingComposer,
      $$AppSettingsTableAnnotationComposer,
      $$AppSettingsTableCreateCompanionBuilder,
      $$AppSettingsTableUpdateCompanionBuilder,
      (
        AppSetting,
        BaseReferences<_$AppDatabase, $AppSettingsTable, AppSetting>,
      ),
      AppSetting,
      PrefetchHooks Function()
    >;
typedef $$RecentSearchesTableCreateCompanionBuilder =
    RecentSearchesCompanion Function({
      required String id,
      required String queryText,
      required DateTime searchedAtUtc,
      Value<int> rowid,
    });
typedef $$RecentSearchesTableUpdateCompanionBuilder =
    RecentSearchesCompanion Function({
      Value<String> id,
      Value<String> queryText,
      Value<DateTime> searchedAtUtc,
      Value<int> rowid,
    });

class $$RecentSearchesTableFilterComposer
    extends Composer<_$AppDatabase, $RecentSearchesTable> {
  $$RecentSearchesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get queryText => $composableBuilder(
    column: $table.queryText,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get searchedAtUtc => $composableBuilder(
    column: $table.searchedAtUtc,
    builder: (column) => ColumnFilters(column),
  );
}

class $$RecentSearchesTableOrderingComposer
    extends Composer<_$AppDatabase, $RecentSearchesTable> {
  $$RecentSearchesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get queryText => $composableBuilder(
    column: $table.queryText,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get searchedAtUtc => $composableBuilder(
    column: $table.searchedAtUtc,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$RecentSearchesTableAnnotationComposer
    extends Composer<_$AppDatabase, $RecentSearchesTable> {
  $$RecentSearchesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get queryText =>
      $composableBuilder(column: $table.queryText, builder: (column) => column);

  GeneratedColumn<DateTime> get searchedAtUtc => $composableBuilder(
    column: $table.searchedAtUtc,
    builder: (column) => column,
  );
}

class $$RecentSearchesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $RecentSearchesTable,
          RecentSearche,
          $$RecentSearchesTableFilterComposer,
          $$RecentSearchesTableOrderingComposer,
          $$RecentSearchesTableAnnotationComposer,
          $$RecentSearchesTableCreateCompanionBuilder,
          $$RecentSearchesTableUpdateCompanionBuilder,
          (
            RecentSearche,
            BaseReferences<_$AppDatabase, $RecentSearchesTable, RecentSearche>,
          ),
          RecentSearche,
          PrefetchHooks Function()
        > {
  $$RecentSearchesTableTableManager(
    _$AppDatabase db,
    $RecentSearchesTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$RecentSearchesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$RecentSearchesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$RecentSearchesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> queryText = const Value.absent(),
                Value<DateTime> searchedAtUtc = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => RecentSearchesCompanion(
                id: id,
                queryText: queryText,
                searchedAtUtc: searchedAtUtc,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String queryText,
                required DateTime searchedAtUtc,
                Value<int> rowid = const Value.absent(),
              }) => RecentSearchesCompanion.insert(
                id: id,
                queryText: queryText,
                searchedAtUtc: searchedAtUtc,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$RecentSearchesTable, RecentSearche>(table),
                  BaseReferences<
                    _$AppDatabase,
                    $RecentSearchesTable,
                    RecentSearche
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$RecentSearchesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $RecentSearchesTable,
      RecentSearche,
      $$RecentSearchesTableFilterComposer,
      $$RecentSearchesTableOrderingComposer,
      $$RecentSearchesTableAnnotationComposer,
      $$RecentSearchesTableCreateCompanionBuilder,
      $$RecentSearchesTableUpdateCompanionBuilder,
      (
        RecentSearche,
        BaseReferences<_$AppDatabase, $RecentSearchesTable, RecentSearche>,
      ),
      RecentSearche,
      PrefetchHooks Function()
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$PropertyCategoriesTableTableManager get propertyCategories =>
      $$PropertyCategoriesTableTableManager(_db, _db.propertyCategories);
  $$PropertiesTableTableManager get properties =>
      $$PropertiesTableTableManager(_db, _db.properties);
  $$PropertyLocationsTableTableManager get propertyLocations =>
      $$PropertyLocationsTableTableManager(_db, _db.propertyLocations);
  $$PropertyMeasurementsTableTableManager get propertyMeasurements =>
      $$PropertyMeasurementsTableTableManager(_db, _db.propertyMeasurements);
  $$PropertyPricesTableTableManager get propertyPrices =>
      $$PropertyPricesTableTableManager(_db, _db.propertyPrices);
  $$PropertyOwnersTableTableManager get propertyOwners =>
      $$PropertyOwnersTableTableManager(_db, _db.propertyOwners);
  $$PropertyOwnerLinksTableTableManager get propertyOwnerLinks =>
      $$PropertyOwnerLinksTableTableManager(_db, _db.propertyOwnerLinks);
  $$PropertyMediaTableTableManager get propertyMedia =>
      $$PropertyMediaTableTableManager(_db, _db.propertyMedia);
  $$PropertyDocumentsTableTableManager get propertyDocuments =>
      $$PropertyDocumentsTableTableManager(_db, _db.propertyDocuments);
  $$PropertyFeaturesTableTableManager get propertyFeatures =>
      $$PropertyFeaturesTableTableManager(_db, _db.propertyFeatures);
  $$CustomFieldsTableTableManager get customFields =>
      $$CustomFieldsTableTableManager(_db, _db.customFields);
  $$CustomFieldValuesTableTableManager get customFieldValues =>
      $$CustomFieldValuesTableTableManager(_db, _db.customFieldValues);
  $$PriceHistoryTableTableManager get priceHistory =>
      $$PriceHistoryTableTableManager(_db, _db.priceHistory);
  $$PropertyNotesTableTableManager get propertyNotes =>
      $$PropertyNotesTableTableManager(_db, _db.propertyNotes);
  $$CustomersTableTableManager get customers =>
      $$CustomersTableTableManager(_db, _db.customers);
  $$CustomerRequirementsTableTableManager get customerRequirements =>
      $$CustomerRequirementsTableTableManager(_db, _db.customerRequirements);
  $$CustomerPropertyLinksTableTableManager get customerPropertyLinks =>
      $$CustomerPropertyLinksTableTableManager(_db, _db.customerPropertyLinks);
  $$PropertyVisitsTableTableManager get propertyVisits =>
      $$PropertyVisitsTableTableManager(_db, _db.propertyVisits);
  $$RemindersTableTableManager get reminders =>
      $$RemindersTableTableManager(_db, _db.reminders);
  $$BrokerageRecordsTableTableManager get brokerageRecords =>
      $$BrokerageRecordsTableTableManager(_db, _db.brokerageRecords);
  $$BrokeragePaymentsTableTableManager get brokeragePayments =>
      $$BrokeragePaymentsTableTableManager(_db, _db.brokeragePayments);
  $$AppSettingsTableTableManager get appSettings =>
      $$AppSettingsTableTableManager(_db, _db.appSettings);
  $$RecentSearchesTableTableManager get recentSearches =>
      $$RecentSearchesTableTableManager(_db, _db.recentSearches);
}
