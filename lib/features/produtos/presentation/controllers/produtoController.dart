import 'package:exemplo01/features/produtos/data/repository/ProdutoDao.dart';
import 'package:exemplo01/features/produtos/data/models/Produto.dart';

class ProdutoController {
  final _dao = ProdutoDao();

  Future<void> salvarProduto(String nome, double preco) async {
    final produto = Produto(nome: nome, preco: preco);
    await _dao.salvarProduto(produto);
  }

  Future<void> removerProduto(String index) async {
    await _dao.removeProduto(index);
  }

  Future<void> editarProduto(String index, String nome, double preco) async {
    final produto = Produto(nome: nome, preco: preco);
    await _dao.editarProduto(index, produto);
  }

  Future<List<Produto>> listarProdutos() async {
    return await _dao.listarProdutos();
  }
}
