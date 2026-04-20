import '../repositories/theme_repository.dart';

class GetSavedTheme {
  final ThemeRepository repository;

  GetSavedTheme(this.repository);

  Future<bool> call() {
    return repository.getSavedTheme();
  }
}
