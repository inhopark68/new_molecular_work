// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'plasmid_detail_query_dao.dart';

// ignore_for_file: type=lint
mixin _$PlasmidDetailQueryDaoMixin on DatabaseAccessor<AppDatabase> {
  $PlasmidsTable get plasmids => attachedDatabase.plasmids;
  $SamplesTable get samples => attachedDatabase.samples;
  PlasmidDetailQueryDaoManager get managers =>
      PlasmidDetailQueryDaoManager(this);
}

class PlasmidDetailQueryDaoManager {
  final _$PlasmidDetailQueryDaoMixin _db;
  PlasmidDetailQueryDaoManager(this._db);
  $$PlasmidsTableTableManager get plasmids =>
      $$PlasmidsTableTableManager(_db.attachedDatabase, _db.plasmids);
  $$SamplesTableTableManager get samples =>
      $$SamplesTableTableManager(_db.attachedDatabase, _db.samples);
}
