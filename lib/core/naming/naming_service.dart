abstract class NamingService {
  Future<String> nextPlasmidName(String insertName);
  Future<String> nextColonyName(String baseName);
  Future<String> nextPrepName(String baseName);
}