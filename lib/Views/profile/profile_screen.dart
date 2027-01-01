import 'package:material_ui/material_ui.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:yexpress_app/Constants/app_colors.dart';
import 'package:yexpress_app/Constants/app_strings.dart';
import 'package:yexpress_app/Controllers/app_state_provider.dart';
import 'package:yexpress_app/CustomWidgets/custom_dialog.dart';
import 'package:yexpress_app/CustomWidgets/profile_custom_card.dart';
import 'package:yexpress_app/Utils/custom_toast.dart';
import 'package:yexpress_app/Utils/routing_manager.dart';

/// شاشة الحساب (`ProfileScreen` — `/homeScreen/profileScreen`).
class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final state = context.watch<AppStateProvider>();
    final user = state.user;

    return Scaffold(
      appBar: AppBar(title: const Text(AppStrings.profile)),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // ترويسة بيانات المروج
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              gradient: AppColors.brandGradient,
              borderRadius: BorderRadius.circular(20),
            ),
            child: Row(
              children: [
                CircleAvatar(
                  radius: 30,
                  backgroundColor: AppColors.primaryOrange,
                  child: Text(
                    user.promoterName.characters.first,
                    style: const TextStyle(
                      fontFamily: 'Tajawal',
                      fontSize: 24,
                      fontWeight: FontWeight.w700,
                      color: Colors.white,
                    ),
                  ),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        user.promoterName,
                        style: const TextStyle(
                          fontFamily: 'Tajawal',
                          fontSize: 17,
                          fontWeight: FontWeight.w700,
                          color: Colors.white,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        '${user.phone} • ${user.cityName}',
                        style: TextStyle(
                          fontFamily: 'Tajawal',
                          fontSize: 13,
                          color: Colors.white.withValues(alpha: 0.85),
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        user.groupName,
                        style: TextStyle(
                          fontFamily: 'Tajawal',
                          fontSize: 12,
                          color: AppColors.accentYellow,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),
          ProfileCard(
            icon: Icons.badge_outlined,
            title: AppStrings.showAccountInfo,
            subtitle: AppStrings.personalAccountInfo,
            onTap: () => context.push(AppRoutes.profileInfo),
          ),
          const SizedBox(height: 10),
          ProfileCard(
            icon: Icons.lock_reset_rounded,
            title: AppStrings.changePassword,
            subtitle: 'تحديث كلمة المرور الخاصة بحسابك',
            iconColor: AppColors.primaryOrange,
            iconBg: AppColors.orangeLight,
            onTap: () => context.push(AppRoutes.profileResetPassword),
          ),
          const SizedBox(height: 10),
          ProfileCard(
            icon: Icons.system_update_rounded,
            title: AppStrings.update,
            subtitle: 'معاينة حوار تحديث التطبيق',
            onTap: () => CustomDialog.showUpdateDialog(
              context,
              onUpdate: () => CustomToast.show(
                context,
                'سيتم فتح متجر Google Play (تجريبي)',
                type: ToastType.info,
              ),
            ),
          ),
          const SizedBox(height: 10),
          ProfileCard(
            icon: Icons.wifi_off_rounded,
            title: 'معاينة شاشة انقطاع الاتصال',
            subtitle: AppStrings.noInternet,
            iconColor: AppColors.warning,
            iconBg: AppColors.warningLight,
            onTap: () => state.toggleOfflineSimulation(true),
          ),
          const SizedBox(height: 10),
          ProfileCard(
            icon: Icons.share_outlined,
            title: AppStrings.shareApp,
            onTap: () => CustomToast.show(
              context,
              'تم تجهيز رابط مشاركة التطبيق (تجريبي)',
              type: ToastType.info,
            ),
          ),
          const SizedBox(height: 10),
          ProfileCard(
            icon: Icons.star_outline_rounded,
            title: AppStrings.rateApp,
            iconColor: AppColors.accentYellow,
            iconBg: AppColors.yellowLight,
            onTap: () => CustomToast.show(
              context,
              'سيتم فتح صفحة التقييم في المتجر (تجريبي)',
              type: ToastType.info,
            ),
          ),
          const SizedBox(height: 16),
          ProfileCard(
            icon: Icons.logout_rounded,
            title: AppStrings.signOut,
            isDestructive: true,
            onTap: () async {
              final confirmed = await CustomDialog.showConfirm(
                context,
                title: AppStrings.signOut,
                message: AppStrings.logoutConfirm,
                confirmText: AppStrings.confirm,
                cancelText: AppStrings.cancel,
                confirmColor: AppColors.error,
                icon: Icons.logout_rounded,
              );
              if (confirmed && context.mounted) {
                state.logout();
                context.go(AppRoutes.signIn);
              }
            },
          ),
          const SizedBox(height: 20),
          Center(
            child: Column(
              children: [
                Text(
                  '${AppStrings.appName} • الإصدار 1.0.33 (Mock UI)',
                  style: Theme.of(context).textTheme.bodySmall,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
