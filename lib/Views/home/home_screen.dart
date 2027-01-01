import 'package:material_ui/material_ui.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:yexpress_app/Constants/app_colors.dart';
import 'package:yexpress_app/Constants/app_strings.dart';
import 'package:yexpress_app/Controllers/app_state_provider.dart';
import 'package:yexpress_app/CustomWidgets/app_card.dart';
import 'package:yexpress_app/CustomWidgets/custom_app_bar.dart';
import 'package:yexpress_app/CustomWidgets/operation_widget.dart';
import 'package:yexpress_app/Utils/formatters.dart';
import 'package:yexpress_app/Utils/routing_manager.dart';
import 'package:yexpress_app/Views/homeDetails/widgets/home_info_item_widget.dart';

/// الشاشة الرئيسية (`HomeScreen` — `/homeScreen`).
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key, this.onSwitchTab});

  final ValueChanged<int>? onSwitchTab;

  @override
  Widget build(BuildContext context) {
    final state = context.watch<AppStateProvider>();
    final info = state.homeInfo;
    final recentOps = state.operations.take(3).toList();

    return Scaffold(
      body: Column(
        children: [
          CustomHomeAppBar(
            promoterName: state.user.promoterName,
            branch: state.user.branch,
            unreadCount: state.unreadNotificationsCount,
            onNotificationTap: () => onSwitchTab != null
                ? onSwitchTab!(2)
                : context.push(AppRoutes.notifications),
            onSearchTap: () => context.push(AppRoutes.search),
          ),
          Expanded(
            child: RefreshIndicator(
              color: AppColors.primaryOrange,
              onRefresh: () async {
                await Future<void>.delayed(const Duration(milliseconds: 350));
                state.refreshHome();
              },
              child: ListView(
                padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
                children: [
                  // بطاقة ملخص اليوم البارزة
                  Container(
                    padding: const EdgeInsets.all(18),
                    decoration: BoxDecoration(
                      gradient: AppColors.orangeGradient,
                      borderRadius: BorderRadius.circular(20),
                      boxShadow: [
                        BoxShadow(
                          color: AppColors.primaryOrange.withValues(alpha: 0.25),
                          blurRadius: 16,
                          offset: const Offset(0, 6),
                        ),
                      ],
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            const Icon(Icons.today_rounded, color: Colors.white, size: 20),
                            const SizedBox(width: 6),
                            Text(
                              '${AppStrings.todayCommissionsTotal} (${AppFormatters.shortDate(info.currentDate)})',
                              style: const TextStyle(
                                fontFamily: 'Tajawal',
                                fontSize: 13,
                                fontWeight: FontWeight.w500,
                                color: Colors.white,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 8),
                        Text(
                          AppFormatters.money(info.dailyCommission),
                          style: const TextStyle(
                            fontFamily: 'Tajawal',
                            fontSize: 26,
                            fontWeight: FontWeight.w700,
                            color: Colors.white,
                          ),
                        ),
                        const SizedBox(height: 14),
                        Row(
                          children: [
                            Expanded(
                              child: _HeroStat(
                                label: AppStrings.todayPaidTotal,
                                value: AppFormatters.money(info.dailyPaidAmount),
                              ),
                            ),
                            Container(
                              width: 1,
                              height: 30,
                              color: Colors.white.withValues(alpha: 0.35),
                            ),
                            Expanded(
                              child: Padding(
                                padding: const EdgeInsetsDirectional.only(start: 12),
                                child: _HeroStat(
                                  label: AppStrings.todayRemainingTotal,
                                  value: AppFormatters.money(info.dailyRemainingAmount),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 16),

                  // أزرار الوصول السريع
                  Row(
                    children: [
                      Expanded(
                        child: _QuickActionButton(
                          icon: Icons.add_circle_outline_rounded,
                          label: AppStrings.requestAccountActivation,
                          color: AppColors.brandPurple,
                          bg: AppColors.purpleLight,
                          onTap: () => context.push(AppRoutes.createRequest),
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: _QuickActionButton(
                          icon: Icons.insights_rounded,
                          label: AppStrings.showDetails,
                          color: AppColors.primaryOrange,
                          bg: AppColors.orangeLight,
                          onTap: () => context.push(AppRoutes.homeDetails),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),

                  // شبكة المؤشرات اليومية
                  _SectionHeader(
                    title: 'مؤشرات اليوم',
                    actionLabel: AppStrings.viewMore,
                    onAction: () => context.push(AppRoutes.homeDetails),
                  ),
                  const SizedBox(height: 10),
                  GridView.count(
                    crossAxisCount: 2,
                    mainAxisSpacing: 10,
                    crossAxisSpacing: 10,
                    childAspectRatio: 1.25,
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    children: [
                      HomeInfoItemWidget(
                        title: AppStrings.todayOperations,
                        value: AppFormatters.number(info.todayOperations),
                        icon: Icons.receipt_long_rounded,
                        accentColor: AppColors.brandPurple,
                        accentBg: AppColors.purpleLight,
                        onTap: () => onSwitchTab != null
                            ? onSwitchTab!(1)
                            : context.push(AppRoutes.homeDetails),
                      ),
                      HomeInfoItemWidget(
                        title: AppStrings.todayActivatedAccounts,
                        value: AppFormatters.number(info.totalDailyActivations),
                        icon: Icons.verified_outlined,
                        accentColor: AppColors.success,
                        accentBg: AppColors.successLight,
                      ),
                      HomeInfoItemWidget(
                        title: AppStrings.todayDueTotal,
                        value: AppFormatters.money(info.dailyDueAmount),
                        icon: Icons.account_balance_wallet_outlined,
                        accentColor: AppColors.primaryOrange,
                        accentBg: AppColors.orangeLight,
                      ),
                      HomeInfoItemWidget(
                        title: 'طلبات مرفوضة اليوم',
                        value: AppFormatters.number(info.dailyRejectedRequests),
                        icon: Icons.cancel_outlined,
                        accentColor: AppColors.error,
                        accentBg: AppColors.errorLight,
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),

                  // ملخص مالي تراكمي مختصر
                  CustomMainCard(
                    onTap: () => onSwitchTab != null ? onSwitchTab!(3) : null,
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            const Icon(
                              Icons.account_balance_rounded,
                              color: AppColors.brandPurple,
                              size: 20,
                            ),
                            const SizedBox(width: 8),
                            Text(
                              AppStrings.financialBalance,
                              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                                    fontWeight: FontWeight.w700,
                                  ),
                            ),
                            const Spacer(),
                            const Icon(
                              Icons.arrow_forward_ios_rounded,
                              size: 14,
                              color: AppColors.textHint,
                            ),
                          ],
                        ),
                        const SizedBox(height: 12),
                        Row(
                          children: [
                            Expanded(
                              child: _CumulativeCol(
                                label: AppStrings.totalDueAmount,
                                value: AppFormatters.money(info.totalDueAmount),
                                color: AppColors.textPrimary,
                              ),
                            ),
                            Expanded(
                              child: _CumulativeCol(
                                label: AppStrings.totalPaidAmount,
                                value: AppFormatters.money(info.totalPaidAmount),
                                color: AppColors.success,
                              ),
                            ),
                            Expanded(
                              child: _CumulativeCol(
                                label: AppStrings.totalRemainingAmount,
                                value: AppFormatters.money(info.totalRemainingAmount),
                                color: AppColors.primaryOrange,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 20),

                  // أحدث العمليات
                  _SectionHeader(
                    title: 'أحدث ${AppStrings.operations}',
                    actionLabel: AppStrings.all,
                    onAction: () => onSwitchTab != null ? onSwitchTab!(1) : null,
                  ),
                  const SizedBox(height: 10),
                  ...recentOps.map(
                    (op) => Padding(
                      padding: const EdgeInsets.only(bottom: 10),
                      child: OperationWidget(
                        operation: op,
                        onTap: () => context.push(
                          AppRoutes.operationDetail,
                          extra: op.numberRequest,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        backgroundColor: AppColors.primaryOrange,
        foregroundColor: Colors.white,
        onPressed: () => context.push(AppRoutes.createRequest),
        icon: const Icon(Icons.add_rounded),
        label: const Text(
          AppStrings.activateAccount,
          style: TextStyle(fontFamily: 'Tajawal', fontWeight: FontWeight.w700),
        ),
      ),
    );
  }
}

class _HeroStat extends StatelessWidget {
  const _HeroStat({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: TextStyle(
            fontFamily: 'Tajawal',
            fontSize: 11,
            fontWeight: FontWeight.w400,
            color: Colors.white.withValues(alpha: 0.9),
          ),
        ),
        const SizedBox(height: 2),
        Text(
          value,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: const TextStyle(
            fontFamily: 'Tajawal',
            fontSize: 14,
            fontWeight: FontWeight.w700,
            color: Colors.white,
          ),
        ),
      ],
    );
  }
}

class _QuickActionButton extends StatelessWidget {
  const _QuickActionButton({
    required this.icon,
    required this.label,
    required this.color,
    required this.bg,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final Color color;
  final Color bg;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: bg,
      borderRadius: BorderRadius.circular(14),
      child: InkWell(
        borderRadius: BorderRadius.circular(14),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon, color: color, size: 20),
              const SizedBox(width: 8),
              Flexible(
                child: Text(
                  label,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontFamily: 'Tajawal',
                    fontSize: 12.5,
                    fontWeight: FontWeight.w700,
                    color: color,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _SectionHeader extends StatelessWidget {
  const _SectionHeader({
    required this.title,
    required this.actionLabel,
    required this.onAction,
  });

  final String title;
  final String actionLabel;
  final VoidCallback onAction;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Text(
          title,
          style: Theme.of(context).textTheme.titleLarge,
        ),
        const Spacer(),
        TextButton(
          onPressed: onAction,
          style: TextButton.styleFrom(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            minimumSize: Size.zero,
            tapTargetSize: MaterialTapTargetSize.shrinkWrap,
          ),
          child: Text(actionLabel),
        ),
      ],
    );
  }
}

class _CumulativeCol extends StatelessWidget {
  const _CumulativeCol({
    required this.label,
    required this.value,
    required this.color,
  });

  final String label;
  final String value;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: Theme.of(context).textTheme.labelSmall?.copyWith(color: AppColors.textHint),
        ),
        const SizedBox(height: 3),
        Text(
          value,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: TextStyle(
            fontFamily: 'Tajawal',
            fontSize: 12.5,
            fontWeight: FontWeight.w700,
            color: color,
          ),
        ),
      ],
    );
  }
}
