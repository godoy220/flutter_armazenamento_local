# LocalVault App

**Desenvolvedor(a):** Gabriel Godoy Motta
**Descrição:** Aplicativo desenvolvido em Flutter focado na persistência local de dados, demonstrando o uso eficiente e seguro de múltiplas abordagens de armazenamento, garantindo boas práticas e conformidade básica com a LGPD.

## Escolhas de Arquitetura de Persistência

### 1. Por que foi escolhido SharedPreferences para configurações?
O `SharedPreferences` é ideal para armazenar pequenos pares de chave-valor (como booleanos para modo escuro/notificações e strings curtas para idiomas). Como configurações não possuem estruturas complexas ou relacionamentos, usar um banco de dados robusto seria exagero. O SharedPreferences carrega rapidamente na memória durante o `init()` do app.

### 2. Por que foi escolhido Hive para o perfil do usuário?
O `Hive` é um banco de dados NoSQL rápido, leve e feito puramente em Dart. Ele foi escolhido para o perfil do usuário porque permite trabalhar diretamente com objetos e classes (como o modelo `UserProfile`), lidando perfeitamente com múltiplos campos (nome, email, data, pontuação) através da serialização automática com TypeAdapters.

### 3. Por que foi escolhido flutter_secure_storage para o token?
Tokens de autenticação são dados sensíveis que dão acesso a serviços de back-end. Armazená-los em texto plano (como no SharedPreferences ou Hive sem encriptação) abre brechas graves de segurança. O `flutter_secure_storage` foi escolhido porque ele utiliza os recursos nativos de segurança do dispositivo (Keystore no Android e Keychain no iOS) para criptografar o dado antes de salvar.

---

## Instruções para rodar o projeto
1. Certifique-se de ter o Flutter SDK instalado.
2. Clone este repositório.
3. No terminal da raiz do projeto, rode:
   ```bash
   flutter pub get