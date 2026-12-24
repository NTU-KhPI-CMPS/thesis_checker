import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:thesis_checker/core/constants/available_check_types.dart';
import 'package:thesis_checker/models/check_type_info.dart';
import 'package:thesis_checker/models/application_localization.dart';

/// Manages application settings
class ApplicationPreferencesRepository {
  final SharedPreferences _prefs;

  final String _themeKey = 'theme';
  final String _localizationKey = 'localization';
  final String _selectedCheckCategoriesKey = 'selected_check_categories';

  const ApplicationPreferencesRepository(this._prefs);

  Future<void> saveApplicationTheme(ThemeMode theme) async {
    String themeStringValue = _mapThemeModeToString(theme);
    await _prefs.setString(_themeKey, themeStringValue);
  }

  Future<void> saveSelectedCheckCategories(Set<CheckCategory> categories) async {
    await _prefs.setStringList(
      _selectedCheckCategoriesKey,
      categories.map((category) => category.name).toList(),
    );
  }

  Set<CheckCategory> getSelectedCheckCategories() {
    final saved = _prefs.getStringList(_selectedCheckCategoriesKey);
    if (saved == null) {
      return AvailableCheckTypes.checkTypes
        .map((check) => check.category)
        .toSet();
    }

    return saved.map((name) => CheckCategory.values.byName(name)).toSet();
  }

  ThemeMode getApplicationTheme() {
    return _mapStringToThemeMode(_prefs.getString(_themeKey));
  }

  Future<void> saveApplicationLocalization(
    ApplicationLocalization localization,
  ) async {
    await _prefs.setString(
      _localizationKey,
      localization.locale.toLanguageTag(),
    );
  }

  ApplicationLocalization getApplicationLocalization() {
    String? tag = _prefs.getString(_localizationKey);

    return ApplicationLocalization.values.firstWhere(
      (l) => l.locale.toLanguageTag() == tag,
      orElse: () => ApplicationLocalization.ukrainian,
    );
  }

  ThemeMode _mapStringToThemeMode(String? theme) {
    if (theme == ThemeMode.light.name) {
      return ThemeMode.light;
    } else if (theme == ThemeMode.dark.name) {
      return ThemeMode.dark;
    } else {
      return ThemeMode.system;
    }
  }

  String _mapThemeModeToString(ThemeMode? theme) {
    if (theme == ThemeMode.light) {
      return ThemeMode.light.name;
    } else if (theme == ThemeMode.dark) {
      return ThemeMode.dark.name;
    } else {
      return ThemeMode.system.name;
    }
  }
}
