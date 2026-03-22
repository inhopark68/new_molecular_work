import '../../data/local/db/app_database.dart';
import 'naming_service.dart';

class DefaultNamingService implements NamingService {
  final AppDatabase db;

  DefaultNamingService(this.db);

  @override
  Future<String> nextPlasmidName(String insertName) async {
    // 기존 naming 로직 이동
    return 'p$insertName';
  }

  @override
  Future<String> nextColonyName(String baseName) async {
    // 기존 naming 로직 이동
    return '${baseName}_C1';
  }

  @override
  Future<String> nextPrepName(String baseName) async {
    // 기존 naming 로직 이동
    return '${baseName}_P1';
  }
}