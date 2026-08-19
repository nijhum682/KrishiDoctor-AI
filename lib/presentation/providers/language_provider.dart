import 'package:flutter/material.dart';
import '../../core/constants/app_translations.dart';
import '../../data/services/storage_service.dart';

class LanguageProvider extends ChangeNotifier {
  final StorageService _storage = StorageService();
  AppLanguage _currentLanguage = AppLanguage.bangla;

  AppLanguage get currentLanguage => _currentLanguage;
  bool get isBangla => _currentLanguage == AppLanguage.bangla;
  bool get isEnglish => _currentLanguage == AppLanguage.english;
  String get languageCode => isBangla ? 'bn' : 'en';

  LanguageProvider() {
    _loadSavedLanguage();
  }

  Future<void> _loadSavedLanguage() async {
    final langCode = await _storage.getLanguage();
    if (langCode == 'en') {
      _currentLanguage = AppLanguage.english;
    } else {
      _currentLanguage = AppLanguage.bangla;
    }
    notifyListeners();
  }

  Future<void> setLanguage(AppLanguage lang) async {
    if (_currentLanguage == lang) return;
    _currentLanguage = lang;
    notifyListeners();
    await _storage.saveLanguage(lang == AppLanguage.english ? 'en' : 'bn');
  }

  Future<void> toggleLanguage() async {
    final newLang = isBangla ? AppLanguage.english : AppLanguage.bangla;
    await setLanguage(newLang);
  }

  String tr(String key) {
    return AppTranslations.get(key, _currentLanguage);
  }
}
