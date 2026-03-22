// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'plasmids_dao.dart';

// ignore_for_file: type=lint
mixin _$PlasmidsDaoMixin on DatabaseAccessor<AppDatabase> {
  $PlasmidsTable get plasmids => attachedDatabase.plasmids;
  PlasmidsDaoManager get managers => PlasmidsDaoManager(this);
}

class PlasmidsDaoManager {
  final _$PlasmidsDaoMixin _db;
  PlasmidsDaoManager(this._db);
  $$PlasmidsTableTableManager get plasmids =>
      $$PlasmidsTableTableManager(_db.attachedDatabase, _db.plasmids);
}
