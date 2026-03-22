class CloningResult {
  final int plasmidId;
  final int experimentId;
  final String plasmidName;
  final String insertName;

  CloningResult({
    required this.plasmidId,
    required this.experimentId,
    required this.plasmidName,
    required this.insertName,
  });
}

class TransformationResult {
  final int experimentId;
  final int sampleId;
  final int plasmidId;
  final String sampleName;

  TransformationResult({
    required this.experimentId,
    required this.sampleId,
    required this.plasmidId,
    required this.sampleName,
  });
}

class PrepResult {
  final int experimentId;
  final int sampleId;
  final int parentSampleId;
  final String sampleName;

  PrepResult({
    required this.experimentId,
    required this.sampleId,
    required this.parentSampleId,
    required this.sampleName,
  });
}