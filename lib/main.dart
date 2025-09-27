import 'package:exemplo01/dao/DadosBD.dart';
import 'package:exemplo01/models/Pessoa.dart';
import 'package:flutter/material.dart';

void main() => runApp(const App());

class App extends StatefulWidget {
  const App({super.key});

  @override
  State<App> createState() => _App();
}

class _App extends State<App> {
  final _nome = TextEditingController();
  final _idade = TextEditingController();
  final keyForm = GlobalKey<FormState>();
  final messengerKey = GlobalKey<ScaffoldMessengerState>();

  final DadosBD dao = DadosBD();

  Future<List<Pessoa>>? _futureLista;

  @override
  void initState() {
    super.initState();
    _carregarLista();
  }

  void _carregarLista() {
    _futureLista = dao.listar(); // método assíncrono do seu DAO
  }

  Future<void> salvar() async {
    if (keyForm.currentState!.validate()) {
      await dao.add(
        Pessoa(nome: _nome.text, idade: int.parse(_idade.text), id: null),
      );
      _nome.clear();
      _idade.clear();
      setState(_carregarLista);
    }
  }

  Future<void> remover(Pessoa p) async {
    await dao.remover(p.id!);

    if (!mounted) return; // evita usar context quando o State já foi desmontado

    setState(_carregarLista);
    messengerKey.currentState?.showSnackBar(
      const SnackBar(content: Text("Removido")),
    );
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        key: messengerKey,
        body: Form(
          key: keyForm,
          child: Column(
            children: [
              TextFormField(
                decoration: const InputDecoration(
                  labelText: 'Entre com o Nome',
                ),
                controller: _nome,
                validator: (value) =>
                    value!.isEmpty ? "Entre com o nome" : null,
              ),
              TextFormField(
                decoration: const InputDecoration(
                  labelText: 'Entre com a idade',
                ),
                keyboardType: TextInputType.number,
                controller: _idade,
                validator: (value) =>
                    value!.isEmpty ? "Entre com a idade" : null,
              ),
              ElevatedButton(onPressed: salvar, child: const Text('Salvar')),
              const Divider(),
              Expanded(
                child: FutureBuilder<List<Pessoa>>(
                  future: _futureLista,
                  builder: (context, snapshot) {
                    if (snapshot.connectionState == ConnectionState.waiting) {
                      return const Center(child: CircularProgressIndicator());
                    }
                    if (snapshot.hasError) {
                      return Center(child: Text('Erro: ${snapshot.error}'));
                    }
                    final lista = snapshot.data ?? [];
                    if (lista.isEmpty) {
                      return const Center(child: Text('Nenhum registro'));
                    }
                    return ListView.builder(
                      itemCount: lista.length,
                      itemBuilder: (context, index) {
                        final p = lista[index];
                        return Dismissible(
                          key: ValueKey(p.id),
                          background: Container(color: Colors.amber),
                          onDismissed: (_) => remover(p),
                          child: ListTile(
                            title: Text(p.nome),
                            subtitle: Text('${p.idade} anos'),
                            onLongPress: () => remover(p),
                            onTap: () {
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: Text('Selecionado: ${p.nome}'),
                                ),
                              );
                            },
                          ),
                        );
                      },
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
