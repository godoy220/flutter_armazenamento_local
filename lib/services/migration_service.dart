import 'package:shared_preferences/shared_preferences.dart';
import 'package:hive/hive.dart';
import '../models/user_profile.dart';

class MigrationService {
  static const String _versionKey = 'app_data_version';
  static const int _currentAppVersion = 2;

  Future<void> runMigrationsIfNeeded() async {
    final prefs = await SharedPreferences.getInstance();
    final savedVersion = prefs.getInt(_versionKey) ?? 1;

    if (savedVersion < _currentAppVersion) {
      if (savedVersion == 1 && Hive.isBoxOpen('userProfileBox')) {
        final box = Hive.box<UserProfile>('userProfileBox');
        final profile = box.get('current_user');
        
        if (profile != null && profile.pontuacao == 0) {
          profile.pontuacao = 50; 
          await profile.save();
        }
      }
      await prefs.setInt(_versionKey, _currentAppVersion);
    }
  }
}