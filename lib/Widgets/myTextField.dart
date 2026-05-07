import 'package:flutter/material.dart';

import 'myText.dart';

class myTextField extends StatelessWidget {
  late String hintText;
  late TextEditingController controler;
  late Widget? suffixIcon;

  myTextField({
    required this.hintText,
    required this.controler,
    this.suffixIcon,
  });

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controler,
      decoration: InputDecoration(
        suffixIcon: suffixIcon,
        fillColor: Colors.white,
        filled: true,
        contentPadding: EdgeInsets.only(left: 15),
        hint: myText(
          text: hintText,
          color: Color(0x35000000),
          fontWeight: FontWeight.bold,
          fontSize: 14,
        ),

        border: OutlineInputBorder(borderRadius: BorderRadius.circular(20)),

        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(20),
          borderSide: BorderSide(width: 2, color: Colors.grey.shade200),
        ),

        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(20),
          borderSide: BorderSide(width: 2, color: Colors.indigo.shade200),
        )

      ),
    );
  }
}
