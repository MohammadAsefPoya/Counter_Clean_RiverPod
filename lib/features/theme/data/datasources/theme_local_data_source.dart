import 'package:shared_preferences/shared_preferences.dart';

abstract class ThemeLocalDataSource {
  Future<bool> getSavedTheme();
  Future<void> saveTheme(bool isDarkMode);
}

class ThemeLocalDataSourceImpl implements ThemeLocalDataSource {
  static const String themeKey = 'is_dark_mode';

  final SharedPreferences sharedPreferences;

  ThemeLocalDataSourceImpl(this.sharedPreferences);

  @override
  Future<bool> getSavedTheme() async {
    return sharedPreferences.getBool(themeKey) ?? false;
  }

  @override
  Future<void> saveTheme(bool isDarkMode) async {
    await sharedPreferences.setBool(themeKey, isDarkMode);
  }
}
