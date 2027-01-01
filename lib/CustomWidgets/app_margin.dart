import 'package:flutter/widgets.dart';

/// ثوابت الهوامش والمسافات (مستلهمة من `AppMargin`).
abstract final class AppMargin {
  static const EdgeInsets page = EdgeInsets.symmetric(horizontal: 16, vertical: 12);
  static const EdgeInsets card = EdgeInsets.all(16);
  static const EdgeInsets cardCompact = EdgeInsets.symmetric(horizontal: 14, vertical: 12);
  static const double gapXS = 6;
  static const double gapSM = 10;
  static const double gapMD = 16;
  static const double gapLG = 24;
  static const double gapXL = 32;
}
