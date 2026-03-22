import 'package:drift/drift.dart';

class Plasmids extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get name => text()();
  TextColumn get insertName => text()();
  TextColumn get vector => text().nullable()();
  TextColumn get backbone => text().nullable()();
  TextColumn get status => text().withDefault(const Constant('active'))();
  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();
}

