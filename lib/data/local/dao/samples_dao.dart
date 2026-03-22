import 'package:drift/drift.dart';

import '../db/app_database.dart';
import '../tables/samples_table.dart';

part 'samples_dao.g.dart';

@DriftAccessor(tables: [Samples])
class SamplesDao extends DatabaseAccessor<AppDatabase>
    with _$SamplesDaoMixin {
  SamplesDao(super.db);

  Future<int> insertSample(SamplesCompanion data) {
    return into(samples).insert(data);
  }

  Future<Sample?> getById(int id) {
    return (select(samples)..where((t) => t.id.equals(id))).getSingleOrNull();
  }

  Future<Sample?> getSampleById(int id) {
    return (select(samples)..where((tbl) => tbl.id.equals(id))).getSingleOrNull();
  }

  Stream<Sample?> watchById(int id) {
    return (select(samples)..where((t) => t.id.equals(id))).watchSingleOrNull();
  }

  Stream<List<Sample>> watchForPlasmid(int plasmidId) {
    return (select(samples)
          ..where((t) => t.plasmidId.equals(plasmidId))
          ..orderBy([(t) => OrderingTerm.desc(t.createdAt)]))
        .watch();
  }

  Stream<List<Sample>> watchForPlasmidByType(int plasmidId, String type) {
    return (select(samples)
          ..where((t) => t.plasmidId.equals(plasmidId) & t.type.equals(type))
          ..orderBy([(t) => OrderingTerm.desc(t.createdAt)]))
        .watch();
  }

  Stream<List<Sample>> watchChildrenOfSample(int parentSampleId) {
    return (select(samples)
          ..where((t) => t.parentSampleId.equals(parentSampleId))
          ..orderBy([(t) => OrderingTerm.asc(t.createdAt)]))
        .watch();
  }
}
