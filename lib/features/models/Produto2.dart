import 'package:hive_flutter/hive_flutter.dart';

@HiveType(typeId: 1) // typeId deve ser único por classe
class Produto2 {
  @HiveField(0)
  final String nome;
  @HiveField(1)
  final double preco;

  Produto2({required this.nome, required this.preco});
}
