import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

const Color rojo1 = Color(0xFFFF2D55);
const Color rojo2 = Color(0xFFFF375F);
const Color fondo = Color(0xFF0B0B0B);

const String baseUrl =
    "https://raw.githubusercontent.com/rximena1299/imagenes-para-flutter-6-i-11-02-2026/main/";

class Inicio extends StatelessWidget {
  const Inicio({super.key});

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
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.center,
            colors: [rojo1, fondo],
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              const Spacer(),
              const Text("Inicio",
                  style: TextStyle(color: rojo1, fontSize: 26, fontWeight: FontWeight.w700)),
              const SizedBox(height: 15),
              ClipRRect(
                borderRadius: BorderRadius.circular(20),
                child: Image.network(baseUrl + "4inicio.jpg", height: 220),
              ),
              const SizedBox(height: 20),
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 25),
                child: Text(
                  "Tu música, sin límites 🎵\nDescubre lo mejor con Apple Music",
                  textAlign: TextAlign.center,
                  style: TextStyle(color: Colors.white),
                ),
              ),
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