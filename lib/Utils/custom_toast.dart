import 'package:material_ui/material_ui.dart';
import 'package:yexpress_app/Constants/app_colors.dart';

enum ToastType { success, error, warning, info }

/// بديل مؤقت لـ `CustomToast` لعرض رسائل النجاح والتنبيه والخطأ.
abstract final class CustomToast {
  static void show(
    BuildContext context,
    String message, {
    ToastType type = ToastType.info,
  }) {
    final (bg, icon) = switch (type) {
      ToastType.success => (AppColors.success, Icons.check_circle_rounded),
      ToastType.error => (AppColors.error, Icons.error_rounded),
      ToastType.warning => (AppColors.warning, Icons.warning_amber_rounded),
      ToastType.info => (AppColors.brandPurple, Icons.info_rounded),
    };

    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          backgroundColor: bg,
          duration: const Duration(seconds: 3),
          margin: const EdgeInsets.all(16),
          content: Row(
            children: [
              Icon(icon, color: Colors.white, size: 20),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  message,
                  style: const TextStyle(
                    fontFamily: 'Tajawal',
                    fontSize: 13,
                    fontWeight: FontWeight.w500,
                    color: Colors.white,
                  ),
                ),
              ),
            ],
          ),
        ),
      );
  }
}
