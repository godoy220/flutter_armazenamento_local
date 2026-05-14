import 'package:hive/hive.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class StorageService {
  final _secureStorage = const FlutterSecureStorage();
  final String _profileBoxName = 'userProfileBox';

  // --- HIVE: Perfil do Usuário ---
  Future<void> saveProfile(dynamic profile) async {
    final box = Hive.box(_profileBoxName);
    await box.put('current_user', profile);
  }

  dynamic getProfile() {
    final box = Hive.box(_profileBoxName);
    return box.get('current_user');
  }

  Future<void> clearProfile() async {
    final box = Hive.box(_profileBoxName);
    await box.delete('current_user');
  }

  // --- SECURE STORAGE: Token ---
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