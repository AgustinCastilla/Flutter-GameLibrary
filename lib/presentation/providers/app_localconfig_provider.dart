
import 'package:flutter_riverpod/legacy.dart';
import 'package:parcial_1/models/local_config.dart';
import 'package:shared_preferences/shared_preferences.dart';

final appConfigProvider = StateNotifierProvider<AppConfigNotifier, LocalConfig>((
  ref,
) {
  return AppConfigNotifier();
});

class AppConfigNotifier extends StateNotifier<LocalConfig> {
  AppConfigNotifier() : super(LocalConfig(colorIndex: 8, darkMode: true, listPaging: 10));

  final SharedPreferencesAsync asyncPrefs = SharedPreferencesAsync();

  Future<void> setThemeColor(int colorIndex) async {
    state = state.copyWith(colorIndex: colorIndex);
    await asyncPrefs.setInt('config_colorindex', colorIndex);
  }

  Future<void> setDarkMode(bool isDark) async {
    state = state.copyWith(darkMode: isDark);
    await asyncPrefs.setBool('config_darkmode', isDark);
  }

  Future<void> increaseListPaging() async {
    state.listPaging ++;
    if(state.listPaging > 50) {
      state.listPaging = 50;
    }
    await asyncPrefs.setInt('config_listpaging', state.listPaging);
  }

  Future<void> decreaseListPaging() async {
    state.listPaging --;
    if(state.listPaging < 5) {
      state.listPaging = 5;
    }
    await asyncPrefs.setInt('config_listpaging', state.listPaging);
  }

  Future<void> loadConfig() async {
    final int? savedColorIndex = await asyncPrefs.getInt('config_colorindex');
    final bool? savedDarkMode = await asyncPrefs.getBool('config_darkmode');
    final int? savedListPaging = await asyncPrefs.getInt('config_listpaging');
    state = state.copyWith(
      colorIndex: (savedColorIndex == null) ? defaultLocalConfig.colorIndex : savedColorIndex,
      darkMode: (savedDarkMode == null) ? defaultLocalConfig.darkMode : savedDarkMode,
      listPaging: (savedListPaging == null) ? defaultLocalConfig.listPaging : savedListPaging,
    );
  }

}
