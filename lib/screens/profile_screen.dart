import 'package:flutter/material.dart';
import '../models/user_profile.dart';
import '../services/storage_service.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  final _storage = StorageService();
  final _nomeCtrl = TextEditingController();
  final _emailCtrl = TextEditingController();
  final _tokenCtrl = TextEditingController();
  
  UserProfile? _perfilAtual;
  String _tokenSalvo = '';

  @override
  void initState() {
    super.initState();
    _carregarDados();
  }

  void _carregarDados() {
    setState(() {
      _perfilAtual = _storage.getProfile();
    });
  }

  void _salvarPerfil() {
    final novoPerfil = UserProfile(
      nome: _nomeCtrl.text,
      email: _emailCtrl.text,
      dataCadastro: DateTime.now(),
      pontuacao: 10,
    );
    _storage.saveProfile(novoPerfil).then((_) {
      _carregarDados();
      _nomeCtrl.clear();
      _emailCtrl.clear();
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Perfil salvo!')));
    });
  }

  void _excluirPerfil() {
    _storage.clearProfile().then((_) {
      _carregarDados();
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Dados excluídos (LGPD)')));
    });
  }

  void _salvarToken() async {
    await _storage.saveToken(_tokenCtrl.text);
    _tokenCtrl.clear();
    ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Token salvo de forma segura!')));
  }

  void _recuperarToken() async {
    try {
      final token = await _storage.getToken();
      setState(() {
        _tokenSalvo = token ?? 'Nenhum token encontrado';
      });
    } catch (e) {
      setState(() {
        _tokenSalvo = 'Nenhum token encontrado';
      });
    }
  }

  void _excluirToken() async {
    await _storage.deleteToken();
    setState(() => _tokenSalvo = '');
    ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Token excluído!')));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Meu Cofre (LocalVault)')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Text('Perfil do Usuário (Hive)', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            if (_perfilAtual != null) ...[
              Card(
                child: ListTile(
                  title: Text(_perfilAtual!.nome),
                  subtitle: Text('${_perfilAtual!.email}\nPontos: ${_perfilAtual!.pontuacao}'),
                  trailing: IconButton(
                    icon: const Icon(Icons.delete_forever, color: Colors.red),
                    onPressed: _excluirPerfil, 
                  ),
                ),
              )
            ] else ...[
              TextField(controller: _nomeCtrl, decoration: const InputDecoration(labelText: 'Nome')),
              TextField(controller: _emailCtrl, decoration: const InputDecoration(labelText: 'E-mail')),
              ElevatedButton(onPressed: _salvarPerfil, child: const Text('Salvar Perfil')),
            ],
            const Divider(height: 40),
            
            const Text('Segurança (Secure Storage)', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            TextField(controller: _tokenCtrl, decoration: const InputDecoration(labelText: 'Token de Autenticação Fictício')),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                ElevatedButton(onPressed: _salvarToken, child: const Text('Salvar')),
                ElevatedButton(onPressed: _recuperarToken, child: const Text('Recuperar')),
                ElevatedButton(
                  onPressed: _excluirToken, 
                  style: ElevatedButton.styleFrom(backgroundColor: Colors.red, foregroundColor: Colors.white),
                  child: const Text('Deletar'),
                ),
              ],
            ),
            if (_tokenSalvo.isNotEmpty)
              Padding(
                padding: const EdgeInsets.only(top: 16.0),
                child: Text('Token: $_tokenSalvo', style: const TextStyle(color: Colors.green)),
              ),
          ],
        ),
      ),
    );
  }
}