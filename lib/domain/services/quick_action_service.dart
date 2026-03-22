import 'package:drift/drift.dart' as drift;

import '../../core/errors/app_exception.dart';
import '../../data/local/dao/experiments_dao.dart';
import '../../data/local/dao/plasmids_dao.dart';
import '../../data/local/dao/samples_dao.dart';
import '../../data/local/db/app_database.dart';
import '../models/quick_action_result.dart';

class QuickActionService {
  final AppDatabase db;

  QuickActionService(this.db);

  Future<CloningResult> createCloning({
    required String plasmidName,
    required String insertName,
  }) async {
    try {
      final plasmidsDao = PlasmidsDao(db);
      final experimentsDao = ExperimentsDao(db);

      final plasmidId = await plasmidsDao.insertPlasmid(
        PlasmidsCompanion.insert(
          name: plasmidName,
          insertName: insertName,
        ),
      );

      final experimentId = await experimentsDao.insertExperiment(
        ExperimentsCompanion.insert(
          name: '$plasmidName cloning',
          type: 'cloning',
          plasmidId: drift.Value(plasmidId),
        ),
      );

      return CloningResult(
        plasmidId: plasmidId,
        experimentId: experimentId,
        plasmidName: plasmidName,
        insertName: insertName,
      );
    } catch (e) {
      throw AppException('클로닝 생성 중 오류가 발생했습니다: $e');
    }
  }

  Future<TransformationResult> createTransformation({
    required int plasmidId,
    required String sampleName,
  }) async {
    try {
      final experimentsDao = ExperimentsDao(db);
      final samplesDao = SamplesDao(db);

      final experimentId = await experimentsDao.insertExperiment(
        ExperimentsCompanion.insert(
          name: '$sampleName transformation',
          type: 'transformation',
          plasmidId: drift.Value(plasmidId),
        ),
      );

      final sampleId = await samplesDao.insertSample(
        SamplesCompanion.insert(
          plasmidId: plasmidId,
          name: sampleName,
          type: 'colony',
        ),
      );

      return TransformationResult(
        experimentId: experimentId,
        sampleId: sampleId,
        plasmidId: plasmidId,
        sampleName: sampleName,
      );
    } catch (e) {
      throw AppException('Transformation 생성 중 오류가 발생했습니다: $e');
    }
  }

  Future<PrepResult> createPrep({
    required int parentSampleId,
    required String sampleName,
  }) async {
    try {
      final experimentsDao = ExperimentsDao(db);
      final samplesDao = SamplesDao(db);

      final parent = await samplesDao.getSampleById(parentSampleId);
      if (parent == null) {
        throw AppException('부모 샘플을 찾을 수 없습니다.');
      }

      final experimentId = await experimentsDao.insertExperiment(
        ExperimentsCompanion.insert(
          name: '$sampleName prep',
          type: 'prep',
          plasmidId: drift.Value(parent.plasmidId),
        ),
      );

      final sampleId = await samplesDao.insertSample(
        SamplesCompanion.insert(
          plasmidId: parent.plasmidId,
          parentSampleId: drift.Value(parentSampleId),
          name: sampleName,
          type: 'prep',
        ),
      );

      return PrepResult(
        experimentId: experimentId,
        sampleId: sampleId,
        parentSampleId: parentSampleId,
        sampleName: sampleName,
      );
    } catch (e) {
      if (e is AppException) rethrow;
      throw AppException('Prep 생성 중 오류가 발생했습니다: $e');
    }
  }
}