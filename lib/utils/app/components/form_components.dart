import 'package:flutter/material.dart';

class FormComponents extends StatefulWidget {
  final TextInputType textInputType;
  final bool hide;
  final TextEditingController? controller; // <-- Ajouté ici

  const FormComponents({
    super.key,
    this.hide = false,
    this.textInputType = TextInputType.text,
    this.controller, // <-- Ajouté ici
  });

  @override
  State<FormComponents> createState() => _FormComponentsState();
}

class _FormComponentsState extends State<FormComponents> {
  late bool _obscureText;

  @override
  void initState() {
    super.initState();
    _obscureText = widget.hide;
  }

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: widget.controller,  // <-- Passe le controller ici
      keyboardType: widget.textInputType,
      obscureText: _obscureText,
      decoration: InputDecoration(
        border: OutlineInputBorder(),
        suffixIcon: widget.hide
            ? IconButton(
                icon: Icon(
                  _obscureText ? Icons.visibility_off : Icons.visibility,
                ),
                onPressed: () {
                  setState(() {
                    _obscureText = !_obscureText;
                  });
                },
              )
            : null,
      ),
    );
  }
}
