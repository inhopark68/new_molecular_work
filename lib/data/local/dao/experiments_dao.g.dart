// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'experiments_dao.dart';

// ignore_for_file: type=lint
mixin _$ExperimentsDaoMixin on DatabaseAccessor<AppDatabase> {
  $ExperimentsTable get experiments => attachedDatabase.experiments;
  ExperimentsDaoManager get managers => ExperimentsDaoManager(this);
}

class ExperimentsDaoManager {
  final _$ExperimentsDaoMixin _db;
  ExperimentsDaoManager(this._db);
  $$ExperimentsTableTableManager get experiments =>
      $$ExperimentsTableTableManager(_db.attachedDatabase, _db.experiments);
}
