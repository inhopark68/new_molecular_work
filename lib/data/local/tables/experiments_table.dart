import 'package:drift/drift.dart';

class Experiments extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get name => text()();
  TextColumn get type => text()();
  TextColumn get status => text().withDefault(const Constant('pending'))();
  IntColumn get plasmidId => integer().nullable()();
  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();
}