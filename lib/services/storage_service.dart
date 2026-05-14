import 'package:hive/hive.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import '../models/user_profile.dart';

class StorageService {
  final _secureStorage = const FlutterSecureStorage();
  final String _profileBoxName = 'userProfileBox';

  Future<void> saveProfile(UserProfile profile) async {
    if (!Hive.isBoxOpen(_profileBoxName)) return;
    final box = Hive.box<UserProfile>(_profileBoxName);
    await box.put('current_user', profile);
  }

  UserProfile? getProfile() {
    if (!Hive.isBoxOpen(_profileBoxName)) return null;
    final box = Hive.box<UserProfile>(_profileBoxName);
    return box.get('current_user');
  }

  Future<void> clearProfile() async {
    if (!Hive.isBoxOpen(_profileBoxName)) return;
    final box = Hive.box<UserProfile>(_profileBoxName);
    await box.delete('current_user');
  }

  Future<void> saveToken(String token) async {
    await _secureStorage.write(key: 'auth_token', value: token);
  }

  Future<String?> getToken() async {
    return await _secureStorage.read(key: 'auth_token');
  }

  Future<void> deleteToken() async {
    await _secureStorage.delete(key: 'auth_token');
  }
}