import 'package:drift/drift.dart';
import 'package:rxdart/rxdart.dart';

import '../../../domain/constants/sample_type.dart';
import '../db/app_database.dart';
import '../tables/plasmids_table.dart';
import '../tables/samples_table.dart';

part 'plasmid_detail_query_dao.g.dart';

class PlasmidDetailBundle {
  final Plasmid plasmid;
  final List<Sample> colonies;
  final List<Sample> preps;

  PlasmidDetailBundle({
    required this.plasmid,
    required this.colonies,
    required this.preps,
  });
}

@DriftAccessor(tables: [Plasmids, Samples])
class PlasmidDetailQueryDao extends DatabaseAccessor<AppDatabase>
    with _$PlasmidDetailQueryDaoMixin {
  PlasmidDetailQueryDao(super.db);

  Stream<Plasmid?> watchPlasmid(int plasmidId) {
    return (select(plasmids)..where((t) => t.id.equals(plasmidId)))
        .watchSingleOrNull();
  }

  Stream<List<Sample>> watchColonies(int plasmidId) {
    return (select(samples)
          ..where((t) =>
              t.plasmidId.equals(plasmidId) &
              t.type.equals(SampleType.colony))
          ..orderBy([(t) => OrderingTerm.asc(t.createdAt)]))
        .watch();
  }

  Stream<List<Sample>> watchPreps(int plasmidId) {
    return (select(samples)
          ..where((t) =>
              t.plasmidId.equals(plasmidId) &
              t.type.equals(SampleType.prep))
          ..orderBy([(t) => OrderingTerm.asc(t.createdAt)]))
        .watch();
  }

  Stream<PlasmidDetailBundle?> watchBundle(int plasmidId) {
    return Rx.combineLatest3(
      watchPlasmid(plasmidId),
      watchColonies(plasmidId),
      watchPreps(plasmidId),
      (Plasmid? plasmid, List<Sample> colonies, List<Sample> preps) {
        if (plasmid == null) return null;
        return PlasmidDetailBundle(
          plasmid: plasmid,
          colonies: colonies,
          preps: preps,
        );
      },
    );
  }
}
