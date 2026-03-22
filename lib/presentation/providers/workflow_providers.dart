import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../domain/models/quick_action_result.dart';
import '../../domain/services/quick_action_service.dart';
import 'app_providers.dart';


class QuickActionController extends AsyncNotifier<void> {
  late final QuickActionService _service;

  @override
  Future<void> build() async {
    _service = ref.read(quickActionServiceProvider);
  }

  Future<CloningResult> createCloning({
    required String plasmidName,
    required String insertName,
  }) async {
    state = const AsyncLoading();
    try {
      final result = await _service.createCloning(
        plasmidName: plasmidName,
        insertName: insertName,
      );
      state = const AsyncData(null);
      return result;
    } catch (e, st) {
      state = AsyncError(e, st);
      rethrow;
    }
  }

  Future<TransformationResult> createTransformation({
    required int plasmidId,
    required String sampleName,
  }) async {
    state = const AsyncLoading();
    try {
      final result = await _service.createTransformation(
        plasmidId: plasmidId,
        sampleName: sampleName,
      );
      state = const AsyncData(null);
      return result;
    } catch (e, st) {
      state = AsyncError(e, st);
      rethrow;
    }
  }

  Future<PrepResult> createPrep({
    required int parentSampleId,
    required String sampleName,
  }) async {
    state = const AsyncLoading();
    try {
      final result = await _service.createPrep(
        parentSampleId: parentSampleId,
        sampleName: sampleName,
      );
      state = const AsyncData(null);
      return result;
    } catch (e, st) {
      state = AsyncError(e, st);
      rethrow;
    }
  }
}

final quickActionControllerProvider =
    AsyncNotifierProvider<QuickActionController, void>(
  QuickActionController.new,
);

final quickActionServiceProvider = Provider<QuickActionService>((ref) {
  final db = ref.watch(appDatabaseProvider);
  return QuickActionService(db);
});