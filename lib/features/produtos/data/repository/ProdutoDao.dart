import 'package:exemplo01/features/produtos/data/models/Produto.dart';
import 'package:firebase_database/firebase_database.dart';

class ProdutoDao {
  FirebaseDatabase database = FirebaseDatabase.instance;

  // 🔹 Salvar produto
  Future<void> salvarProduto(Produto produto) async {
    DatabaseReference ref = database.ref('produtos').push();
    ref.set(produto.toMap());
    print("Dados escritos.");
  }

  Future<void> editarProduto(String id, Produto produto) async {
    DatabaseReference ref = database.ref('produtos/$id');
    ref.update(produto.toMap());
    print("Dados atualizados.");
  }

  Future<void> removeProduto(String id) async {
    DatabaseReference ref = database.ref('produtos/$id');
    ref.remove();
    print("Dados deletados.");
  }

  // 🔹 Listar produtos
  Future<List<Produto>> listarProdutos() async {
    DatabaseReference ref = database.ref('produtos');
    DatabaseEvent event = await ref.once();
    List<Produto> produtos = [];
    if (event.snapshot.value != null) {
      Map<dynamic, dynamic> map = event.snapshot.value as Map;
      map.forEach((key, value) {
        final produtoMap = Map<String, dynamic>.from(value as Map);
        produtoMap['id'] = key; // 🔸 injeta o key como id
        produtos.add(Produto.fromMap(produtoMap));
      });
    }
    return produtos;
  }
}
