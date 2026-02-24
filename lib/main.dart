
import 'package:flutter/material.dart';

import 'paginas/catalogo.dart';
import 'paginas/detalle.dart';
import 'paginas/inicio.dart';

void main() {
  runApp(const MiTiendaFlores());
}

class MiTiendaFlores extends StatelessWidget {
  const MiTiendaFlores({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Aura - Florería',
      theme: ThemeData(
        primaryColor: const Color.fromARGB(255, 193, 154, 245),
        textTheme: const TextTheme(bodyMedium: TextStyle(color: Colors.black)),
      ),
      initialRoute: '/',
      routes: {
        '/': (context) => const PaginaBienvenida(),
        '/catalogo': (context) => const PaginaCatalogo(),
        '/detalle': (context) => const PaginaDetalle(),
      },
    );
  }
}
