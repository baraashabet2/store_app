import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class myText extends StatelessWidget {
  final String text;
  final Color color;
  final FontWeight fontWeight;
  final double fontSize;
  final double? height;
  final double? width;
  final TextAlign? textAlign;
  final String? fontFamily;

  const myText({
    super.key,
    required this.text,
    required this.color,
    required this.fontWeight,
    required this.fontSize,
    this.height,
    this.width,
    this.textAlign,
    this.fontFamily,
  });

  @override
  Widget build(BuildContext context) {
    TextStyle textStyle;

    if (fontFamily != null) {
      textStyle = GoogleFonts.getFont(
        fontFamily!,
        color: color,
        fontWeight: fontWeight,
        fontSize: fontSize,
        height: height,
      );
    } else {
      textStyle = TextStyle(
        color: color,
        fontSize: fontSize,
        fontWeight: fontWeight,
        height: height,
      );
    }

    return Text(text, textAlign: textAlign, style: textStyle);
  }
}
