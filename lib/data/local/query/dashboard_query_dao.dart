import 'package:drift/drift.dart';
import 'package:rxdart/rxdart.dart';

import '../../../domain/constants/experiment_status.dart';
import '../db/app_database.dart';
import '../tables/experiments_table.dart';
import '../tables/plasmids_table.dart';

part 'dashboard_query_dao.g.dart';

class DashboardBundle {
  final List<Plasmid> recentPlasmids;
  final List<Experiment> pendingExperiments;
  final List<Experiment> recentExperiments;

  DashboardBundle({
    required this.recentPlasmids,
    required this.pendingExperiments,
    required this.recentExperiments,
  });
}

@DriftAccessor(tables: [Plasmids, Experiments])
class DashboardQueryDao extends DatabaseAccessor<AppDatabase>
    with _$DashboardQueryDaoMixin {
  DashboardQueryDao(super.db);

  Stream<List<Plasmid>> watchRecentPlasmids({int limit = 5}) {
    return (select(plasmids)
          ..orderBy([(t) => OrderingTerm.desc(t.createdAt)])
          ..limit(limit))
        .watch();
  }

  Stream<List<Experiment>> watchPendingExperiments({int limit = 5}) {
    return (select(experiments)
          ..where((t) =>
              t.status.equals(ExperimentStatus.pending) |
              t.status.equals(ExperimentStatus.running))
          ..orderBy([(t) => OrderingTerm.desc(t.createdAt)])
          ..limit(limit))
        .watch();
  }

  Stream<List<Experiment>> watchRecentExperiments({int limit = 5}) {
    return (select(experiments)
          ..orderBy([(t) => OrderingTerm.desc(t.createdAt)])
          ..limit(limit))
        .watch();
  }

  Stream<DashboardBundle> watchDashboard() {
    return Rx.combineLatest3(
      watchRecentPlasmids(),
      watchPendingExperiments(),
      watchRecentExperiments(),
      (
        List<Plasmid> recentPlasmids,
        List<Experiment> pendingExperiments,
        List<Experiment> recentExperiments,
      ) {
        return DashboardBundle(
          recentPlasmids: recentPlasmids,
          pendingExperiments: pendingExperiments,
          recentExperiments: recentExperiments,
        );
      },
    );
  }
}
