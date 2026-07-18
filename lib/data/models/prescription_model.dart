import 'crop_disease_model.dart';

class PrescriptionModel {
  final String prescriptionId;
  final String farmerName;
  final String phone;
  final String location;
  final DiseaseDiagnosis diagnosis;
  final DateTime createdAt;
  final String doctorNotes;

  PrescriptionModel({
    required this.prescriptionId,
    this.farmerName = 'কৃষক ভাই',
    this.phone = '',
    this.location = 'বাংলাদেশ',
    required this.diagnosis,
    DateTime? createdAt,
    this.doctorNotes = 'প্রয়োজনে স্থানীয় কৃষি কর্মকর্তার পরামর্শ নিন। স্প্রে করার সময় মুখে মাস্ক ব্যবহার করুন।',
  }) : createdAt = createdAt ?? DateTime.now();

  Map<String, dynamic> toJson() => {
    'prescriptionId': prescriptionId,
    'farmerName': farmerName,
    'phone': phone,
    'location': location,
    'diagnosis': diagnosis.toJson(),
    'createdAt': createdAt.toIso8601String(),
    'doctorNotes': doctorNotes,
  };

  factory PrescriptionModel.fromJson(Map<String, dynamic> json) => PrescriptionModel(
    prescriptionId: json['prescriptionId'] ?? '',
    farmerName: json['farmerName'] ?? 'কৃষক ভাই',
    phone: json['phone'] ?? '',
    location: json['location'] ?? 'বাংলাদেশ',
    diagnosis: DiseaseDiagnosis.fromJson(json['diagnosis']),
    createdAt: DateTime.tryParse(json['createdAt'] ?? '') ?? DateTime.now(),
    doctorNotes: json['doctorNotes'] ?? '',
  );
}
