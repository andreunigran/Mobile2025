import 'package:exemplo01/segundaTela.dart';
import 'package:flutter/material.dart';

class PrimeiraTela extends StatelessWidget {
  const PrimeiraTela({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Primeira Tela')),
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            DrawerHeader(
              decoration: BoxDecoration(color: Colors.blue),
              child: Text(
                'Menu',
                style: TextStyle(color: Colors.white, fontSize: 24),
              ),
            ),
            ListTile(
              leading: Icon(Icons.home),
              title: Text('Home'),
              onTap: () {
                Navigator.pop(context);
              },
            ),
            ListTile(
              leading: Icon(Icons.personal_injury),
              title: Text('Segunda Tela'),
              onTap: () {
                Navigator.pushNamed(context, '/segunda');
              },
            ),
          ],
        ),
      ),
      body: Center(
        child: Column(
          children: [
            Text('Hello, World!'),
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
