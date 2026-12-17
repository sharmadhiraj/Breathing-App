import 'package:flutter/painting.dart';

class AppTextStyles {
  const AppTextStyles._();

  static const String headingFamily = "Quicksand";
  static const String actionFamily = "Lato";

  static TextStyle quicksand({
    required double size,
    required double weight,
    Color? color,
    double? height,
  }) {
    return TextStyle(
      fontFamily: headingFamily,
      fontSize: size,
      fontWeight: FontWeight.values[(weight / 100).round() - 1],
      fontVariations: [FontVariation.weight(weight)],
      height: height,
      color: color,
    );
  }

  static TextStyle lato({
    required double size,
    FontWeight weight = FontWeight.w700,
    FontStyle style = FontStyle.normal,
    Color? color,
  }) {
    return TextStyle(
      fontFamily: actionFamily,
      fontSize: size,
      fontWeight: weight,
      fontStyle: style,
      color: color,
    );
  }
}
