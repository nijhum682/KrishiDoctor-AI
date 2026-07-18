class CropInfo {
  final String id;
  final String nameBn;
  final String nameEn;
  final String icon;
  final String season;
  final List<String> commonDiseases;

  const CropInfo({
    required this.id,
    required this.nameBn,
    required this.nameEn,
    required this.icon,
    required this.season,
    required this.commonDiseases,
  });
}

enum DiseaseSeverity { mild, moderate, severe }

class ChemicalPesticide {
  final String tradeName;
  final String genericName;
  final String dosage;
  final String instructions;
  final String withholdingPeriod;

  const ChemicalPesticide({
    required this.tradeName,
    required this.genericName,
    required this.dosage,
    required this.instructions,
    required this.withholdingPeriod,
  });

  Map<String, dynamic> toJson() => {
    'tradeName': tradeName,
    'genericName': genericName,
    'dosage': dosage,
    'instructions': instructions,
    'withholdingPeriod': withholdingPeriod,
  };

  factory ChemicalPesticide.fromJson(Map<String, dynamic> json) => ChemicalPesticide(
    tradeName: json['tradeName'] ?? '',
    genericName: json['genericName'] ?? '',
    dosage: json['dosage'] ?? '',
    instructions: json['instructions'] ?? '',
    withholdingPeriod: json['withholdingPeriod'] ?? '',
  );
}

class DiseaseDiagnosis {
  final String id;
  final String cropId;
  final String cropNameBn;
  final String cropNameEn;
  final String diseaseNameBn;
  final String diseaseNameEn;
  final String scientificName;
  final double confidence; // e.g. 0.94
  final DiseaseSeverity severity;
  final String descriptionBn;
  final List<String> symptomsBn;
  final List<String> causesBn;
  final List<String> organicRemediesBn;
  final List<ChemicalPesticide> chemicalPesticides;
  final List<String> preventiveTipsBn;
  final String? imagePath;
  final DateTime timestamp;

  DiseaseDiagnosis({
    required this.id,
    required this.cropId,
    required this.cropNameBn,
    this.cropNameEn = '',
    required this.diseaseNameBn,
    required this.diseaseNameEn,
    required this.scientificName,
    required this.confidence,
    required this.severity,
    required this.descriptionBn,
    required this.symptomsBn,
    required this.causesBn,
    required this.organicRemediesBn,
    required this.chemicalPesticides,
    required this.preventiveTipsBn,
    this.imagePath,
    DateTime? timestamp,
  }) : timestamp = timestamp ?? DateTime.now();

  Map<String, dynamic> toJson() => {
    'id': id,
    'cropId': cropId,
    'cropNameBn': cropNameBn,
    'cropNameEn': cropNameEn,
    'diseaseNameBn': diseaseNameBn,
    'diseaseNameEn': diseaseNameEn,
    'scientificName': scientificName,
    'confidence': confidence,
    'severity': severity.name,
    'descriptionBn': descriptionBn,
    'symptomsBn': symptomsBn,
    'causesBn': causesBn,
    'organicRemediesBn': organicRemediesBn,
    'chemicalPesticides': chemicalPesticides.map((p) => p.toJson()).toList(),
    'preventiveTipsBn': preventiveTipsBn,
    'imagePath': imagePath,
    'timestamp': timestamp.toIso8601String(),
  };

  factory DiseaseDiagnosis.fromJson(Map<String, dynamic> json) => DiseaseDiagnosis(
    id: json['id'] ?? '',
    cropId: json['cropId'] ?? '',
    cropNameBn: json['cropNameBn'] ?? '',
    cropNameEn: json['cropNameEn'] ?? '',
    diseaseNameBn: json['diseaseNameBn'] ?? '',
    diseaseNameEn: json['diseaseNameEn'] ?? '',
    scientificName: json['scientificName'] ?? '',
    confidence: (json['confidence'] as num?)?.toDouble() ?? 0.0,
    severity: DiseaseSeverity.values.firstWhere(
      (e) => e.name == json['severity'],
      orElse: () => DiseaseSeverity.moderate,
    ),
    descriptionBn: json['descriptionBn'] ?? '',
    symptomsBn: List<String>.from(json['symptomsBn'] ?? []),
    causesBn: List<String>.from(json['causesBn'] ?? []),
    organicRemediesBn: List<String>.from(json['organicRemediesBn'] ?? []),
    chemicalPesticides: (json['chemicalPesticides'] as List? ?? [])
        .map((e) => ChemicalPesticide.fromJson(e))
        .toList(),
    preventiveTipsBn: List<String>.from(json['preventiveTipsBn'] ?? []),
    imagePath: json['imagePath'],
    timestamp: DateTime.tryParse(json['timestamp'] ?? '') ?? DateTime.now(),
  );
}
