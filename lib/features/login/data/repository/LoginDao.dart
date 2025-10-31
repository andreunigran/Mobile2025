import 'package:exemplo01/features/login/data/models/Login.dart';

abstract class LoginDao {
  Future<void> login(Login login);
  Future<void> registrar(Login login);
  Future<void> resetarSenha(String email);
  Future<void> logout();
}
