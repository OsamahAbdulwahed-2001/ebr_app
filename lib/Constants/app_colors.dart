import 'package:material_ui/material_ui.dart';

/// ألوان النظام.
///
/// ملاحظة منهجية وفق `FRONTEND_SPECS.md` (القسم 4.2):
/// القيم الثلاث الأساسية أدناه مأخوذة مباشرة من أصول الشعار المؤكدة (`logo.png` و`logo.svg`):
/// - برتقالي: #F79634
/// - أصفر:   #F9C42B
/// - بنفسجي: #3E3882
/// أما الألوان المحايدة وألوان الحالات فهي تقريب تصميمي مؤقت (◐) لحين استخراج `AppColors` الأصلي.
abstract final class AppColors {
  // === ألوان الهوية المؤكدة من الأصول ===
  static const Color primaryOrange = Color(0xFFF79634);
  static const Color accentYellow = Color(0xFFF9C42B);
  static const Color brandPurple = Color(0xFF3E3882);

  // درجات مساندة مشتقة (◐)
  static const Color orangeLight = Color(0xFFFFF3E6);
  static const Color orangeDark = Color(0xFFD9791C);
  static const Color yellowLight = Color(0xFFFFF8E1);
  static const Color purpleLight = Color(0xFFECEBF5);
  static const Color purpleDark = Color(0xFF2B2660);

  // === ألوان الخلفيات والأسطح (◐) ===
  static const Color background = Color(0xFFF7F7FB);
  static const Color surface = Color(0xFFFFFFFF);
  static const Color surfaceMuted = Color(0xFFF1F1F6);
  static const Color border = Color(0xFFE3E2EC);
  static const Color divider = Color(0xFFECEBF2);

  // === ألوان النصوص (◐) ===
  static const Color textPrimary = Color(0xFF1E1B3A);
  static const Color textSecondary = Color(0xFF6B6882);
  static const Color textHint = Color(0xFF9E9BB2);

  // === ألوان الحالات الدلالية (◐) ===
  static const Color success = Color(0xFF1E9E63);
  static const Color successLight = Color(0xFFE6F6EE);
  static const Color warning = Color(0xFFE69A00);
  static const Color warningLight = Color(0xFFFFF6DE);
  static const Color error = Color(0xFFC22121); // مستلهم من stroke="#c22121" في assets/icons/x.svg
  static const Color errorLight = Color(0xFFFCEAEA);
  static const Color info = Color(0xFF3E3882);
  static const Color infoLight = Color(0xFFECEBF5);

  // أيقونات محايدة (مستلهم من fill="#CBCBCB" في more.svg وview_more.svg)
  static const Color iconMuted = Color(0xFFCBCBCB);

  // تدرجات جاهزة للعلامة
  static const LinearGradient brandGradient = LinearGradient(
    begin: Alignment.topRight,
    end: Alignment.bottomLeft,
    colors: [brandPurple, purpleDark],
  );

  static const LinearGradient orangeGradient = LinearGradient(
    begin: Alignment.topRight,
    end: Alignment.bottomLeft,
    colors: [primaryOrange, accentYellow],
  );
}
