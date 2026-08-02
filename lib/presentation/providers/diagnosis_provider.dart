import 'package:flutter/material.dart';
import 'package:uuid/uuid.dart';
import '../../data/models/crop_disease_model.dart';
import '../../data/models/prescription_model.dart';
import '../../data/services/ai_diagnosis_service.dart';
import '../../data/services/storage_service.dart';

enum DiagnosisState { idle, analyzing, success, error }

class DiagnosisProvider with ChangeNotifier {
  final AiDiagnosisService _aiService;
  final StorageService _storageService;
  final Uuid _uuid = const Uuid();

  DiagnosisState _state = DiagnosisState.idle;
  DiseaseDiagnosis? _currentDiagnosis;
  String? _selectedCropId;
  String? _imagePath;
  String? _errorMessage;
  List<PrescriptionModel> _history = [];

  DiagnosisProvider({
    AiDiagnosisService? aiService,
    StorageService? storageService,
  })  : _aiService = aiService ?? AiDiagnosisService(),
        _storageService = storageService ?? StorageService() {
    loadHistory();
  }

  DiagnosisState get state => _state;
  DiseaseDiagnosis? get currentDiagnosis => _currentDiagnosis;
  String? get selectedCropId => _selectedCropId;
  String? get imagePath => _imagePath;
  String? get errorMessage => _errorMessage;
  List<PrescriptionModel> get history => _history;

  void setSelectedCrop(String? cropId) {
    _selectedCropId = cropId;
    notifyListeners();
  }

  void setImagePath(String? path) {
    _imagePath = path;
    notifyListeners();
  }

  Future<bool> analyzeCrop({String? targetDiseaseHint}) async {
    _state = DiagnosisState.analyzing;
    _errorMessage = null;
    notifyListeners();

    try {
      final diagnosis = await _aiService.analyzeCropImage(
        imagePath: _imagePath,
        selectedCropId: _selectedCropId,
        targetDiseaseHint: targetDiseaseHint,
      );

      _currentDiagnosis = diagnosis;
      _state = DiagnosisState.success;
      notifyListeners();
      return true;
    } catch (e) {
      _state = DiagnosisState.error;
      _errorMessage = 'এআই বিশ্লেষণ সম্পন্ন করতে ত্রুটি হয়েছে। অনুগ্রহ করে আবার চেষ্টা করুন।';
      notifyListeners();
      return false;
    }
  }

  Future<void> saveCurrentPrescription({String farmerName = 'কৃষক ভাই', String location = 'বাংলাদেশ'}) async {
    if (_currentDiagnosis == null) return;

    final prescription = PrescriptionModel(
      prescriptionId: 'RX-${_uuid.v4().substring(0, 8).toUpperCase()}',
      farmerName: farmerName,
      location: location,
      diagnosis: _currentDiagnosis!,
      createdAt: DateTime.now(),
    );

    await _storageService.savePrescription(prescription);
    await loadHistory();
  }

  Future<void> loadHistory() async {
    _history = await _storageService.getSavedPrescriptions();
    notifyListeners();
  }

  Future<void> deleteHistoryItem(String prescriptionId) async {
    await _storageService.deletePrescription(prescriptionId);
    await loadHistory();
  }

  void reset() {
    _state = DiagnosisState.idle;
    _currentDiagnosis = null;
    _imagePath = null;
    _errorMessage = null;
    notifyListeners();
  }
}
