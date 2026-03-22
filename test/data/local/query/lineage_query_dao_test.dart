import 'package:drift/drift.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:your_app/data/local/db/app_database.dart';
import 'package:your_app/data/local/query/lineage_query_dao.dart';
import 'package:your_app/data/local/dao/plasmids_dao.dart';
import 'package:your_app/data/local/dao/samples_dao.dart';
import 'package:your_app/domain/constants/sample_type.dart';

import '../../../helpers/test_database.dart';

void main() {
  late AppDatabase db;
  late LineageQueryDao lineageQueryDao;
  late PlasmidsDao plasmidsDao;
  late SamplesDao samplesDao;

  setUp(() {
    db = createTestDatabase();
    lineageQueryDao = LineageQueryDao(db);
    plasmidsDao = PlasmidsDao(db);
    samplesDao = SamplesDao(db);
  });

  tearDown(() async {
    await db.close();
  });

  group('getPrepLineage', () {
    test('returns prep -> colony -> plasmid lineage', () async {
      final plasmidId = await _insertPlasmid(
        plasmidsDao,
        name: 'pGFP',
        insertName: 'GFP',
      );

      final colonyId = await _insertSample(
        samplesDao,
        plasmidId: plasmidId,
        parentSampleId: null,
        name: 'pGFP_C1',
        type: SampleType.colony,
      );

      final prepId = await _insertSample(
        samplesDao,
        plasmidId: plasmidId,
        parentSampleId: colonyId,
        name: 'pGFP_P1',
        type: SampleType.prep,
      );

      final result = await lineageQueryDao.getPrepLineage(prepId);

      expect(result, isNotNull);
      expect(result!.prepId, prepId);
      expect(result.prepName, 'pGFP_P1');
      expect(result.colonyId, colonyId);
      expect(result.colonyName, 'pGFP_C1');
      expect(result.plasmidId, plasmidId);
      expect(result.plasmidName, 'pGFP');
    });

    test('returns null when sample does not exist', () async {
      final result = await lineageQueryDao.getPrepLineage(999999);
      expect(result, isNull);
    });

    test('returns null when sample is not prep type', () async {
      final plasmidId = await _insertPlasmid(
        plasmidsDao,
        name: 'pGFP',
        insertName: 'GFP',
      );

      final colonyId = await _insertSample(
        samplesDao,
        plasmidId: plasmidId,
        parentSampleId: null,
        name: 'pGFP_C1',
        type: SampleType.colony,
      );

      final result = await lineageQueryDao.getPrepLineage(colonyId);
      expect(result, isNull);
    });

    test('returns prep with null colony when parent sample is missing', () async {
      final plasmidId = await _insertPlasmid(
        plasmidsDao,
        name: 'pGFP',
        insertName: 'GFP',
      );

      final prepId = await _insertSample(
        samplesDao,
        plasmidId: plasmidId,
        parentSampleId: 123456,
        name: 'pGFP_P1',
        type: SampleType.prep,
      );

      final result = await lineageQueryDao.getPrepLineage(prepId);

      expect(result, isNotNull);
      expect(result!.prepId, prepId);
      expect(result.prepName, 'pGFP_P1');
      expect(result.colonyId, isNull);
      expect(result.colonyName, isNull);
      expect(result.plasmidId, plasmidId);
      expect(result.plasmidName, 'pGFP');
    });

    test('returns prep with null plasmid when plasmid is missing', () async {
      final prepId = await _insertSample(
        samplesDao,
        plasmidId: 555555,
        parentSampleId: null,
        name: 'orphan_prep',
        type: SampleType.prep,
      );

      final result = await lineageQueryDao.getPrepLineage(prepId);

      expect(result, isNotNull);
      expect(result!.prepId, prepId);
      expect(result.prepName, 'orphan_prep');
      expect(result.colonyId, isNull);
      expect(result.colonyName, isNull);
      expect(result.plasmidId, isNull);
      expect(result.plasmidName, isNull);
    });

    test('returns both colony and plasmid names correctly for another dataset', () async {
      final plasmidId = await _insertPlasmid(
        plasmidsDao,
        name: 'pRFP',
        insertName: 'RFP',
      );

      final colonyId = await _insertSample(
        samplesDao,
        plasmidId: plasmidId,
        parentSampleId: null,
        name: 'pRFP_C7',
        type: SampleType.colony,
      );

      final prepId = await _insertSample(
        samplesDao,
        plasmidId: plasmidId,
        parentSampleId: colonyId,
        name: 'pRFP_P3',
        type: SampleType.prep,
      );

      final result = await lineageQueryDao.getPrepLineage(prepId);

      expect(result, isNotNull);
      expect(result!.prepName, 'pRFP_P3');
      expect(result.colonyName, 'pRFP_C7');
      expect(result.plasmidName, 'pRFP');
    });
  });
}

Future<int> _insertPlasmid(
  PlasmidsDao dao, {
  required String name,
  required String insertName,
}) {
  return dao.insertPlasmid(
    PlasmidsCompanion.insert(
      name: name,
      insertName: insertName,
      vector: const Value(null),
      backbone: const Value(null),
    ),
  );
}

Future<int> _insertSample(
  SamplesDao dao, {
  required int plasmidId,
  required int? parentSampleId,
  required String name,
  required String type,
}) {
  return dao.insertSample(
    SamplesCompanion.insert(
      plasmidId: plasmidId,
      parentSampleId: Value(parentSampleId),
      name: name,
      type: type,
    ),
  );
}