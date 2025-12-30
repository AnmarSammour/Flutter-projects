import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

final languagePersistenceProvider =
    StateNotifierProvider<LanguagePersistenceNotifier, Locale>((ref) {
  return LanguagePersistenceNotifier();
});

class LanguagePersistenceNotifier extends StateNotifier<Locale> {
  static const String _languageKey = 'app_language';
  late final SharedPreferences _prefs;
  
  LanguagePersistenceNotifier() : super(const Locale('ar')) {
    _initializeLanguage();
  }

  Future<void> _initializeLanguage() async {
    try {
      _prefs = await SharedPreferences.getInstance();
      final savedLanguage = _prefs.getString(_languageKey) ?? 'ar';
      state = Locale(savedLanguage);
    } catch (e) {
      print('Error initializing language: $e');
      state = const Locale('ar');
    }
  }

  Future<void> setLanguage(String languageCode) async {
    try {
      await _prefs.setString(_languageKey, languageCode);
      state = Locale(languageCode);
    } catch (e) {
      print('Error setting language: $e');
    }
  }

  String get currentLanguageCode => state.languageCode;

  bool get isArabic => state.languageCode == 'ar';

  bool get isEnglish => state.languageCode == 'en';
}
