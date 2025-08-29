import 'package:flutter/material.dart';
import 'package:decostar/utils/app/components/text_components.dart';

class DecorationPage extends StatelessWidget {
  const DecorationPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: TextComponent(text: "Décoration"),
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
      ),
      body: Center(
        child: TextComponent(
          text: "Bienvenue dans la section Décoration !",
          fontSize: 18,
        ),
      ),
    );
  }
}
