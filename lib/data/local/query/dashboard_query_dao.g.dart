// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'dashboard_query_dao.dart';

// ignore_for_file: type=lint
mixin _$DashboardQueryDaoMixin on DatabaseAccessor<AppDatabase> {
  $PlasmidsTable get plasmids => attachedDatabase.plasmids;
  $ExperimentsTable get experiments => attachedDatabase.experiments;
  DashboardQueryDaoManager get managers => DashboardQueryDaoManager(this);
}

class DashboardQueryDaoManager {
  final _$DashboardQueryDaoMixin _db;
  DashboardQueryDaoManager(this._db);
  $$PlasmidsTableTableManager get plasmids =>
      $$PlasmidsTableTableManager(_db.attachedDatabase, _db.plasmids);
  $$ExperimentsTableTableManager get experiments =>
      $$ExperimentsTableTableManager(_db.attachedDatabase, _db.experiments);
}
