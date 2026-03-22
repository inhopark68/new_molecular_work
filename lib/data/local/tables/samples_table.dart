import 'package:drift/drift.dart';

class Samples extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get plasmidId => integer()();
  IntColumn get parentSampleId => integer().nullable()();
  TextColumn get name => text()();
  TextColumn get type => text()(); // colony / prep
  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();
}