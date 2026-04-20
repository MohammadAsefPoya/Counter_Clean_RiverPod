import '../../domain/repositories/theme_repository.dart';
import '../datasources/theme_local_data_source.dart';

class ThemeRepositoryImpl implements ThemeRepository {
  final ThemeLocalDataSource localDataSource;

  ThemeRepositoryImpl(this.localDataSource);

  @override
  Future<bool> getSavedTheme() {
    return localDataSource.getSavedTheme();
  }

  @override
  Future<void> saveTheme(bool isDarkMode) {
    return localDataSource.saveTheme(isDarkMode);
  }
}
