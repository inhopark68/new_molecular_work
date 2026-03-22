import 'package:drift/native.dart';
import 'package:your_app/data/local/db/app_database.dart';

AppDatabase createTestDatabase() {
  return AppDatabase.forTesting(NativeDatabase.memory());
}