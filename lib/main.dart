import 'package:flutter/material.dart';
import 'mis_paginas_tab/inicio.dart';
import 'mis_paginas_tab/buscar.dart';
import 'mis_paginas_tab/biblioteca.dart';
import 'mis_paginas_tab/radio_page.dart';
import 'mis_paginas_tab/perfil.dart';

const Color rojo1 = Color(0xFFFF2D55);
const Color rojo2 = Color(0xFFFF375F);
const Color fondo = Color(0xFF0B0B0B);

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: const Home(),
    );
  }
}

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  int index = 0;

  final paginas = const [
    Inicio(),
    Buscar(),
    Biblioteca(),
    RadioPage(),
    Perfil(),
  ];

  void siguienteTab() {
    setState(() {
      index = (index + 1) % 5;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: fondo,
      body: paginas[index],

      floatingActionButton: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(colors: [rojo1, rojo2]),
          shape: BoxShape.circle,
        ),
        child: FloatingActionButton(
          backgroundColor: Colors.transparent,
          elevation: 0,
          onPressed: siguienteTab,
          child: const Icon(Icons.arrow_forward, color: Colors.white),
        ),
      ),

      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: const Color(0xFF111111),
        currentIndex: index,
        selectedItemColor: rojo1,
        unselectedItemColor: Colors.white38,
        onTap: (i) => setState(() => index = i),
        type: BottomNavigationBarType.fixed,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Inicio"),
          BottomNavigationBarItem(icon: Icon(Icons.search), label: "Buscar"),
          BottomNavigationBarItem(icon: Icon(Icons.library_music), label: "Biblioteca"),
          BottomNavigationBarItem(icon: Icon(Icons.radio), label: "Radio"),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: "Perfil"),
        ],
      ),
    );
  }
}