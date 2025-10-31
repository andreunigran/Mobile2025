class Login {
  String usuario;
  String senha;
  String? email;
  Login({required this.usuario, required this.senha});
  fromMap(Map map) {
    email = map['email'];
    usuario = map['usuario'];
    senha = map['senha'];
  }

  Map<String, dynamic> toMap() {
    return {'usuario': usuario, 'senha': senha, 'email': email};
  }
}
