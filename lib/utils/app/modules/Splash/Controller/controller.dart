import 'package:decostar/utils/app/modules/home/view/home.dart';
import 'package:flutter/material.dart';


void time(BuildContext context) {
  Future.delayed(Duration(seconds: 5), () {
    Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => Home()));
    // print("coucou");
  });
}

