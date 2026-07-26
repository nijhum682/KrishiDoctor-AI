import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/prescription_model.dart';
import '../models/subscription_model.dart';

class StorageService {
  static const String _keySubscription = 'krishi_subscription_v1';
  static const String _keyPrescriptions = 'krishi_prescriptions_v1';
  static const String _keyUserName = 'krishi_user_name';
  static const String _keyUserDistrict = 'krishi_user_district';
  static const String _keyLanguage = 'krishi_app_language';

  Future<String> getLanguage() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_keyLanguage) ?? 'bn';
  }

  Future<void> saveLanguage(String langCode) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_keyLanguage, langCode);
  }

  Future<SubscriptionModel> getSubscription() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(_keySubscription);
    if (raw == null) return const SubscriptionModel();
    try {
      return SubscriptionModel.fromJson(jsonDecode(raw));
    } catch (_) {
      return const SubscriptionModel();
    }
  }

  Future<void> saveSubscription(SubscriptionModel sub) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_keySubscription, jsonEncode(sub.toJson()));
  }

  Future<List<PrescriptionModel>> getSavedPrescriptions() async {
    final prefs = await SharedPreferences.getInstance();
    final rawList = prefs.getStringList(_keyPrescriptions) ?? [];
    return rawList.map((str) {
      try {
        return PrescriptionModel.fromJson(jsonDecode(str));
      } catch (_) {
        return null;
      }
    }).whereType<PrescriptionModel>().toList();
  }

  Future<void> savePrescription(PrescriptionModel prescription) async {
    final prefs = await SharedPreferences.getInstance();
    final current = await getSavedPrescriptions();
    current.insert(0, prescription);
    final rawList = current.map((p) => jsonEncode(p.toJson())).toList();
    await prefs.setStringList(_keyPrescriptions, rawList);
  }

  Future<void> deletePrescription(String prescriptionId) async {
    final prefs = await SharedPreferences.getInstance();
    final current = await getSavedPrescriptions();
    current.removeWhere((p) => p.prescriptionId == prescriptionId);
    final rawList = current.map((p) => jsonEncode(p.toJson())).toList();
    await prefs.setStringList(_keyPrescriptions, rawList);
  }

  Future<String> getUserName() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_keyUserName) ?? 'কৃষক ভাই';
  }

  Future<void> saveUserName(String name) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_keyUserName, name);
  }

  Future<String> getUserDistrict() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_keyUserDistrict) ?? 'ঢাকা';
  }

  Future<void> saveUserDistrict(String district) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_keyUserDistrict, district);
  }
}
