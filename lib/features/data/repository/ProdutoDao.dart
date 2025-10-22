import 'package:exemplo01/features/models/Produto.dart';
import 'package:hive_flutter/hive_flutter.dart';

class ProdutoDao {
  static const String boxName = 'ProdutoBox';

  // 🔹 Salvar produto
  Future<void> salvarProduto(Produto produto) async {
    final box = await Hive.openBox(boxName);
    await box.add(produto.toMap());
  }

  // 🔹 Listar todos os produtos
  Future<List<Produto>> listarProdutos() async {
    final box = await Hive.openBox(boxName);
    final produtos = box.values.map((e) {
      final map = e as Map;
      return Produto.fromMap(map);
    }).toList();
    return produtos;
  }

  // 🔹 Remover produto por índice
  Future<void> removeProduto(int index) async {
    final box = await Hive.openBox(boxName);
    if (index >= 0 && index < box.length) {
      await box.deleteAt(index);
    }
  }

  // 🔹 Editar produto (atualizar no índice especificado)
  Future<void> editarProduto(int index, Produto produto) async {
    final box = await Hive.openBox(boxName);
    if (index >= 0 && index < box.length) {
      await box.putAt(index, {'nome': produto.nome, 'preco': produto.preco});
    }
  }

  // 🔹 Limpar todos os produtos (opcional, útil em testes)
  Future<void> limparProdutos() async {
    final box = await Hive.openBox(boxName);
    await box.clear();
  }
}
