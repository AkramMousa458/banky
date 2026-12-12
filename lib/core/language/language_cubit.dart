import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:banky/core/language/app_translations.dart';
import 'package:banky/core/services/api_service.dart';
import 'package:banky/core/utils/local_storage.dart';
import 'package:banky/core/utils/service_locator.dart';

class LanguageCubit extends Cubit<Locale> {
  final LocalStorage localStorage;

  LanguageCubit({required this.localStorage, required Locale initialLocale})
    : super(initialLocale);

  /// Sets the language to Arabic
  Future<void> setArabic() async {
    if (!isClosed) emit(const Locale('ar', ''));
    await localStorage.saveLanguage('ar');
    locator<ApiService>().updateLanguage('ar');
  }

  /// Sets the language to English
  Future<void> setEnglish() async {
    if (!isClosed) emit(const Locale('en', ''));
    await localStorage.saveLanguage('en');
    locator<ApiService>().updateLanguage('en');
  }

  /// Toggles between Arabic and English
  Future<void> toggleLanguage() async {
    if (state.languageCode == 'ar') {
      await setEnglish();
    } else {
      await setArabic();
    }
  }

  /// Gets the initial locale from storage or device settings
  static Future<Locale> getInitialLocale(LocalStorage localStorage) async {
    final savedLanguage = localStorage.language;
    if (savedLanguage == 'ar') {
      return const Locale('ar', '');
    }
    if (savedLanguage == 'en') {
      return const Locale('en', '');
    }
    // Default to English if no saved preference
    return const Locale('ar', '');
  }

  /// Gets the initial locale from storage or device settings
  String getLanguage(context) {
    return LocalizedApp.of(context).delegate.currentLocale.languageCode;
  }
}
