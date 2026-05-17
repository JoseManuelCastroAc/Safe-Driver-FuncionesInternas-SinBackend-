import 'package:dbp_project/components/input_widget.dart';
import 'package:flutter/material.dart';
import 'package:dbp_project/core/constants/App_Colors.dart';
import 'package:dbp_project/core/constants/text_styles.dart';
import 'package:dbp_project/screens/home/home_page.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        padding: const EdgeInsets.symmetric(horizontal: 30),
        decoration: AppColors.backgroundpanel,
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text("Login Page", style: TextStyles.title),

              // 1. ESTE SIZEDBOX CREA EL ESPACIO VERTICAL QUE TE FALTA
              const SizedBox(height: 15),

              Container(
                // Eliminamos el padding de aquí porque la línea no tiene hijos
                width:
                    500, // 2. RECOMENDACIÓN: En lugar de double.infinity, dale un ancho fijo (ej. 60) para que sea una línea corta muy estética
                height: 4, // Grosor de la línea
                decoration: BoxDecoration(
                  color: Colors.blueGrey,
                  borderRadius: BorderRadius.circular(10),
                ),
              ),

              const SizedBox(
                height: 15,
              ), // Espacio entre la línea y el subtítulo de abajo
              Text(
                "Log in to your account to continue",
                style: TextStyles.title.copyWith(fontSize: 12),
                textAlign: TextAlign.center,
              ),

              const SizedBox(
                height: 20,
              ), // Espacio antes de los inputs para que respire el diseño
              InputWidget(
                dato: "Usuario",
                icon: const Icon(Icons.person),
                isPassword: false,
              ),
              const SizedBox(height: 15), // Espacio entre los dos inputs
              InputWidget(
                dato: "Contraseña",
                icon: const Icon(Icons.lock),
                isPassword: true,
              ),
              ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const HomePage()),
                  );
                },
                child: const Text("Login"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
