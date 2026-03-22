import 'package:drift/drift.dart';

import '../dao/experiments_dao.dart';
import '../dao/plasmids_dao.dart';
import '../dao/samples_dao.dart';
import '../query/dashboard_query_dao.dart';
import '../query/lineage_query_dao.dart';
import '../query/plasmid_detail_query_dao.dart';
import '../tables/experiments_table.dart';
import '../tables/plasmids_table.dart';
import '../tables/samples_table.dart';

part 'app_database.g.dart';

@DriftDatabase(
  tables: [Experiments, Plasmids, Samples],
  daos: [
    ExperimentsDao,
    PlasmidsDao,
    SamplesDao,
    DashboardQueryDao,
    LineageQueryDao,
    PlasmidDetailQueryDao,
  ],
)
class AppDatabase extends _$AppDatabase {
  AppDatabase(QueryExecutor e) : super(e);

  @override
  int get schemaVersion => 1;
}