import 'package:material_ui/material_ui.dart';
import 'package:lottie/lottie.dart';
import 'package:yexpress_app/Constants/app_colors.dart';
import 'package:yexpress_app/Constants/app_strings.dart';
import 'package:yexpress_app/CustomWidgets/custom_button.dart';

/// شاشة انقطاع الاتصال (`InternetConnectionScreen`) باستخدام أصل Lottie الأصلي.
class InternetConnectionScreen extends StatelessWidget {
  const InternetConnectionScreen({
    super.key,
    required this.onRetry,
  });

  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.surface,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              SizedBox(
                width: 240,
                height: 240,
                child: Lottie.asset(
                  'assets/lottie/no-internet-connection.json',
                  fit: BoxFit.contain,
                ),
              ),
              const SizedBox(height: 16),
              Text(
                AppStrings.noInternet,
                style: Theme.of(context).textTheme.headlineMedium,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 8),
              Text(
                AppStrings.checkInternet,
                style: Theme.of(context).textTheme.bodyMedium,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 28),
              BrandButton(
                label: AppStrings.reload,
                icon: Icons.refresh_rounded,
                onPressed: onRetry,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
