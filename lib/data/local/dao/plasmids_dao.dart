import 'package:drift/drift.dart';

import '../db/app_database.dart';
import '../tables/plasmids_table.dart';

part 'plasmids_dao.g.dart';

@DriftAccessor(tables: [Plasmids])
class PlasmidsDao extends DatabaseAccessor<AppDatabase>
    with _$PlasmidsDaoMixin {
  PlasmidsDao(super.db);

  Future<int> insertPlasmid(PlasmidsCompanion data) {
    return into(plasmids).insert(data);
  }

  Future<Plasmid?> getById(int id) {
    return (select(plasmids)..where((t) => t.id.equals(id))).getSingleOrNull();
  }

  Future<Plasmid?> getByName(String name) {
    return (select(plasmids)..where((t) => t.name.equals(name))).getSingleOrNull();
  }

  Stream<Plasmid?> watchById(int id) {
    return (select(plasmids)..where((t) => t.id.equals(id))).watchSingleOrNull();
  }

  Stream<List<Plasmid>> watchAll() {
    return (select(plasmids)
          ..orderBy([(t) => OrderingTerm.desc(t.createdAt)]))
        .watch();
  }

  Stream<List<Plasmid>> watchFiltered(String query) {
    final q = query.trim();
    if (q.isEmpty) return watchAll();

    return (select(plasmids)
          ..where((t) => t.name.like('%$q%') | t.insertName.like('%$q%'))
          ..orderBy([(t) => OrderingTerm.desc(t.createdAt)]))
        .watch();
  }

  Future<bool> updateStatus(int id, String statusValue) async {
    final rows = await (update(plasmids)..where((t) => t.id.equals(id))).write(
      PlasmidsCompanion(status: Value(statusValue)),
    );
    return rows > 0;
  }
}
