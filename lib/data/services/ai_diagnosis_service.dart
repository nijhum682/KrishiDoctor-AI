import 'dart:async';
import 'dart:math';
import '../../core/constants/crop_data.dart';
import '../models/crop_disease_model.dart';

class AiDiagnosisService {
  final Random _random = Random();

  /// Simulates AI Computer Vision leaf analysis and diagnosis
  Future<DiseaseDiagnosis> analyzeCropImage({
    required String? imagePath,
    String? selectedCropId,
    String? targetDiseaseHint,
  }) async {
    // Simulate AI Vision Neural Network inference time
    await Future.delayed(const Duration(milliseconds: 1400));

    List<DiseaseDiagnosis> pool = CropDatabase.sampleDiagnoses;
    
    if (selectedCropId != null && selectedCropId.isNotEmpty) {
      final cropFiltered = pool.where((d) => d.cropId == selectedCropId).toList();
      if (cropFiltered.isNotEmpty) {
        pool = cropFiltered;
      }
    }

    if (targetDiseaseHint != null) {
      final hintMatch = pool.where((d) => d.id == targetDiseaseHint).toList();
      if (hintMatch.isNotEmpty) {
        final match = hintMatch.first;
        final conf = 0.92 + (_random.nextDouble() * 0.07);
        return DiseaseDiagnosis(
          id: match.id,
          cropId: match.cropId,
          cropNameBn: match.cropNameBn,
          diseaseNameBn: match.diseaseNameBn,
          diseaseNameEn: match.diseaseNameEn,
          scientificName: match.scientificName,
          confidence: double.parse(conf.toStringAsFixed(2)),
          severity: match.severity,
          descriptionBn: match.descriptionBn,
          symptomsBn: match.symptomsBn,
          causesBn: match.causesBn,
          organicRemediesBn: match.organicRemediesBn,
          chemicalPesticides: match.chemicalPesticides,
          preventiveTipsBn: match.preventiveTipsBn,
          imagePath: imagePath,
          timestamp: DateTime.now(),
        );
      }
    }

    final selected = pool[_random.nextInt(pool.length)];
    final conf = 0.90 + (_random.nextDouble() * 0.09);

    return DiseaseDiagnosis(
      id: selected.id,
      cropId: selected.cropId,
      cropNameBn: selected.cropNameBn,
      diseaseNameBn: selected.diseaseNameBn,
      diseaseNameEn: selected.diseaseNameEn,
      scientificName: selected.scientificName,
      confidence: double.parse(conf.toStringAsFixed(2)),
      severity: selected.severity,
      descriptionBn: selected.descriptionBn,
      symptomsBn: selected.symptomsBn,
      causesBn: selected.causesBn,
      organicRemediesBn: selected.organicRemediesBn,
      chemicalPesticides: selected.chemicalPesticides,
      preventiveTipsBn: selected.preventiveTipsBn,
      imagePath: imagePath,
      timestamp: DateTime.now(),
    );
  }
}
