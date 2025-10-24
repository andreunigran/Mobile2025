import 'package:exemplo01/features/presentation/screens/primeiraTela.dart';
import 'package:exemplo01/features/presentation/screens/segundaTela.dart';
import 'package:exemplo01/app/themes/theme.dart';
import 'package:exemplo01/firebase_options.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';

void main() async {
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  runApp(App());
}

class App extends StatelessWidget {
  App({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: customTheme,
      // Tema para o modo escuro.
      darkTheme: ThemeData(
        brightness: Brightness.dark,
        primarySwatch: Colors.teal,
      ),
      // Usa a configuração do sistema para decidir entre claro e escuro.
      themeMode: ThemeMode.system,
      initialRoute: '/',
      routes: {'/segunda': (context) => SegundaTela()},
      home: PrimeiraTela(),
    );
  }
}
