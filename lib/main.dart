import 'package:flutter/material.dart';
import 'screens/home_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      // Quita el banner de "DEBUG" en la esquina
      debugShowCheckedModeBanner: false,

      // Título de la aplicación
      title: 'Mi Portafolio',

theme: ThemeData(
  colorScheme: ColorScheme.fromSeed(
    seedColor: Colors.indigo, // 👈 COLOR PRINCIPAL DE LA APP
  ),
  useMaterial3: true,
),

      // Pantalla inicial
      home: const HomeScreen(),
    ); // MaterialApp // MaterialApp
  }
}