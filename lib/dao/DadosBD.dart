import 'package:exemplo01/models/Pessoa.dart';
import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

class DadosBD {
  List<Map<String, dynamic>> _dados = [];

  Future<Database> initializeDB() async {
    var databasesPath = await getDatabasesPath();

    String path = join(databasesPath, 'pessoas.db');

    return await openDatabase(
      path,
      onCreate: (db, version) {
        return db.execute(
          "CREATE TABLE pessoa(id INTEGER PRIMARY KEY autoincrement, nome TEXT, idade INTEGER)",
        );
      },
      version: 1,
    );
  }

  // Create: Inserir um novo usuário
  Future<void> add(Pessoa pessoa) async {
    final Database db = await initializeDB();
    await db.insert(
      'pessoa',
      pessoa.toMap(),
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  Future<void> remover(int id) async {
    final Database db = await initializeDB();
    await db.delete('pessoa', where: "id = ?", whereArgs: [id]);
  }

  // Read: Obter todos os usuários
  Future<List<Pessoa>> listar() async {
    final Database db = await initializeDB();
    _dados = await db.query('pessoa');
    return List.generate(_dados.length, (i) {
      return Pessoa.fromMap(_dados[i]);
    });
  }

  List get dados {
    listar();
    return _dados;
  }
}
