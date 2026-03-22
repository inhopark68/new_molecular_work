import 'package:your_app/core/naming/naming_service.dart';

class FakeNamingService implements NamingService {
  @override
  Future<String> nextPlasmidName(String insertName) async {
    return 'p$insertName';
  }

  @override
  Future<String> nextColonyName(String baseName) async {
    return '${baseName}_C1';
  }

  @override
  Future<String> nextPrepName(String baseName) async {
    return '${baseName}_P1';
  }
}