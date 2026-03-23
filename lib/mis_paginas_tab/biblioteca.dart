import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

const Color rojo1 = Color(0xFFFF2D55);
const Color fondo = Color(0xFF0B0B0B);

const String baseUrl =
    "https://raw.githubusercontent.com/rximena1299/imagenes-para-flutter-6-i-11-02-2026/main/";

class Biblioteca extends StatelessWidget {
  const Biblioteca({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      backgroundColor: fondo,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        systemOverlayStyle: SystemUiOverlayStyle.light,
        centerTitle: true,
        title: const Text("Apple Music", style: TextStyle(color: Colors.white)),
      ),
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(colors: [rojo1, fondo]),
        ),
        child: SafeArea(
          child: Column(
            children: [
              const Spacer(),
              const Text("Biblioteca",
                  style: TextStyle(color: rojo1, fontSize: 26, fontWeight: FontWeight.w700)),
              const SizedBox(height: 15),
              ClipRRect(
                borderRadius: BorderRadius.circular(20),
                child: Image.network(baseUrl + "4biblioteca.jpg", height: 220),
              ),
              const SizedBox(height: 20),
              const Text("Tu colección siempre contigo",
                  textAlign: TextAlign.center,
                  style: TextStyle(color: Colors.white)),
              const Spacer(),
              const Text("Ximena Reyes 6ºI", style: TextStyle(color: Colors.white54)),
              const SizedBox(height: 10),
            ],
          ),
        ),
      ),
    );
  }
}