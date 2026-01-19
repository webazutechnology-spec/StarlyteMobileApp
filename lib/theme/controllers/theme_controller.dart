import 'package:flutter/material.dart';
import 'package:flutter_sixvalley_ecommerce/utill/app_constants.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ThemeController with ChangeNotifier {
  final SharedPreferences? sharedPreferences;
  ThemeController({required this.sharedPreferences}) {
    _loadCurrentTheme();
  }

  bool _darkTheme = false;
  bool get darkTheme => _darkTheme;

  void toggleTheme() {
    _darkTheme = !_darkTheme;
    sharedPreferences!.setBool(AppConstants.theme, _darkTheme);
    notifyListeners();
  }

  void _loadCurrentTheme() async {
    _darkTheme = sharedPreferences!.getBool(AppConstants.theme) ?? false;
    // NEW: Load colors from SharedPreferences (with orange as fallback default)
    selectedPrimaryColor = _colorFromString(
      sharedPreferences!.getString(AppConstants.primaryColorKey) ?? 'orange',
    );
    selectedSecondaryColor = _colorFromString(
      sharedPreferences!.getString(AppConstants.secondaryColorKey) ?? 'orange',
    );
    notifyListeners();
  }

  Color? selectedPrimaryColor;
  Color? selectedSecondaryColor;

  void setThemeColor({Color? primaryColor, Color? secondaryColor}) {
    if (primaryColor != null) {
      selectedPrimaryColor = primaryColor;
      // NEW: Persist primary color as hex string (e.g., '#FFA500' for orange)
      sharedPreferences!.setString(
          AppConstants.primaryColorKey, _colorToString(primaryColor));
    }
    if (secondaryColor != null) {
      selectedSecondaryColor = secondaryColor;
      // NEW: Persist secondary color as hex string
      sharedPreferences!.setString(
          AppConstants.secondaryColorKey, _colorToString(secondaryColor));
    }
    notifyListeners(); // Rebuild UI
  }

  Color _colorFromString(String colorString) {
    if (colorString == 'orange') return Colors.orange; // Default fallback
    if (colorString == 'deepOrange')
      return Colors.deepOrange; // Optional dark variant
    // Parse hex (e.g., '#FFA500' or '0xFFFFA500')
    if (colorString.startsWith('#')) {
      colorString = '0xFF' + colorString.substring(1);
    }
    return Color(int.parse(colorString));
  }

  // NEW: Helper to convert Color to hex string (for saving to SharedPreferences)
  String _colorToString(Color color) {
    return '#${color.value.toRadixString(16).substring(2).toUpperCase()}';
  }
}
