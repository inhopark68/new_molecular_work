// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'samples_dao.dart';

// ignore_for_file: type=lint
mixin _$SamplesDaoMixin on DatabaseAccessor<AppDatabase> {
  $SamplesTable get samples => attachedDatabase.samples;
  SamplesDaoManager get managers => SamplesDaoManager(this);
}

class SamplesDaoManager {
  final _$SamplesDaoMixin _db;
  SamplesDaoManager(this._db);
  $$SamplesTableTableManager get samples =>
      $$SamplesTableTableManager(_db.attachedDatabase, _db.samples);
}
