import 'package:drift/drift.dart';

import '../../../domain/constants/experiment_status.dart';
import '../db/app_database.dart';
import '../tables/experiments_table.dart';

part 'experiments_dao.g.dart';

@DriftAccessor(tables: [Experiments])
class ExperimentsDao extends DatabaseAccessor<AppDatabase>
    with _$ExperimentsDaoMixin {
  ExperimentsDao(super.db);

  Future<int> insertExperiment(ExperimentsCompanion data) {
    return into(experiments).insert(data);
  }

  Future<Experiment?> getById(int id) {
    return (select(experiments)
          ..where((t) => t.id.equals(id)))
        .getSingleOrNull();
  }

  Stream<Experiment?> watchById(int id) {
    return (select(experiments)
          ..where((t) => t.id.equals(id)))
        .watchSingleOrNull();
  }

  Stream<List<Experiment>> watchAll() {
    return (select(experiments)
          ..orderBy([(t) => OrderingTerm.desc(t.createdAt)]))
        .watch();
  }

  Stream<List<Experiment>> watchPending() {
    return (select(experiments)
          ..where((t) =>
              t.status.equals(ExperimentStatus.pending) |
              t.status.equals(ExperimentStatus.running))
          ..orderBy([(t) => OrderingTerm.desc(t.createdAt)]))
        .watch();
  }

  Stream<List<Experiment>> watchRecent({int limit = 5}) {
    return (select(experiments)
          ..orderBy([(t) => OrderingTerm.desc(t.createdAt)])
          ..limit(limit))
        .watch();
  }

  Future<bool> updateStatus(int id, String statusValue) async {
    final rows = await (update(experiments)
          ..where((t) => t.id.equals(id)))
        .write(ExperimentsCompanion(status: Value(statusValue)));
    return rows > 0;
  }
}
