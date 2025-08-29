import 'package:decostar/utils/Colors.dart';
import 'package:flutter/material.dart';

// ignore: must_be_immutable
class ButtonComponent extends StatelessWidget {
  String txtButton;

  ButtonComponent({
 required this.txtButton
});

 @override
  Widget build(BuildContext context) {
 return Container(
   height: 50,
   width: MediaQuery.of(context).size.width,
   decoration: BoxDecoration(
     borderRadius: BorderRadius.circular(7),
     color: mainColor
   ),
child: Center(
  child: Text(txtButton,style: TextStyle(
    color: Colors.white,
    fontSize: 17
  ),),
) ,

 );
  }
}