import 'package:flutter/widgets.dart';

class AppBreakpoints {
  const AppBreakpoints._();

  static const double wide = 600;
  static const double cardMaxWidth = 400;
  static const double contentMaxWidth = 480;

  static bool isWide(BuildContext context) =>
      MediaQuery.sizeOf(context).width >= wide;
}
