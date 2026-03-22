// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'lineage_query_dao.dart';

// ignore_for_file: type=lint
mixin _$LineageQueryDaoMixin on DatabaseAccessor<AppDatabase> {
  $SamplesTable get samples => attachedDatabase.samples;
  $PlasmidsTable get plasmids => attachedDatabase.plasmids;
  LineageQueryDaoManager get managers => LineageQueryDaoManager(this);
}

class LineageQueryDaoManager {
  final _$LineageQueryDaoMixin _db;
  LineageQueryDaoManager(this._db);
  $$SamplesTableTableManager get samples =>
      $$SamplesTableTableManager(_db.attachedDatabase, _db.samples);
  $$PlasmidsTableTableManager get plasmids =>
      $$PlasmidsTableTableManager(_db.attachedDatabase, _db.plasmids);
}
