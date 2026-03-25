import 'package:flutter/material.dart';
import 'bienvenida.dart';
import 'login.dart';
import 'registro.dart';

void main() {
  runApp(const FlashcardApp());
}

class FlashcardApp extends StatelessWidget {
  const FlashcardApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flashcard Estudio',
      theme: ThemeData(
        scaffoldBackgroundColor: const Color(0xFFF5F5F5),
        // Aplicamos el gris oscuro como color principal de texto y barras
        primaryColor: const Color(0xFF333333),
      ),
      initialRoute: '/',
      routes: {
        '/': (context) => const WelcomePage(),
        '/login': (context) => const LoginPage(),
        '/registro': (context) => const RegisterPage(),
      },
    );
  }
}