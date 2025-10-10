import 'package:exemplo01/meuDrawer.dart';

import 'package:flutter/material.dart';

class PrimeiraTela extends StatelessWidget {
  const PrimeiraTela({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Primeira Tela')),
      drawer: MeuDrawer(),
      body: Center(
        child: Column(
          children: [
            Text(
              'Hello, World!',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            ElevatedButton(
              onPressed: () {
                Navigator.pushNamed(context, '/segunda');
              },
              child: Text("Segunda tela"),
            ),
          ],
        ),
      ),
    );
  }
}
