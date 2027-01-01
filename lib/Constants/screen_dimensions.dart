import 'package:flutter/widgets.dart';

/// أبعاد الشاشة والمسافات القياسية (◐ قيم مؤقتة).
abstract final class ScreenDimensions {
  static double width(BuildContext context) => MediaQuery.sizeOf(context).width;
  static double height(BuildContext context) => MediaQuery.sizeOf(context).height;

  static const double horizontalPadding = 16;
  static const double verticalPadding = 12;
  static const double cardRadius = 16;
  static const double buttonRadius = 14;
  static const double inputRadius = 12;
  static const double chipRadius = 20;
  static const double maxContentWidth = 600;
}
