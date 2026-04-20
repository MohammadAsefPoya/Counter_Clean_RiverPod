import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../features/counter/data/repositories/counter_repository_impl.dart';
import '../../features/counter/domain/repositories/counter_repository.dart';
import '../../features/counter/domain/usecases/decrement_counter.dart';
import '../../features/counter/domain/usecases/get_counter.dart';
import '../../features/counter/domain/usecases/increment_counter.dart';
import '../../features/counter/domain/usecases/reset_counter.dart';
import '../../features/counter/presentation/providers/counter_notifier.dart';

import '../../features/theme/data/datasources/theme_local_data_source.dart';
import '../../features/theme/data/repositories/theme_repository_impl.dart';
import '../../features/theme/domain/repositories/theme_repository.dart';
import '../../features/theme/domain/usecases/get_saved_theme.dart';
import '../../features/theme/domain/usecases/set_theme.dart';
import '../../features/theme/presentation/providers/theme_notifier.dart';

final sharedPreferencesProvider = Provider<SharedPreferences>((ref) {
  throw UnimplementedError('Initialize SharedPreferences before overriding.');
});

final counterRepositoryProvider = Provider<CounterRepository>((ref) {
  return CounterRepositoryImpl();
});

final getCounterProvider = Provider<GetCounter>((ref) {
  return GetCounter(ref.read(counterRepositoryProvider));
});

final incrementCounterProvider = Provider<IncrementCounter>((ref) {
  return IncrementCounter(ref.read(counterRepositoryProvider));
});

final decrementCounterProvider = Provider<DecrementCounter>((ref) {
  return DecrementCounter(ref.read(counterRepositoryProvider));
});

final resetCounterProvider = Provider<ResetCounter>((ref) {
  return ResetCounter(ref.read(counterRepositoryProvider));
});

final counterNotifierProvider = StateNotifierProvider<CounterNotifier, int>((
  ref,
) {
  return CounterNotifier(
    getCounter: ref.read(getCounterProvider),
    incrementCounter: ref.read(incrementCounterProvider),
    decrementCounter: ref.read(decrementCounterProvider),
    resetCounter: ref.read(resetCounterProvider),
  );
});

final themeLocalDataSourceProvider = Provider<ThemeLocalDataSource>((ref) {
  return ThemeLocalDataSourceImpl(ref.read(sharedPreferencesProvider));
});

final themeRepositoryProvider = Provider<ThemeRepository>((ref) {
  return ThemeRepositoryImpl(ref.read(themeLocalDataSourceProvider));
});

final getSavedThemeProvider = Provider<GetSavedTheme>((ref) {
  return GetSavedTheme(ref.read(themeRepositoryProvider));
});

final setThemeProvider = Provider<SetTheme>((ref) {
  return SetTheme(ref.read(themeRepositoryProvider));
});

final themeNotifierProvider = StateNotifierProvider<ThemeNotifier, bool>((ref) {
  return ThemeNotifier(
    getSavedTheme: ref.read(getSavedThemeProvider),
    setTheme: ref.read(setThemeProvider),
  )..loadTheme();
});
