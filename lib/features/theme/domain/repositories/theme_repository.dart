abstract class ThemeRepository {
  Future<bool> getSavedTheme();
  Future<void> saveTheme(bool isDarkMode);
}
