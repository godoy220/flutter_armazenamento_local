import 'package:shared_preferences/shared_preferences.dart';
import 'package:hive/hive.dart';

class MigrationService {
  static const String _versionKey = 'app_data_version';
  static const int _currentAppVersion = 2;

  Future<void> runMigrationsIfNeeded() async {
    final prefs = await SharedPreferences.getInstance();
    final savedVersion = prefs.getInt(_versionKey) ?? 1;

    if (savedVersion < _currentAppVersion) {
      print('Executando migração da versão $savedVersion para $_currentAppVersion...');
      
      // Simulação de migração: Atualizando dados antigos para o novo formato
      if (savedVersion == 1) {
        final box = Hive.box('userProfileBox');
        final profile = box.get('current_user');
        
        // Se tivesse um perfil antigo sem pontuação, inicializa com bônus de migração
        if (profile != null && profile.pontuacao == 0) {
          profile.pontuacao = 50; 
          await profile.save();
        }
      }

      // Atualiza a versão salva no SharedPreferences
      await prefs.setInt(_versionKey, _currentAppVersion);
      print('Migração concluída com sucesso!');
    }
  }
}