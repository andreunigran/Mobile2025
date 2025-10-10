import 'package:flutter/material.dart';

ThemeData customTheme = ThemeData(
  // Ativa o design do Material 3.
  useMaterial3: true,

  // Gera um esquema de cores a partir de uma cor "semente".
  colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal),

  // Define um estilo padrão para todos os botões elevados.
  elevatedButtonTheme: ElevatedButtonThemeData(
    style: ElevatedButton.styleFrom(
      backgroundColor: Colors.teal, // Cor de fundo
      foregroundColor: Colors.white, // Cor do texto
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
    ),
  ),

  // Personaliza a aparência da AppBar.
  appBarTheme: AppBarTheme(
    backgroundColor: Colors.teal,
    foregroundColor: Colors.white,
    elevation: 4,
  ),
);
