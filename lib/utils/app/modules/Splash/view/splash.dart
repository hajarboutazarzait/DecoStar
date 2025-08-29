
import 'package:decostar/utils/app/components/text_components.dart';
import 'package:decostar/utils/app/modules/Splash/Controller/controller.dart';
import 'package:flutter/material.dart';

class Splash extends StatefulWidget {

  const Splash({super.key});

  @override
  State<Splash> createState() => _SplashState();
}

class _SplashState extends State<Splash> {
  @override
  void initState() {
    // TODO: implement initState
    time(context);
    super.initState();
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: SingleChildScrollView(
        child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
           children: [
             Image.asset("assets/images/logo.png.png", height: 150,),
             SizedBox(height: 20),
             TextComponent(text: "DecoStar",fontSize: 30),
             TextComponent(text: "Decoration Cuisine",fontSize:20, fontWeight: FontWeight.normal),
           ],
         ),
        ),
      ),
    );
  }
}
