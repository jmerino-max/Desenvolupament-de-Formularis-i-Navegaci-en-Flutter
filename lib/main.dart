// Punto de entrada de la aplicación.
// Aquí solo se arranca la app y se indica cuál es la primera pantalla.

import 'package:flutter/material.dart';

import 'screens/formulario_screen.dart';

// main() es la primera función que ejecuta Dart.
// runApp() recibe el widget raíz y lo dibuja en la pantalla.
void main() {
  runApp(const MiApp());
}

/// Widget raíz de la aplicación.
/// Es StatelessWidget porque no guarda ningún estado propio.
class MiApp extends StatelessWidget {
  const MiApp({super.key});

  @override
  Widget build(BuildContext context) {
    // MaterialApp configura el tema, el título y el Navigator
    // (la "pila" de pantallas que usamos con push y pop).
    return MaterialApp(
      title: 'Formularios y navegación',
      debugShowCheckedModeBanner: false, // quita la etiqueta "DEBUG"
      theme: ThemeData(
        colorSchemeSeed: Colors.indigo, // color principal de la app
        useMaterial3: true,
      ),
      // home = primera pantalla que se muestra (la base de la pila).
      home: const FormularioScreen(),
    );
  }
}
