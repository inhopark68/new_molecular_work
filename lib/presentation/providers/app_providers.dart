import 'package:drift/native.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/naming/naming_service.dart';
import '../../core/naming/default_naming_service.dart';
import '../../data/local/dao/experiments_dao.dart';
import '../../data/local/dao/plasmids_dao.dart';
import '../../data/local/dao/samples_dao.dart';
import '../../data/local/db/app_database.dart';
import '../../data/local/query/dashboard_query_dao.dart';
import '../../data/local/query/lineage_query_dao.dart';
import '../../data/local/query/plasmid_detail_query_dao.dart';
import '../../domain/services/quick_action_service.dart';

final appDatabaseProvider = Provider<AppDatabase>((ref) {
  return AppDatabase(NativeDatabase.memory());
});

final namingServiceProvider = Provider<NamingService>((ref) {
  final db = ref.watch(appDatabaseProvider);
  return DefaultNamingService(db);
});

final plasmidsDaoProvider = Provider<PlasmidsDao>((ref) {
  return PlasmidsDao(ref.read(appDatabaseProvider));
});

final samplesDaoProvider = Provider<SamplesDao>((ref) {
  return SamplesDao(ref.read(appDatabaseProvider));
});

final experimentsDaoProvider = Provider<ExperimentsDao>((ref) {
  return ExperimentsDao(ref.read(appDatabaseProvider));
});

final dashboardQueryDaoProvider = Provider<DashboardQueryDao>((ref) {
  return DashboardQueryDao(ref.read(appDatabaseProvider));
});

final plasmidDetailQueryDaoProvider = Provider<PlasmidDetailQueryDao>((ref) {
  return PlasmidDetailQueryDao(ref.read(appDatabaseProvider));
});

final lineageQueryDaoProvider = Provider<LineageQueryDao>((ref) {
  return LineageQueryDao(ref.read(appDatabaseProvider));
});

final dashboardProvider = StreamProvider((ref) {
  return ref.read(dashboardQueryDaoProvider).watchDashboard();
});

final plasmidDetailProvider =
    StreamProvider.family<PlasmidDetailBundle?, int>((ref, plasmidId) {
  return ref.read(plasmidDetailQueryDaoProvider).watchBundle(plasmidId);
});