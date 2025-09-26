import 'package:shared_preferences/shared_preferences.dart';

class MeuShared_preferences {
  // Função para salvar um dado (ex: nome do usuário)
  Future<void> salvarNome(String nome) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('username', nome);
  }

  Future<void> salvar(List<String> l) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setStringList("dados", l);
  }

  // Função para carregar um dado
  Future<String?> carregarNome() async {
    final prefs = await SharedPreferences.getInstance();
    // Retorna o nome salvo, ou null se a chave não existir
    return prefs.getString('username');
  }

  // Função para remover um dado
  Future<void> removerNome() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('username');
  }
}
