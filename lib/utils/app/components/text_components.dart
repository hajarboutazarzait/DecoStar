import 'package:flutter/material.dart';



class TextComponent extends StatelessWidget {
  final String text;
  final double fontSize;
  final Color color;
  final FontWeight fontWeight;
  final TextAlign align;
  final String family;

  const TextComponent({
    super.key,
    required this.text,
    this.fontSize = 16,
    this.color = Colors.black,
    this.fontWeight = FontWeight.normal,
    this.align = TextAlign.start,
    this.family = "Regular",
  }) ;

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      textAlign: align,
      style: TextStyle(
        fontFamily: family,
        fontSize: fontSize,
        color: color,
        fontWeight: FontWeight.bold,

      ),
    );
  }
}
