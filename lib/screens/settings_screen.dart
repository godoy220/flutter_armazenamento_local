import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../services/settings_service.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final settings = Provider.of<SettingsService>(context);

    return Scaffold(
      appBar: AppBar(title: const Text('Configurações')),
      body: ListView(
        children: [
          SwitchListTile(
            title: const Text('Modo Escuro'),
            value: settings.isDarkMode,
            onChanged: settings.toggleTheme,
          ),
          SwitchListTile(
            title: const Text('Habilitar Notificações'),
            value: settings.notificacoesHabilitadas,
            onChanged: settings.toggleNotificacoes,
          ),
          ListTile(
            title: const Text('Idioma'),
            trailing: DropdownButton<String>(
              value: settings.idioma,
              items: ['Português', 'Inglês']
                  .map((e) => DropdownMenuItem(value: e, child: Text(e)))
                  .toList(),
              onChanged: (val) {
                if (val != null) settings.setIdioma(val);
              },
            ),
          ),
        ],
      ),
    );
  }
}