import 'package:exemplo01/features/login/data/models/Login.dart';
import 'package:exemplo01/features/login/data/repository/LoginDao.dart';
import 'package:firebase_auth/firebase_auth.dart';

FirebaseAuth auth = FirebaseAuth.instance;

class Loginusuariosenhadao implements LoginDao {
  @override
  Future<void> login(Login login) async {
    await auth.signInWithEmailAndPassword(
      email: login.usuario,
      password: login.senha,
    );
  }

  @override
  Future<void> logout() {
    auth.signOut();
    return Future.value();
  }

  @override
  Future<void> registrar(Login login) async {
    await auth.createUserWithEmailAndPassword(
      email: login.usuario,
      password: login.senha,
    );
  }

  @override
  Future<void> resetarSenha(String email) async {
    await auth.sendPasswordResetEmail(email: email);
  }
}
