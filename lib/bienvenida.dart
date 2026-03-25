import 'package:flutter/material.dart';

class WelcomePage extends StatelessWidget {
  const WelcomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFF333333), // Gris Oscuro
        title: const Text('🚀 Flashcard Estudio', 
          style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold)),
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 30),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                padding: const EdgeInsets.all(15),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(25),
                  boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 10)],
                ),
                child: Image.network(
                  'https://raw.githubusercontent.com/YaredCoss/Imagenes-para-flutter-6J-11-02-2026/refs/heads/main/Captura3.PNG',
                  height: 160,
                  fit: BoxFit.contain,
                ),
              ),
              const SizedBox(height: 35),
              const Text(
                'Prepárate para tus exámenes, con una\nmanera divertida y eficiente',
                textAlign: TextAlign.center,
                style: TextStyle(color: Color(0xFF333333), fontSize: 16),
              ),
              const SizedBox(height: 50),
              const SizedBox(height: 20),
              _buildBtn(context, 'Iniciar Sesión', '/login'),
              const SizedBox(height: 15),
              _buildBtn(context, 'Registrarse', '/registro'),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildBtn(BuildContext context, String text, String route) {
    return SizedBox(
      width: 280,
      height: 55,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: const Color(0xFFFF8C42), // Naranja solicitado
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          elevation: 2,
        ),
        onPressed: () => Navigator.pushNamed(context, route),
        child: Text(text, 
          style: const TextStyle(color: Colors.white, fontSize: 17, fontWeight: FontWeight.bold)),
      ),
    );
  }
}