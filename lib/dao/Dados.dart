import 'package:exemplo01/models/Pessoa.dart';

class Dados {
  List _dados = [];

  List getDados() {
    return dados;
  }

  add(Pessoa p) {
    dados.add(p);
  }

  remove(int index) {
    dados.removeAt(index);
  }

  List get dados => _dados;
  set dados(List dados) {
    _dados = dados;
  }
}
