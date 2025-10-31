import 'package:exemplo01/common/widget/meuDrawer.dart';
import 'package:exemplo01/features/produtos/presentation/controllers/produtoController.dart';
import 'package:flutter/material.dart';

class SegundaTela extends StatelessWidget {
  final nomeController = TextEditingController();
  final precoController = TextEditingController();
  final formKey = GlobalKey<FormState>();

  SegundaTela({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = ProdutoController();

    return Scaffold(
      appBar: AppBar(title: const Text('Cadastro de Produto')),
      drawer: MeuDrawer(),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              TextFormField(
                controller: nomeController,
                decoration: const InputDecoration(
                  labelText: 'Nome do Produto',
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Informe o nome do produto';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: precoController,
                decoration: const InputDecoration(
                  labelText: 'Preço do Produto',
                  border: OutlineInputBorder(),
                ),
                keyboardType: const TextInputType.numberWithOptions(
                  decimal: true,
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Informe o preço';
                  }
                  final preco = double.tryParse(value);
                  if (preco == null || preco < 0) {
                    return 'Informe um valor válido';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 24),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  ElevatedButton.icon(
                    onPressed: () async {
                      if (formKey.currentState!.validate()) {
                        final nome = nomeController.text.trim();
                        final preco = double.parse(precoController.text);

                        await controller.salvarProduto(nome, preco);

                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text('Produto salvo com sucesso!'),
                          ),
                        );

                        Navigator.pop(context, true); // volta e indica sucesso
                      }
                    },
                    icon: const Icon(Icons.save),
                    label: const Text('Salvar'),
                  ),
                  ElevatedButton.icon(
                    onPressed: () => Navigator.pop(context),
                    icon: const Icon(Icons.cancel),
                    label: const Text('Cancelar'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.grey,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
