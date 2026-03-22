import 'package:drift/drift.dart';

import '../../../domain/constants/sample_type.dart';
import '../db/app_database.dart';
import '../tables/plasmids_table.dart';
import '../tables/samples_table.dart';

part 'lineage_query_dao.g.dart';

class PrepLineageRow {
  final int prepId;
  final String prepName;
  final int? colonyId;
  final String? colonyName;
  final int? plasmidId;
  final String? plasmidName;

  PrepLineageRow({
    required this.prepId,
    required this.prepName,
    required this.colonyId,
    required this.colonyName,
    required this.plasmidId,
    required this.plasmidName,
  });
}

@DriftAccessor(tables: [Samples, Plasmids])
class LineageQueryDao extends DatabaseAccessor<AppDatabase>
    with _$LineageQueryDaoMixin {
  LineageQueryDao(super.db);

  Future<PrepLineageRow?> getPrepLineage(int prepId) async {
    final prepAlias = alias(samples, 'prep');
    final colonyAlias = alias(samples, 'colony');

    final query = select(prepAlias).join([
      leftOuterJoin(
        colonyAlias,
        colonyAlias.id.equalsExp(prepAlias.parentSampleId),
      ),
      leftOuterJoin(
        plasmids,
        plasmids.id.equalsExp(prepAlias.plasmidId),
      ),
    ])
      ..where(
        prepAlias.id.equals(prepId) & prepAlias.type.equals(SampleType.prep),
      );

    final rows = await query.get();
    if (rows.isEmpty) return null;

    final row = rows.first;
    final prep = row.readTable(prepAlias);
    final colony = row.readTableOrNull(colonyAlias);
    final plasmid = row.readTableOrNull(plasmids);

    return PrepLineageRow(
      prepId: prep.id,
      prepName: prep.name,
      colonyId: colony?.id,
      colonyName: colony?.name,
      plasmidId: plasmid?.id,
      plasmidName: plasmid?.name,
    );
  }
}
