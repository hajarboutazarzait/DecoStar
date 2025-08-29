// lib/pages/home.dart
import 'package:decostar/utils/app/modules/authenticate/login.dart';
import 'package:decostar/utils/app/modules/authenticate/register.dart';
import 'package:decostar/utils/app/modules/product/productpage/view.dart';
import 'package:flutter/material.dart';

class Home extends StatelessWidget {
  const Home({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFf2f4fc),
      body: SafeArea(
        child: Column(
          children: [
            const SizedBox(height: 20),
            const Text(
              "",
              style: TextStyle(
                fontSize: 26,
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 10),
            const Text(
              "DecoStar",
              style: TextStyle(color: Colors.black, fontSize: 16),
            ),
            const Text(
              "sécurité et économies garanties",
              style: TextStyle(color: Colors.black, fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 30),

            Image.asset(
              'assets/images/homee.jpg',
              height: 200,
            ),
            const SizedBox(height: 30),

            // Boutons de connexion et d'inscription
            _buildAuthButton(
              context,
              label: "Se connecter",
              onPressed: () {
                Navigator.push(context, MaterialPageRoute(builder: (_) => const LoginPage()));
              },
            ),
            const SizedBox(height: 10),
            _buildAuthButton(
              context,
              label: "S'inscrire",
              onPressed: () {
                Navigator.push(context, MaterialPageRoute(builder: (_) => const RegisterPage()));
              },
            ),
            const SizedBox(height: 20),

            // Bouton "Continuer en tant qu'invité"
            _buildGuestButton(
              context,
              label: "Continuer en tant qu'invité",
              onPressed: () {
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const Productpage(isGuest: true),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  // Widget pour les boutons de connexion et d'inscription
  Widget _buildAuthButton(BuildContext context, {required String label, required void Function() onPressed}) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 30),
      width: double.infinity,
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.black,
          foregroundColor: Colors.white,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
          padding: const EdgeInsets.symmetric(vertical: 14),
        ),
        child: Text(label, style: const TextStyle(fontSize: 16)),
      ),
    );
  }

  // Widget pour le bouton invité
  Widget _buildGuestButton(BuildContext context, {required String label, required void Function() onPressed}) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 30),
      width: double.infinity,
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.white,
          foregroundColor: Colors.black,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8),
            side: const BorderSide(color: Colors.black),
          ),
          padding: const EdgeInsets.symmetric(vertical: 14),
        ),
        child: Text(label, style: const TextStyle(fontSize: 16)),
      ),
    );
  }
}
