import 'package:shared_preferences/shared_preferences.dart';

class SettingsService {
  SettingsService._();
  static final SettingsService instance = SettingsService._();

  bool showArchived = false;
  bool sortByStreak = false;
  bool confirmBeforeDelete = true;
  String defaultCategory = 'General';

  Future<void> load() async {
    final prefs = await SharedPreferences.getInstance();
    showArchived = prefs.getBool('show_archived') ?? false;
    sortByStreak = prefs.getBool('sort_by_streak') ?? false;
    confirmBeforeDelete = prefs.getBool('confirm_delete') ?? true;
    defaultCategory = prefs.getString('default_category') ?? 'General';
  }

  Future<void> save() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('show_archived', showArchived);
    await prefs.setBool('sort_by_streak', sortByStreak);
    await prefs.setBool('confirm_delete', confirmBeforeDelete);
    await prefs.setString('default_category', defaultCategory);
  }
}
