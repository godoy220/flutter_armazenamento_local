import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:provider/provider.dart';
import 'models/user_profile.dart';
import 'services/settings_service.dart';
import 'services/migration_service.dart';
import 'screens/home_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Tratamento blindado para rodar no navegador (Web) sem dar erro de Box já aberta
  try {
    await Hive.initFlutter();
    
    // Evita registrar o adapter duas vezes no Hot Restart da Web
    if (!Hive.isAdapterRegistered(0)) {
      Hive.registerAdapter(UserProfileAdapter());
    }
    
    // Evita abrir a box se ela já estiver aberta na memória do Chrome
    if (!Hive.isBoxOpen('userProfileBox')) {
      await Hive.openBox<UserProfile>('userProfileBox');
    }
  } catch (e) {
    debugPrint('Ignorando erro do Hive na Web: $e');
  }

  final settingsService = SettingsService();
  await settingsService.init();

  try {
    final migrationService = MigrationService();
    await migrationService.runMigrationsIfNeeded();
  } catch (e) {
    debugPrint('Ignorando erro de migração: $e');
  }

  runApp(
    ChangeNotifierProvider(
      create: (_) => settingsService,
      child: const LocalVaultApp(),
    ),
  );
}

class LocalVaultApp extends StatelessWidget {
  const LocalVaultApp({super.key});

  @override
  Widget build(BuildContext context) {
    final settings = Provider.of<SettingsService>(context);

    return MaterialApp(
      title: 'LocalVault',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.deepPurple,
          brightness: Brightness.light,
        ),
      ),
      darkTheme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.deepPurple,
          brightness: Brightness.dark,
        ),
      ),
      themeMode: settings.isDarkMode ? ThemeMode.dark : ThemeMode.light,
      home: const HomeScreen(),
    );
  }
}