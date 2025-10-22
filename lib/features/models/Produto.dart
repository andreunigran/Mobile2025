class Produto {
  final String nome;
  final double preco;

  Produto({required this.nome, required this.preco});
  Map<String, dynamic> toMap() {
    return {'nome': nome, 'preco': preco};
  }

  // 🔹 Criação a partir de Map (compatível com APIs e JSON)
  factory Produto.fromMap(Map map) {
    return Produto(
      nome: map['nome'] ?? '',
      preco: (map['preco'] is num)
          ? (map['preco'] as num).toDouble()
          : double.tryParse(map['preco'].toString()) ?? 0.0,
    );
  }
}
