import 'package:get/get.dart';
import 'package:d360captain/utils/app_constants.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ThemeController extends GetxController {
  final SharedPreferences sharedPreferences;
  ThemeController({required this.sharedPreferences}) {
    _loadCurrentTheme();
  }

  // Default true so dark mode is active immediately — even before
  // SharedPreferences resolves on the very first frame of a hot restart.
  bool _darkTheme = true;
  bool get darkTheme => _darkTheme;

  void toggleTheme() {
    _darkTheme = !_darkTheme;
    sharedPreferences.setBool(AppConstants.theme, _darkTheme);
    update();
  }

  void _loadCurrentTheme() {
    // Synchronous read — SharedPreferences is already initialised by the time
    // ThemeController is created (it's injected after await in main.dart).
    _darkTheme = sharedPreferences.getBool(AppConstants.theme) ?? true;
    update();
  }
}
