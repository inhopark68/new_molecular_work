// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_database.dart';

// ignore_for_file: type=lint
class $ExperimentsTable extends Experiments
    with TableInfo<$ExperimentsTable, Experiment> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ExperimentsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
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
  static const VerificationMeta _typeMeta = const VerificationMeta('type');
  @override
  late final GeneratedColumn<String> type = GeneratedColumn<String>(
    'type',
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
    requiredDuringInsert: false,
    defaultValue: const Constant('pending'),
  );
  static const VerificationMeta _plasmidIdMeta = const VerificationMeta(
    'plasmidId',
  );
  @override
  late final GeneratedColumn<int> plasmidId = GeneratedColumn<int>(
    'plasmid_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    name,
    type,
    status,
    plasmidId,
    createdAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'experiments';
  @override
  VerificationContext validateIntegrity(
    Insertable<Experiment> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('type')) {
      context.handle(
        _typeMeta,
        type.isAcceptableOrUnknown(data['type']!, _typeMeta),
      );
    } else if (isInserting) {
      context.missing(_typeMeta);
    }
    if (data.containsKey('status')) {
      context.handle(
        _statusMeta,
        status.isAcceptableOrUnknown(data['status']!, _statusMeta),
      );
    }
    if (data.containsKey('plasmid_id')) {
      context.handle(
        _plasmidIdMeta,
        plasmidId.isAcceptableOrUnknown(data['plasmid_id']!, _plasmidIdMeta),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Experiment map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Experiment(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      type: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}type'],
      )!,
      status: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}status'],
      )!,
      plasmidId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}plasmid_id'],
      ),
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
    );
  }

  @override
  $ExperimentsTable createAlias(String alias) {
    return $ExperimentsTable(attachedDatabase, alias);
  }
}

