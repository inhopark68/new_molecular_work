import 'package:drift/drift.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:your_app/core/errors/app_exception.dart';
import 'package:your_app/core/naming/naming_service.dart';
import 'package:your_app/data/local/dao/experiments_dao.dart';
import 'package:your_app/data/local/dao/plasmids_dao.dart';
import 'package:your_app/data/local/dao/samples_dao.dart';
import 'package:your_app/data/local/db/app_database.dart';
import 'package:your_app/domain/constants/experiment_type.dart';
import 'package:your_app/domain/constants/sample_type.dart';
import 'package:your_app/domain/models/quick_action_result.dart';
import 'package:your_app/domain/services/quick_action_service.dart';

import '../../helpers/fake_naming_service.dart';
import '../../helpers/test_database.dart';

void main() {
  late AppDatabase db;
  late PlasmidsDao plasmidsDao;
  late SamplesDao samplesDao;
  late ExperimentsDao experimentsDao;
  late NamingService namingService;
  late QuickActionService service;

  setUp(() {
    db = createTestDatabase();
    plasmidsDao = PlasmidsDao(db);
    samplesDao = SamplesDao(db);
    experimentsDao = ExperimentsDao(db);
    namingService = FakeNamingService();

    service = QuickActionService(
      db,
      namingService,
      plasmidsDao,
      samplesDao,
      experimentsDao,
    );
  });

  tearDown(() async {
    await db.close();
  });

  group('createCloning', () {
    test('creates plasmid and experiment with fallback plasmid name', () async {
      final CloningResult result = await service.createCloning(
        experimentName: 'Clone GFP',
        insertName: 'GFP',
      );

      expect(result.experimentId, greaterThan(0));
      expect(result.plasmidId, greaterThan(0));

      final plasmid = await plasmidsDao.getById(result.plasmidId);
      expect(plasmid, isNotNull);
      expect(plasmid!.name, 'pGFP');
      expect(plasmid.insertName, 'GFP');

      final experiment = await experimentsDao.getById(result.experimentId);
      expect(experiment, isNotNull);
      expect(experiment!.name, 'Clone GFP');
      expect(experiment.type, ExperimentType.cloning);
      expect(experiment.plasmidId, result.plasmidId);
    });

    test('uses explicit plasmid name when provided', () async {
      final CloningResult result = await service.createCloning(
        experimentName: 'Clone GFP',
        insertName: 'GFP',
        plasmidName: 'pCustomGFP',
      );

      final plasmid = await plasmidsDao.getById(result.plasmidId);
      expect(plasmid, isNotNull);
      expect(plasmid!.name, 'pCustomGFP');
    });

    test('trims input values', () async {
      final CloningResult result = await service.createCloning(
        experimentName: '  Clone GFP  ',
        insertName: '  GFP  ',
        plasmidName: '  pTrimmed  ',
      );

      final plasmid = await plasmidsDao.getById(result.plasmidId);
      final experiment = await experimentsDao.getById(result.experimentId);

      expect(plasmid, isNotNull);
      expect(experiment, isNotNull);
      expect(plasmid!.name, 'pTrimmed');
      expect(plasmid.insertName, 'GFP');
      expect(experiment!.name, 'Clone GFP');
    });

    test('throws when experiment name is empty', () async {
      expect(
        () => service.createCloning(
          experimentName: '   ',
          insertName: 'GFP',
        ),
        throwsA(
          isA<AppException>().having(
            (e) => e.message,
            'message',
            'Experiment name cannot be empty',
          ),
        ),
      );
    });

    test('throws when insert name is empty', () async {
      expect(
        () => service.createCloning(
          experimentName: 'Clone GFP',
          insertName: '   ',
        ),
        throwsA(
          isA<AppException>().having(
            (e) => e.message,
            'message',
            'Insert name cannot be empty',
          ),
        ),
      );
    });
  });

  group('createTransformation', () {
    test('creates experiment and colony sample with fallback colony name', () async {
      final plasmidId = await _insertPlasmid(
        plasmidsDao,
        name: 'pGFP',
        insertName: 'GFP',
      );

      final TransformationResult result = await service.createTransformation(
        experimentName: 'Transform pGFP',
        plasmidId: plasmidId,
      );

      expect(result.experimentId, greaterThan(0));
      expect(result.colonySampleId, greaterThan(0));

      final experiment = await experimentsDao.getById(result.experimentId);
      expect(experiment, isNotNull);
      expect(experiment!.name, 'Transform pGFP');
      expect(experiment.type, ExperimentType.transformation);
      expect(experiment.plasmidId, plasmidId);

      final colony = await samplesDao.getById(result.colonySampleId);
      expect(colony, isNotNull);
      expect(colony!.name, 'pGFP_C1');
      expect(colony.type, SampleType.colony);
      expect(colony.plasmidId, plasmidId);
      expect(colony.parentSampleId, isNull);
    });

    test('uses explicit colony name when provided', () async {
      final plasmidId = await _insertPlasmid(
        plasmidsDao,
        name: 'pGFP',
        insertName: 'GFP',
      );

      final TransformationResult result = await service.createTransformation(
        experimentName: 'Transform pGFP',
        plasmidId: plasmidId,
        colonyName: 'MyColony1',
      );

      final colony = await samplesDao.getById(result.colonySampleId);
      expect(colony, isNotNull);
      expect(colony!.name, 'MyColony1');
    });

    test('throws when plasmid does not exist', () async {
      expect(
        () => service.createTransformation(
          experimentName: 'Transform missing',
          plasmidId: 999999,
        ),
        throwsA(
          isA<AppException>().having(
            (e) => e.message,
            'message',
            'Plasmid 999999 not found',
          ),
        ),
      );
    });

    test('throws when experiment name is empty', () async {
      final plasmidId = await _insertPlasmid(
        plasmidsDao,
        name: 'pGFP',
        insertName: 'GFP',
      );

      expect(
        () => service.createTransformation(
          experimentName: '   ',
          plasmidId: plasmidId,
        ),
        throwsA(
          isA<AppException>().having(
            (e) => e.message,
            'message',
            'Experiment name cannot be empty',
          ),
        ),
      );
    });
  });

  group('createPrep', () {
    test('creates experiment and prep sample with fallback prep name', () async {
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

      final PrepResult result = await service.createPrep(
        experimentName: 'Prep pGFP',
        plasmidId: plasmidId,
        colonySampleId: colonyId,
      );

      expect(result.experimentId, greaterThan(0));
      expect(result.prepSampleId, greaterThan(0));

      final experiment = await experimentsDao.getById(result.experimentId);
      expect(experiment, isNotNull);
      expect(experiment!.name, 'Prep pGFP');
      expect(experiment.type, ExperimentType.prep);
      expect(experiment.plasmidId, plasmidId);

      final prep = await samplesDao.getById(result.prepSampleId);
      expect(prep, isNotNull);
      expect(prep!.name, 'pGFP_P1');
      expect(prep.type, SampleType.prep);
      expect(prep.plasmidId, plasmidId);
      expect(prep.parentSampleId, colonyId);
    });

    test('uses explicit prep name when provided', () async {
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

      final PrepResult result = await service.createPrep(
        experimentName: 'Prep pGFP',
        plasmidId: plasmidId,
        colonySampleId: colonyId,
        prepName: 'Prep-001',
      );

      final prep = await samplesDao.getById(result.prepSampleId);
      expect(prep, isNotNull);
      expect(prep!.name, 'Prep-001');
    });

    test('throws when plasmid does not exist', () async {
      expect(
        () => service.createPrep(
          experimentName: 'Prep missing',
          plasmidId: 999999,
          colonySampleId: 1,
        ),
        throwsA(
          isA<AppException>().having(
            (e) => e.message,
            'message',
            'Plasmid 999999 not found',
          ),
        ),
      );
    });

    test('throws when colony sample does not exist', () async {
      final plasmidId = await _insertPlasmid(
        plasmidsDao,
        name: 'pGFP',
        insertName: 'GFP',
      );

      expect(
        () => service.createPrep(
          experimentName: 'Prep pGFP',
          plasmidId: plasmidId,
          colonySampleId: 999999,
        ),
        throwsA(
          isA<AppException>().having(
            (e) => e.message,
            'message',
            'Sample 999999 not found',
          ),
        ),
      );
    });

    test('throws when colony sample belongs to different plasmid', () async {
      final plasmidId1 = await _insertPlasmid(
        plasmidsDao,
        name: 'pGFP',
        insertName: 'GFP',
      );

      final plasmidId2 = await _insertPlasmid(
        plasmidsDao,
        name: 'pRFP',
        insertName: 'RFP',
      );

      final colonyId = await _insertSample(
        samplesDao,
        plasmidId: plasmidId2,
        parentSampleId: null,
        name: 'pRFP_C1',
        type: SampleType.colony,
      );

      expect(
        () => service.createPrep(
          experimentName: 'Prep invalid',
          plasmidId: plasmidId1,
          colonySampleId: colonyId,
        ),
        throwsA(
          isA<AppException>().having(
            (e) => e.message,
            'message',
            'Colony sample does not belong to plasmid $plasmidId1',
          ),
        ),
      );
    });

    test('throws when sample is not colony type', () async {
      final plasmidId = await _insertPlasmid(
        plasmidsDao,
        name: 'pGFP',
        insertName: 'GFP',
      );

      final prepLikeSampleId = await _insertSample(
        samplesDao,
        plasmidId: plasmidId,
        parentSampleId: null,
        name: 'pGFP_P0',
        type: SampleType.prep,
      );

      expect(
        () => service.createPrep(
          experimentName: 'Prep invalid',
          plasmidId: plasmidId,
          colonySampleId: prepLikeSampleId,
        ),
        throwsA(
          isA<AppException>().having(
            (e) => e.message,
            'message',
            'Sample $prepLikeSampleId is not a colony sample',
          ),
        ),
      );
    });

    test('throws when experiment name is empty', () async {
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

      expect(
        () => service.createPrep(
          experimentName: '   ',
          plasmidId: plasmidId,
          colonySampleId: colonyId,
        ),
        throwsA(
          isA<AppException>().having(
            (e) => e.message,
            'message',
            'Experiment name cannot be empty',
          ),
        ),
      );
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