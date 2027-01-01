import 'package:material_ui/material_ui.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:yexpress_app/Constants/app_colors.dart';
import 'package:yexpress_app/Constants/app_strings.dart';
import 'package:yexpress_app/Controllers/app_state_provider.dart';
import 'package:yexpress_app/CustomWidgets/app_card.dart';
import 'package:yexpress_app/CustomWidgets/empty_state_widget.dart';
import 'package:yexpress_app/Models/notification_model.dart';
import 'package:yexpress_app/Utils/formatters.dart';
import 'package:yexpress_app/Utils/routing_manager.dart';

/// شاشة الإشعارات (`NotificationScreen`).
class NotificationScreen extends StatelessWidget {
  const NotificationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final state = context.watch<AppStateProvider>();
    final items = state.notifications;
    final unreadCount = state.unreadNotificationsCount;

    return Scaffold(
      appBar: AppBar(
        title: const Text(AppStrings.notifications),
        actions: [
          if (unreadCount > 0)
            TextButton(
              onPressed: state.markAllNotificationsRead,
              child: const Text('تحديد الكل كمقروء'),
            ),
        ],
      ),
      body: items.isEmpty
          ? const EmptyStateWidget(
              icon: Icons.notifications_off_outlined,
              title: AppStrings.noNotifications,
              subtitle: 'ستظهر التنبيهات الجديدة هنا فور وصولها',
            )
          : ListView.separated(
              padding: const EdgeInsets.all(16),
              itemCount: items.length,
              separatorBuilder: (_, _) => const SizedBox(height: 10),
              itemBuilder: (context, index) {
                final item = items[index];
                final (icon, color, bg) = switch (item.type) {
                  NotificationType.activation => (
                      Icons.verified_outlined,
                      AppColors.success,
                      AppColors.successLight,
                    ),
                  NotificationType.financial => (
                      Icons.account_balance_wallet_outlined,
                      AppColors.brandPurple,
                      AppColors.purpleLight,
                    ),
                  NotificationType.warning => (
                      Icons.warning_amber_rounded,
                      AppColors.warning,
                      AppColors.warningLight,
                    ),
                  NotificationType.system => (
                      Icons.system_update_rounded,
                      AppColors.primaryOrange,
                      AppColors.orangeLight,
                    ),
                };

                return CustomMainCard(
                  color: item.isRead
                      ? AppColors.surface
                      : AppColors.purpleLight.withValues(alpha: 0.45),
                  borderColor: item.isRead
                      ? AppColors.border
                      : AppColors.brandPurple.withValues(alpha: 0.25),
                  padding: const EdgeInsets.all(14),
                  onTap: () {
                    state.markNotificationRead(item.id);
                    if (item.relatedRequestId != null) {
                      context.push(
                        AppRoutes.operationDetail,
                        extra: item.relatedRequestId,
                      );
                    }
                  },
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        width: 44,
                        height: 44,
                        decoration: BoxDecoration(
                          color: bg,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Icon(icon, color: color, size: 22),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Expanded(
                                  child: Text(
                                    item.title,
                                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                                          fontWeight: item.isRead
                                              ? FontWeight.w500
                                              : FontWeight.w700,
                                        ),
                                  ),
                                ),
                                if (!item.isRead)
                                  Container(
                                    width: 9,
                                    height: 9,
                                    decoration: const BoxDecoration(
                                      color: AppColors.primaryOrange,
                                      shape: BoxShape.circle,
                                    ),
                                  ),
                              ],
                            ),
                            const SizedBox(height: 4),
                            Text(
                              item.body,
                              style: Theme.of(context).textTheme.bodyMedium,
                            ),
                            const SizedBox(height: 8),
                            Row(
                              children: [
                                const Icon(
                                  Icons.access_time_rounded,
                                  size: 13,
                                  color: AppColors.textHint,
                                ),
                                const SizedBox(width: 4),
                                Text(
                                  AppFormatters.relativeArabic(item.createdAt),
                                  style: Theme.of(context).textTheme.bodySmall,
                                ),
                                if (item.relatedRequestId != null) ...[
                                  const Spacer(),
                                  Text(
                                    AppStrings.showDetails,
                                    style: const TextStyle(
                                      fontFamily: 'Tajawal',
                                      fontSize: 12,
                                      fontWeight: FontWeight.w700,
                                      color: AppColors.brandPurple,
                                    ),
                                  ),
                                ],
                              ],
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
    );
  }
}