class Experiment extends DataClass implements Insertable<Experiment> {
  final int id;
  final String name;
  final String type;
  final String status;
  final int? plasmidId;
  final DateTime createdAt;
  const Experiment({
    required this.id,
    required this.name,
    required this.type,
    required this.status,
    this.plasmidId,
    required this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['name'] = Variable<String>(name);
    map['type'] = Variable<String>(type);
    map['status'] = Variable<String>(status);
    if (!nullToAbsent || plasmidId != null) {
      map['plasmid_id'] = Variable<int>(plasmidId);
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  ExperimentsCompanion toCompanion(bool nullToAbsent) {
    return ExperimentsCompanion(
      id: Value(id),
      name: Value(name),
      type: Value(type),
      status: Value(status),
      plasmidId: plasmidId == null && nullToAbsent
          ? const Value.absent()
          : Value(plasmidId),
      createdAt: Value(createdAt),
    );
  }

  factory Experiment.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Experiment(
      id: serializer.fromJson<int>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      type: serializer.fromJson<String>(json['type']),
      status: serializer.fromJson<String>(json['status']),
      plasmidId: serializer.fromJson<int?>(json['plasmidId']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'name': serializer.toJson<String>(name),
      'type': serializer.toJson<String>(type),
      'status': serializer.toJson<String>(status),
      'plasmidId': serializer.toJson<int?>(plasmidId),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  Experiment copyWith({
    int? id,
    String? name,
    String? type,
    String? status,
    Value<int?> plasmidId = const Value.absent(),
    DateTime? createdAt,
  }) => Experiment(
    id: id ?? this.id,
    name: name ?? this.name,
    type: type ?? this.type,
    status: status ?? this.status,
    plasmidId: plasmidId.present ? plasmidId.value : this.plasmidId,
    createdAt: createdAt ?? this.createdAt,
  );
  Experiment copyWithCompanion(ExperimentsCompanion data) {
    return Experiment(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      type: data.type.present ? data.type.value : this.type,
      status: data.status.present ? data.status.value : this.status,
      plasmidId: data.plasmidId.present ? data.plasmidId.value : this.plasmidId,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Experiment(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('type: $type, ')
          ..write('status: $status, ')
          ..write('plasmidId: $plasmidId, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, name, type, status, plasmidId, createdAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Experiment &&
          other.id == this.id &&
          other.name == this.name &&
          other.type == this.type &&
          other.status == this.status &&
          other.plasmidId == this.plasmidId &&
          other.createdAt == this.createdAt);
}

class ExperimentsCompanion extends UpdateCompanion<Experiment> {
  final Value<int> id;
  final Value<String> name;
  final Value<String> type;
  final Value<String> status;
  final Value<int?> plasmidId;
  final Value<DateTime> createdAt;
  const ExperimentsCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.type = const Value.absent(),
    this.status = const Value.absent(),
    this.plasmidId = const Value.absent(),
    this.createdAt = const Value.absent(),
  });
  ExperimentsCompanion.insert({
    this.id = const Value.absent(),
    required String name,
    required String type,
    this.status = const Value.absent(),
    this.plasmidId = const Value.absent(),
    this.createdAt = const Value.absent(),
  }) : name = Value(name),
       type = Value(type);
  static Insertable<Experiment> custom({
    Expression<int>? id,
    Expression<String>? name,
    Expression<String>? type,
    Expression<String>? status,
    Expression<int>? plasmidId,
    Expression<DateTime>? createdAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (type != null) 'type': type,
      if (status != null) 'status': status,
      if (plasmidId != null) 'plasmid_id': plasmidId,
      if (createdAt != null) 'created_at': createdAt,
    });
  }

  ExperimentsCompanion copyWith({
    Value<int>? id,
    Value<String>? name,
    Value<String>? type,
    Value<String>? status,
    Value<int?>? plasmidId,
    Value<DateTime>? createdAt,
  }) {
    return ExperimentsCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      type: type ?? this.type,
      status: status ?? this.status,
      plasmidId: plasmidId ?? this.plasmidId,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (type.present) {
      map['type'] = Variable<String>(type.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
    }
    if (plasmidId.present) {
      map['plasmid_id'] = Variable<int>(plasmidId.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ExperimentsCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('type: $type, ')
          ..write('status: $status, ')
          ..write('plasmidId: $plasmidId, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }
}

class $PlasmidsTable extends Plasmids with TableInfo<$PlasmidsTable, Plasmid> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $PlasmidsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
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
  static const VerificationMeta _insertNameMeta = const VerificationMeta(
    'insertName',
  );
  @override
  late final GeneratedColumn<String> insertName = GeneratedColumn<String>(
    'insert_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _vectorMeta = const VerificationMeta('vector');
  @override
  late final GeneratedColumn<String> vector = GeneratedColumn<String>(
    'vector',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _backboneMeta = const VerificationMeta(
    'backbone',
  );
  @override
  late final GeneratedColumn<String> backbone = GeneratedColumn<String>(
    'backbone',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _statusMeta = const VerificationMeta('status');
  @override
  late final GeneratedColumn<String> status = GeneratedColumn<String>(
    'status',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('active'),
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    name,
    insertName,
    vector,
    backbone,
    status,
    createdAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'plasmids';
  @override
  VerificationContext validateIntegrity(
    Insertable<Plasmid> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('insert_name')) {
      context.handle(
        _insertNameMeta,
        insertName.isAcceptableOrUnknown(data['insert_name']!, _insertNameMeta),
      );
    } else if (isInserting) {
      context.missing(_insertNameMeta);
    }
    if (data.containsKey('vector')) {
      context.handle(
        _vectorMeta,
        vector.isAcceptableOrUnknown(data['vector']!, _vectorMeta),
      );
    }
    if (data.containsKey('backbone')) {
      context.handle(
        _backboneMeta,
        backbone.isAcceptableOrUnknown(data['backbone']!, _backboneMeta),
      );
    }
    if (data.containsKey('status')) {
      context.handle(
        _statusMeta,
        status.isAcceptableOrUnknown(data['status']!, _statusMeta),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Plasmid map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Plasmid(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      insertName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}insert_name'],
      )!,
      vector: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}vector'],
      ),
      backbone: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}backbone'],
      ),
      status: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}status'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
    );
  }

  @override
  $PlasmidsTable createAlias(String alias) {
    return $PlasmidsTable(attachedDatabase, alias);
  }
}

class Plasmid extends DataClass implements Insertable<Plasmid> {
  final int id;
  final String name;
  final String insertName;
  final String? vector;
  final String? backbone;
  final String status;
  final DateTime createdAt;
  const Plasmid({
    required this.id,
    required this.name,
    required this.insertName,
    this.vector,
    this.backbone,
    required this.status,
    required this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['name'] = Variable<String>(name);
    map['insert_name'] = Variable<String>(insertName);
    if (!nullToAbsent || vector != null) {
      map['vector'] = Variable<String>(vector);
    }
    if (!nullToAbsent || backbone != null) {
      map['backbone'] = Variable<String>(backbone);
    }
    map['status'] = Variable<String>(status);
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  PlasmidsCompanion toCompanion(bool nullToAbsent) {
    return PlasmidsCompanion(
      id: Value(id),
      name: Value(name),
      insertName: Value(insertName),
      vector: vector == null && nullToAbsent
          ? const Value.absent()
          : Value(vector),
      backbone: backbone == null && nullToAbsent
          ? const Value.absent()
          : Value(backbone),
      status: Value(status),
      createdAt: Value(createdAt),
    );
  }

  factory Plasmid.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Plasmid(
      id: serializer.fromJson<int>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      insertName: serializer.fromJson<String>(json['insertName']),
      vector: serializer.fromJson<String?>(json['vector']),
      backbone: serializer.fromJson<String?>(json['backbone']),
      status: serializer.fromJson<String>(json['status']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'name': serializer.toJson<String>(name),
      'insertName': serializer.toJson<String>(insertName),
      'vector': serializer.toJson<String?>(vector),
      'backbone': serializer.toJson<String?>(backbone),
      'status': serializer.toJson<String>(status),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  Plasmid copyWith({
    int? id,
    String? name,
    String? insertName,
    Value<String?> vector = const Value.absent(),
    Value<String?> backbone = const Value.absent(),
    String? status,
    DateTime? createdAt,
  }) => Plasmid(
    id: id ?? this.id,
    name: name ?? this.name,
    insertName: insertName ?? this.insertName,
    vector: vector.present ? vector.value : this.vector,
    backbone: backbone.present ? backbone.value : this.backbone,
    status: status ?? this.status,
    createdAt: createdAt ?? this.createdAt,
  );
  Plasmid copyWithCompanion(PlasmidsCompanion data) {
    return Plasmid(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      insertName: data.insertName.present
          ? data.insertName.value
          : this.insertName,
      vector: data.vector.present ? data.vector.value : this.vector,
      backbone: data.backbone.present ? data.backbone.value : this.backbone,
      status: data.status.present ? data.status.value : this.status,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Plasmid(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('insertName: $insertName, ')
          ..write('vector: $vector, ')
          ..write('backbone: $backbone, ')
          ..write('status: $status, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, name, insertName, vector, backbone, status, createdAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Plasmid &&
          other.id == this.id &&
          other.name == this.name &&
          other.insertName == this.insertName &&
          other.vector == this.vector &&
          other.backbone == this.backbone &&
          other.status == this.status &&
          other.createdAt == this.createdAt);
}

class PlasmidsCompanion extends UpdateCompanion<Plasmid> {
  final Value<int> id;
  final Value<String> name;
  final Value<String> insertName;
  final Value<String?> vector;
  final Value<String?> backbone;
  final Value<String> status;
  final Value<DateTime> createdAt;
  const PlasmidsCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.insertName = const Value.absent(),
    this.vector = const Value.absent(),
    this.backbone = const Value.absent(),
    this.status = const Value.absent(),
    this.createdAt = const Value.absent(),
  });
  PlasmidsCompanion.insert({
    this.id = const Value.absent(),
    required String name,
    required String insertName,
    this.vector = const Value.absent(),
    this.backbone = const Value.absent(),
    this.status = const Value.absent(),
    this.createdAt = const Value.absent(),
  }) : name = Value(name),
       insertName = Value(insertName);
  static Insertable<Plasmid> custom({
    Expression<int>? id,
    Expression<String>? name,
    Expression<String>? insertName,
    Expression<String>? vector,
    Expression<String>? backbone,
    Expression<String>? status,
    Expression<DateTime>? createdAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (insertName != null) 'insert_name': insertName,
      if (vector != null) 'vector': vector,
      if (backbone != null) 'backbone': backbone,
      if (status != null) 'status': status,
      if (createdAt != null) 'created_at': createdAt,
    });
  }

  PlasmidsCompanion copyWith({
    Value<int>? id,
    Value<String>? name,
    Value<String>? insertName,
    Value<String?>? vector,
    Value<String?>? backbone,
    Value<String>? status,
    Value<DateTime>? createdAt,
  }) {
    return PlasmidsCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      insertName: insertName ?? this.insertName,
      vector: vector ?? this.vector,
      backbone: backbone ?? this.backbone,
      status: status ?? this.status,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (insertName.present) {
      map['insert_name'] = Variable<String>(insertName.value);
    }
    if (vector.present) {
      map['vector'] = Variable<String>(vector.value);
    }
    if (backbone.present) {
      map['backbone'] = Variable<String>(backbone.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('PlasmidsCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('insertName: $insertName, ')
          ..write('vector: $vector, ')
          ..write('backbone: $backbone, ')
          ..write('status: $status, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }
}

class $SamplesTable extends Samples with TableInfo<$SamplesTable, Sample> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SamplesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _plasmidIdMeta = const VerificationMeta(
    'plasmidId',
  );
  @override
  late final GeneratedColumn<int> plasmidId = GeneratedColumn<int>(
    'plasmid_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _parentSampleIdMeta = const VerificationMeta(
    'parentSampleId',
  );
  @override
  late final GeneratedColumn<int> parentSampleId = GeneratedColumn<int>(
    'parent_sample_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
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
  static const VerificationMeta _typeMeta = const VerificationMeta('type');
  @override
  late final GeneratedColumn<String> type = GeneratedColumn<String>(
    'type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    plasmidId,
    parentSampleId,
    name,
    type,
    createdAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'samples';
  @override
  VerificationContext validateIntegrity(
    Insertable<Sample> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('plasmid_id')) {
      context.handle(
        _plasmidIdMeta,
        plasmidId.isAcceptableOrUnknown(data['plasmid_id']!, _plasmidIdMeta),
      );
    } else if (isInserting) {
      context.missing(_plasmidIdMeta);
    }
    if (data.containsKey('parent_sample_id')) {
      context.handle(
        _parentSampleIdMeta,
        parentSampleId.isAcceptableOrUnknown(
          data['parent_sample_id']!,
          _parentSampleIdMeta,
        ),
      );
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('type')) {
      context.handle(
        _typeMeta,
        type.isAcceptableOrUnknown(data['type']!, _typeMeta),
      );
    } else if (isInserting) {
      context.missing(_typeMeta);
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Sample map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Sample(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      plasmidId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}plasmid_id'],
      )!,
      parentSampleId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}parent_sample_id'],
      ),
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      type: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}type'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
    );
  }

  @override
  $SamplesTable createAlias(String alias) {
    return $SamplesTable(attachedDatabase, alias);
  }
}

class Sample extends DataClass implements Insertable<Sample> {
  final int id;
  final int plasmidId;
  final int? parentSampleId;
  final String name;
  final String type;
  final DateTime createdAt;
  const Sample({
    required this.id,
    required this.plasmidId,
    this.parentSampleId,
    required this.name,
    required this.type,
    required this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['plasmid_id'] = Variable<int>(plasmidId);
    if (!nullToAbsent || parentSampleId != null) {
      map['parent_sample_id'] = Variable<int>(parentSampleId);
    }
    map['name'] = Variable<String>(name);
    map['type'] = Variable<String>(type);
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  SamplesCompanion toCompanion(bool nullToAbsent) {
    return SamplesCompanion(
      id: Value(id),
      plasmidId: Value(plasmidId),
      parentSampleId: parentSampleId == null && nullToAbsent
          ? const Value.absent()
          : Value(parentSampleId),
      name: Value(name),
      type: Value(type),
      createdAt: Value(createdAt),
    );
  }

  factory Sample.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Sample(
      id: serializer.fromJson<int>(json['id']),
      plasmidId: serializer.fromJson<int>(json['plasmidId']),
      parentSampleId: serializer.fromJson<int?>(json['parentSampleId']),
      name: serializer.fromJson<String>(json['name']),
      type: serializer.fromJson<String>(json['type']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'plasmidId': serializer.toJson<int>(plasmidId),
      'parentSampleId': serializer.toJson<int?>(parentSampleId),
      'name': serializer.toJson<String>(name),
      'type': serializer.toJson<String>(type),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  Sample copyWith({
    int? id,
    int? plasmidId,
    Value<int?> parentSampleId = const Value.absent(),
    String? name,
    String? type,
    DateTime? createdAt,
  }) => Sample(
    id: id ?? this.id,
    plasmidId: plasmidId ?? this.plasmidId,
    parentSampleId: parentSampleId.present
        ? parentSampleId.value
        : this.parentSampleId,
    name: name ?? this.name,
    type: type ?? this.type,
    createdAt: createdAt ?? this.createdAt,
  );
  Sample copyWithCompanion(SamplesCompanion data) {
    return Sample(
      id: data.id.present ? data.id.value : this.id,
      plasmidId: data.plasmidId.present ? data.plasmidId.value : this.plasmidId,
      parentSampleId: data.parentSampleId.present
          ? data.parentSampleId.value
          : this.parentSampleId,
      name: data.name.present ? data.name.value : this.name,
      type: data.type.present ? data.type.value : this.type,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Sample(')
          ..write('id: $id, ')
          ..write('plasmidId: $plasmidId, ')
          ..write('parentSampleId: $parentSampleId, ')
          ..write('name: $name, ')
          ..write('type: $type, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, plasmidId, parentSampleId, name, type, createdAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Sample &&
          other.id == this.id &&
          other.plasmidId == this.plasmidId &&
          other.parentSampleId == this.parentSampleId &&
          other.name == this.name &&
          other.type == this.type &&
          other.createdAt == this.createdAt);
}

class SamplesCompanion extends UpdateCompanion<Sample> {
  final Value<int> id;
  final Value<int> plasmidId;
  final Value<int?> parentSampleId;
  final Value<String> name;
  final Value<String> type;
  final Value<DateTime> createdAt;
  const SamplesCompanion({
    this.id = const Value.absent(),
    this.plasmidId = const Value.absent(),
    this.parentSampleId = const Value.absent(),
    this.name = const Value.absent(),
    this.type = const Value.absent(),
    this.createdAt = const Value.absent(),
  });
  SamplesCompanion.insert({
    this.id = const Value.absent(),
    required int plasmidId,
    this.parentSampleId = const Value.absent(),
    required String name,
    required String type,
    this.createdAt = const Value.absent(),
  }) : plasmidId = Value(plasmidId),
       name = Value(name),
       type = Value(type);
  static Insertable<Sample> custom({
    Expression<int>? id,
    Expression<int>? plasmidId,
    Expression<int>? parentSampleId,
    Expression<String>? name,
    Expression<String>? type,
    Expression<DateTime>? createdAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (plasmidId != null) 'plasmid_id': plasmidId,
      if (parentSampleId != null) 'parent_sample_id': parentSampleId,
      if (name != null) 'name': name,
      if (type != null) 'type': type,
      if (createdAt != null) 'created_at': createdAt,
    });
  }

  SamplesCompanion copyWith({
    Value<int>? id,
    Value<int>? plasmidId,
    Value<int?>? parentSampleId,
    Value<String>? name,
    Value<String>? type,
    Value<DateTime>? createdAt,
  }) {
    return SamplesCompanion(
      id: id ?? this.id,
      plasmidId: plasmidId ?? this.plasmidId,
      parentSampleId: parentSampleId ?? this.parentSampleId,
      name: name ?? this.name,
      type: type ?? this.type,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (plasmidId.present) {
      map['plasmid_id'] = Variable<int>(plasmidId.value);
    }
    if (parentSampleId.present) {
      map['parent_sample_id'] = Variable<int>(parentSampleId.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (type.present) {
      map['type'] = Variable<String>(type.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SamplesCompanion(')
          ..write('id: $id, ')
          ..write('plasmidId: $plasmidId, ')
          ..write('parentSampleId: $parentSampleId, ')
          ..write('name: $name, ')
          ..write('type: $type, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $ExperimentsTable experiments = $ExperimentsTable(this);
  late final $PlasmidsTable plasmids = $PlasmidsTable(this);
  late final $SamplesTable samples = $SamplesTable(this);
  late final ExperimentsDao experimentsDao = ExperimentsDao(
    this as AppDatabase,
  );
  late final PlasmidsDao plasmidsDao = PlasmidsDao(this as AppDatabase);
  late final SamplesDao samplesDao = SamplesDao(this as AppDatabase);
  late final DashboardQueryDao dashboardQueryDao = DashboardQueryDao(
    this as AppDatabase,
  );
  late final LineageQueryDao lineageQueryDao = LineageQueryDao(
    this as AppDatabase,
  );
  late final PlasmidDetailQueryDao plasmidDetailQueryDao =
      PlasmidDetailQueryDao(this as AppDatabase);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    experiments,
    plasmids,
    samples,
  ];
}

typedef $$ExperimentsTableCreateCompanionBuilder =
    ExperimentsCompanion Function({
      Value<int> id,
      required String name,
      required String type,
      Value<String> status,
      Value<int?> plasmidId,
      Value<DateTime> createdAt,
    });
typedef $$ExperimentsTableUpdateCompanionBuilder =
    ExperimentsCompanion Function({
      Value<int> id,
      Value<String> name,
      Value<String> type,
      Value<String> status,
      Value<int?> plasmidId,
      Value<DateTime> createdAt,
    });

class $$ExperimentsTableFilterComposer
    extends Composer<_$AppDatabase, $ExperimentsTable> {
  $$ExperimentsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get type => $composableBuilder(
    column: $table.type,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get plasmidId => $composableBuilder(
    column: $table.plasmidId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$ExperimentsTableOrderingComposer
    extends Composer<_$AppDatabase, $ExperimentsTable> {
  $$ExperimentsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get type => $composableBuilder(
    column: $table.type,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get plasmidId => $composableBuilder(
    column: $table.plasmidId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$ExperimentsTableAnnotationComposer
    extends Composer<_$AppDatabase, $ExperimentsTable> {
  $$ExperimentsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get type =>
      $composableBuilder(column: $table.type, builder: (column) => column);

  GeneratedColumn<String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<int> get plasmidId =>
      $composableBuilder(column: $table.plasmidId, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);
}

class $$ExperimentsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ExperimentsTable,
          Experiment,
          $$ExperimentsTableFilterComposer,
          $$ExperimentsTableOrderingComposer,
          $$ExperimentsTableAnnotationComposer,
          $$ExperimentsTableCreateCompanionBuilder,
          $$ExperimentsTableUpdateCompanionBuilder,
          (
            Experiment,
            BaseReferences<_$AppDatabase, $ExperimentsTable, Experiment>,
          ),
          Experiment,
          PrefetchHooks Function()
        > {
  $$ExperimentsTableTableManager(_$AppDatabase db, $ExperimentsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ExperimentsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ExperimentsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ExperimentsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String> type = const Value.absent(),
                Value<String> status = const Value.absent(),
                Value<int?> plasmidId = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
              }) => ExperimentsCompanion(
                id: id,
                name: name,
                type: type,
                status: status,
                plasmidId: plasmidId,
                createdAt: createdAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String name,
                required String type,
                Value<String> status = const Value.absent(),
                Value<int?> plasmidId = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
              }) => ExperimentsCompanion.insert(
                id: id,
                name: name,
                type: type,
                status: status,
                plasmidId: plasmidId,
                createdAt: createdAt,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$ExperimentsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ExperimentsTable,
      Experiment,
      $$ExperimentsTableFilterComposer,
      $$ExperimentsTableOrderingComposer,
      $$ExperimentsTableAnnotationComposer,
      $$ExperimentsTableCreateCompanionBuilder,
      $$ExperimentsTableUpdateCompanionBuilder,
      (
        Experiment,
        BaseReferences<_$AppDatabase, $ExperimentsTable, Experiment>,
      ),
      Experiment,
      PrefetchHooks Function()
    >;
typedef $$PlasmidsTableCreateCompanionBuilder =
    PlasmidsCompanion Function({
      Value<int> id,
      required String name,
      required String insertName,
      Value<String?> vector,
      Value<String?> backbone,
      Value<String> status,
      Value<DateTime> createdAt,
    });
typedef $$PlasmidsTableUpdateCompanionBuilder =
    PlasmidsCompanion Function({
      Value<int> id,
      Value<String> name,
      Value<String> insertName,
      Value<String?> vector,
      Value<String?> backbone,
      Value<String> status,
      Value<DateTime> createdAt,
    });

class $$PlasmidsTableFilterComposer
    extends Composer<_$AppDatabase, $PlasmidsTable> {
  $$PlasmidsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get insertName => $composableBuilder(
    column: $table.insertName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get vector => $composableBuilder(
    column: $table.vector,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get backbone => $composableBuilder(
    column: $table.backbone,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$PlasmidsTableOrderingComposer
    extends Composer<_$AppDatabase, $PlasmidsTable> {
  $$PlasmidsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get insertName => $composableBuilder(
    column: $table.insertName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get vector => $composableBuilder(
    column: $table.vector,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get backbone => $composableBuilder(
    column: $table.backbone,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$PlasmidsTableAnnotationComposer
    extends Composer<_$AppDatabase, $PlasmidsTable> {
  $$PlasmidsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get insertName => $composableBuilder(
    column: $table.insertName,
    builder: (column) => column,
  );

  GeneratedColumn<String> get vector =>
      $composableBuilder(column: $table.vector, builder: (column) => column);

  GeneratedColumn<String> get backbone =>
      $composableBuilder(column: $table.backbone, builder: (column) => column);

  GeneratedColumn<String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);
}

class $$PlasmidsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $PlasmidsTable,
          Plasmid,
          $$PlasmidsTableFilterComposer,
          $$PlasmidsTableOrderingComposer,
          $$PlasmidsTableAnnotationComposer,
          $$PlasmidsTableCreateCompanionBuilder,
          $$PlasmidsTableUpdateCompanionBuilder,
          (Plasmid, BaseReferences<_$AppDatabase, $PlasmidsTable, Plasmid>),
          Plasmid,
          PrefetchHooks Function()
        > {
  $$PlasmidsTableTableManager(_$AppDatabase db, $PlasmidsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$PlasmidsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$PlasmidsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$PlasmidsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String> insertName = const Value.absent(),
                Value<String?> vector = const Value.absent(),
                Value<String?> backbone = const Value.absent(),
                Value<String> status = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
              }) => PlasmidsCompanion(
                id: id,
                name: name,
                insertName: insertName,
                vector: vector,
                backbone: backbone,
                status: status,
                createdAt: createdAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String name,
                required String insertName,
                Value<String?> vector = const Value.absent(),
                Value<String?> backbone = const Value.absent(),
                Value<String> status = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
              }) => PlasmidsCompanion.insert(
                id: id,
                name: name,
                insertName: insertName,
                vector: vector,
                backbone: backbone,
                status: status,
                createdAt: createdAt,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$PlasmidsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $PlasmidsTable,
      Plasmid,
      $$PlasmidsTableFilterComposer,
      $$PlasmidsTableOrderingComposer,
      $$PlasmidsTableAnnotationComposer,
      $$PlasmidsTableCreateCompanionBuilder,
      $$PlasmidsTableUpdateCompanionBuilder,
      (Plasmid, BaseReferences<_$AppDatabase, $PlasmidsTable, Plasmid>),
      Plasmid,
      PrefetchHooks Function()
    >;
typedef $$SamplesTableCreateCompanionBuilder =
    SamplesCompanion Function({
      Value<int> id,
      required int plasmidId,
      Value<int?> parentSampleId,
      required String name,
      required String type,
      Value<DateTime> createdAt,
    });
typedef $$SamplesTableUpdateCompanionBuilder =
    SamplesCompanion Function({
      Value<int> id,
      Value<int> plasmidId,
      Value<int?> parentSampleId,
      Value<String> name,
      Value<String> type,
      Value<DateTime> createdAt,
    });

class $$SamplesTableFilterComposer
    extends Composer<_$AppDatabase, $SamplesTable> {
  $$SamplesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get plasmidId => $composableBuilder(
    column: $table.plasmidId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get parentSampleId => $composableBuilder(
    column: $table.parentSampleId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get type => $composableBuilder(
    column: $table.type,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$SamplesTableOrderingComposer
    extends Composer<_$AppDatabase, $SamplesTable> {
  $$SamplesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get plasmidId => $composableBuilder(
    column: $table.plasmidId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get parentSampleId => $composableBuilder(
    column: $table.parentSampleId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get type => $composableBuilder(
    column: $table.type,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$SamplesTableAnnotationComposer
    extends Composer<_$AppDatabase, $SamplesTable> {
  $$SamplesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get plasmidId =>
      $composableBuilder(column: $table.plasmidId, builder: (column) => column);

  GeneratedColumn<int> get parentSampleId => $composableBuilder(
    column: $table.parentSampleId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get type =>
      $composableBuilder(column: $table.type, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);
}

class $$SamplesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $SamplesTable,
          Sample,
          $$SamplesTableFilterComposer,
          $$SamplesTableOrderingComposer,
          $$SamplesTableAnnotationComposer,
          $$SamplesTableCreateCompanionBuilder,
          $$SamplesTableUpdateCompanionBuilder,
          (Sample, BaseReferences<_$AppDatabase, $SamplesTable, Sample>),
          Sample,
          PrefetchHooks Function()
        > {
  $$SamplesTableTableManager(_$AppDatabase db, $SamplesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SamplesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SamplesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$SamplesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> plasmidId = const Value.absent(),
                Value<int?> parentSampleId = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String> type = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
              }) => SamplesCompanion(
                id: id,
                plasmidId: plasmidId,
                parentSampleId: parentSampleId,
                name: name,
                type: type,
                createdAt: createdAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int plasmidId,
                Value<int?> parentSampleId = const Value.absent(),
                required String name,
                required String type,
                Value<DateTime> createdAt = const Value.absent(),
              }) => SamplesCompanion.insert(
                id: id,
                plasmidId: plasmidId,
                parentSampleId: parentSampleId,
                name: name,
                type: type,
                createdAt: createdAt,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$SamplesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $SamplesTable,
      Sample,
      $$SamplesTableFilterComposer,
      $$SamplesTableOrderingComposer,
      $$SamplesTableAnnotationComposer,
      $$SamplesTableCreateCompanionBuilder,
      $$SamplesTableUpdateCompanionBuilder,
      (Sample, BaseReferences<_$AppDatabase, $SamplesTable, Sample>),
      Sample,
      PrefetchHooks Function()
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$ExperimentsTableTableManager get experiments =>
      $$ExperimentsTableTableManager(_db, _db.experiments);
  $$PlasmidsTableTableManager get plasmids =>
      $$PlasmidsTableTableManager(_db, _db.plasmids);
  $$SamplesTableTableManager get samples =>
      $$SamplesTableTableManager(_db, _db.samples);
}
