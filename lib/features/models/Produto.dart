class Produto {
  final String nome;
  final double preco;
  final String? id;

  Produto({this.id, required this.nome, required this.preco});
  Map<String, dynamic> toMap() {
    return {'id': id, 'nome': nome, 'preco': preco};
  }

  // 🔹 Criação a partir de Map (compatível com APIs e JSON)
  factory Produto.fromMap(Map map) {
    return Produto(
      id: map['id'],
      nome: map['nome'] ?? '',
      preco: (map['preco'] is num)
          ? (map['preco'] as num).toDouble()
          : double.tryParse(map['preco'].toString()) ?? 0.0,
    );
  }
}
