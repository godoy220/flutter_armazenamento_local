import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SettingsService extends ChangeNotifier {
  late SharedPreferences _prefs;
  
  bool _isDarkMode = false;
  String _idioma = 'Português';
  bool _notificacoesHabilitadas = true;

  bool get isDarkMode => _isDarkMode;
  String get idioma => _idioma;
  bool get notificacoesHabilitadas => _notificacoesHabilitadas;

  Future<void> init() async {
    _prefs = await SharedPreferences.getInstance();
    _isDarkMode = _prefs.getBool('isDarkMode') ?? false;
    _idioma = _prefs.getString('idioma') ?? 'Português';
    _notificacoesHabilitadas = _prefs.getBool('notificacoesHabilitadas') ?? true;
    notifyListeners();
  }

  Future<void> toggleTheme(bool value) async {
    _isDarkMode = value;
    await _prefs.setBool('isDarkMode', value);
    notifyListeners();
  }

  Future<void> setIdioma(String value) async {
    _idioma = value;
    await _prefs.setString('idioma', value);
    notifyListeners();
  }

  Future<void> toggleNotificacoes(bool value) async {
    _notificacoesHabilitadas = value;
    await _prefs.setBool('notificacoesHabilitadas', value);
    notifyListeners();
  }
}