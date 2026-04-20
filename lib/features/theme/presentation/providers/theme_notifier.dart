import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../domain/usecases/get_saved_theme.dart';
import '../../domain/usecases/set_theme.dart';

class ThemeNotifier extends StateNotifier<bool> {
  final GetSavedTheme getSavedTheme;
  final SetTheme setTheme;

  ThemeNotifier({required this.getSavedTheme, required this.setTheme})
    : super(false);

  Future<void> loadTheme() async {
    state = await getSavedTheme();
  }

  Future<void> toggleTheme() async {
    final newValue = !state;
    state = newValue;
    await setTheme(newValue);
  }
}
