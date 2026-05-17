import 'dart:async';
import 'package:flutter/material.dart';
// 1. Eliminamos el auto-import de splash_page.dart
import 'package:dbp_project/screens/login/login_page.dart'; // Importamos la página de Login
import 'package:dbp_project/core/constants/App_Colors.dart'; // Importamos tus colores centralizados

class SplashPage extends StatefulWidget {
  const SplashPage({super.key});

  @override
  State<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends State<SplashPage> {
  @override
  void initState() {
    super.initState();

    // Temporizador de 3 segundos para redirigir al Login
    Timer(const Duration(seconds: 3), () {
      Navigator.of(context).pushReplacement(
        MaterialPageRoute(builder: (context) => const LoginPage()),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        decoration:
            AppColors.backgroundpanel, // Excelente uso de estilos centralizados
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset(
              "assets/images/safe_driving.png",
              width: 80,
              height: 80,
            ),
            const SizedBox(height: 15),
            const Text(
              "Our dream is Safe Driving",
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
            const SizedBox(height: 30),
            const CircularProgressIndicator(
              valueColor: AlwaysStoppedAnimation<Color>(Colors.blueGrey),
            ),
          ],
        ),
      ),
    );
  }
}
