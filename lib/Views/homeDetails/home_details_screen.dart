import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:yexpress_app/Constants/app_colors.dart';
import 'package:yexpress_app/Constants/app_strings.dart';
import 'package:yexpress_app/Controllers/app_state_provider.dart';
import 'package:yexpress_app/Utils/formatters.dart';
import 'package:yexpress_app/Views/homeDetails/widgets/home_info_item_widget.dart';

/// شاشة تفاصيل لوحة الرئيسية (`HomeDetailsScreen`).
/// تستخدم `TabController` (مطابقة لـ `TickerProviderStateMixin` المرصود في المواصفات).
class HomeDetailsScreen extends StatefulWidget {
  const HomeDetailsScreen({super.key});

  @override
  State<HomeDetailsScreen> createState() => _HomeDetailsScreenState();
}

class _HomeDetailsScreenState extends State<HomeDetailsScreen>
    with SingleTickerProviderStateMixin {
  late final TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final info = context.watch<AppStateProvider>().homeInfo;

    return Scaffold(
      appBar: AppBar(
        title: const Text(AppStrings.showDetails),
        bottom: TabBar(
          controller: _tabController,
          labelColor: AppColors.brandPurple,
          unselectedLabelColor: AppColors.textSecondary,
          indicatorColor: AppColors.primaryOrange,
          indicatorWeight: 3,
          labelStyle: const TextStyle(fontFamily: 'Tajawal', fontWeight: FontWeight.w700),
          tabs: const [
            Tab(text: 'مؤشرات اليوم'),
            Tab(text: 'الإجماليات التراكمية'),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          GridView.count(
            padding: const EdgeInsets.all(16),
            crossAxisCount: 2,
            mainAxisSpacing: 12,
            crossAxisSpacing: 12,
            childAspectRatio: 1.18,
            children: [
              HomeInfoItemWidget(
                title: AppStrings.todayOperations,
                value: AppFormatters.number(info.todayOperations),
                icon: Icons.receipt_long_rounded,
              ),
              HomeInfoItemWidget(
                title: AppStrings.todayActivatedAccounts,
                value: AppFormatters.number(info.totalDailyActivations),
                icon: Icons.verified_user_outlined,
                accentColor: AppColors.success,
                accentBg: AppColors.successLight,
              ),
              HomeInfoItemWidget(
                title: AppStrings.todayCommissionsTotal,
                value: AppFormatters.money(info.dailyCommission),
                icon: Icons.monetization_on_outlined,
                accentColor: AppColors.primaryOrange,
                accentBg: AppColors.orangeLight,
              ),
              HomeInfoItemWidget(
                title: AppStrings.todayDueTotal,
                value: AppFormatters.money(info.dailyDueAmount),
                icon: Icons.account_balance_wallet_outlined,
              ),
              HomeInfoItemWidget(
                title: AppStrings.todayPaidTotal,
                value: AppFormatters.money(info.dailyPaidAmount),
                icon: Icons.payments_outlined,
                accentColor: AppColors.success,
                accentBg: AppColors.successLight,
              ),
              HomeInfoItemWidget(
                title: AppStrings.todayRemainingTotal,
                value: AppFormatters.money(info.dailyRemainingAmount),
                icon: Icons.pending_actions_rounded,
                accentColor: AppColors.warning,
                accentBg: AppColors.warningLight,
              ),
            ],
          ),
          GridView.count(
            padding: const EdgeInsets.all(16),
            crossAxisCount: 2,
            mainAxisSpacing: 12,
            crossAxisSpacing: 12,
            childAspectRatio: 1.18,
            children: [
              HomeInfoItemWidget(
                title: 'إجمالي التفعيلات',
                value: AppFormatters.number(info.totalActivations),
                icon: Icons.group_add_outlined,
                accentColor: AppColors.success,
                accentBg: AppColors.successLight,
              ),
              HomeInfoItemWidget(
                title: 'إجمالي الطلبات المرفوضة',
                value: AppFormatters.number(info.rejectedRequests),
                icon: Icons.cancel_outlined,
                accentColor: AppColors.error,
                accentBg: AppColors.errorLight,
              ),
              HomeInfoItemWidget(
                title: AppStrings.totalDueAmount,
                value: AppFormatters.money(info.totalDueAmount),
                icon: Icons.account_balance_rounded,
              ),
              HomeInfoItemWidget(
                title: AppStrings.totalPaidAmount,
                value: AppFormatters.money(info.totalPaidAmount),
                icon: Icons.check_circle_outline_rounded,
                accentColor: AppColors.success,
                accentBg: AppColors.successLight,
              ),
              HomeInfoItemWidget(
                title: AppStrings.totalRemainingAmount,
                value: AppFormatters.money(info.totalRemainingAmount),
                icon: Icons.savings_outlined,
                accentColor: AppColors.primaryOrange,
                accentBg: AppColors.orangeLight,
              ),
            ],
          ),
        ],
      ),
    );
  }
}
