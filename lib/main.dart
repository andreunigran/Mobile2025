import 'package:exemplo01/primeiraTela.dart';
import 'package:exemplo01/segundaTela.dart';
import 'package:flutter/material.dart';

void main() => runApp(App());

class App extends StatelessWidget {
  App({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      initialRoute: '/',
      routes: {'/segunda': (context) => SegundaTela()},
      home: const PrimeiraTela(),
    );
  }
}
