import '../repositories/theme_repository.dart';

class SetTheme {
  final ThemeRepository repository;

  SetTheme(this.repository);

  Future<void> call(bool isDarkMode) {
    return repository.saveTheme(isDarkMode);
  }
}
