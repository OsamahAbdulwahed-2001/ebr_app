import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:yexpress_app/Constants/app_colors.dart';
import 'package:yexpress_app/Constants/app_strings.dart';
import 'package:yexpress_app/Controllers/app_state_provider.dart';
import 'package:yexpress_app/CustomWidgets/app_card.dart';
import 'package:yexpress_app/CustomWidgets/empty_state_widget.dart';
import 'package:yexpress_app/Utils/formatters.dart';
import 'package:yexpress_app/Views/financialBalance/widgets/detail_deposit_sheet.dart';

/// شاشة التقارير والرصيد المالي (`FinancialBalanceScreen`).
/// تستخدم `TabController` (مطابقة لـ `TickerProviderStateMixin` المرصود في المواصفات).
class FinancialBalanceScreen extends StatefulWidget {
  const FinancialBalanceScreen({super.key});

  @override
  State<FinancialBalanceScreen> createState() => _FinancialBalanceScreenState();
}

class _FinancialBalanceScreenState extends State<FinancialBalanceScreen>
    with SingleTickerProviderStateMixin {
  late final TabController _tabController;
  String _selectedQuarter = AppStrings.all;

  final _quarters = const [
    AppStrings.all,
    AppStrings.q1,
    AppStrings.q2,
    AppStrings.q3,
    AppStrings.q4,
  ];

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
    final balance = context.watch<AppStateProvider>().financialBalance;
    final paidRatio = balance.totalDue > 0
        ? (balance.totalPaid / balance.totalDue).clamp(0.0, 1.0)
        : 0.0;

    return Scaffold(
      appBar: AppBar(
        title: const Text(AppStrings.financialReports),
        bottom: TabBar(
          controller: _tabController,
          labelColor: AppColors.brandPurple,
          unselectedLabelColor: AppColors.textSecondary,
          indicatorColor: AppColors.primaryOrange,
          indicatorWeight: 3,
          labelStyle: const TextStyle(fontFamily: 'Tajawal', fontWeight: FontWeight.w700),
          tabs: const [
            Tab(text: AppStrings.financialBalance),
            Tab(text: AppStrings.financialMovement),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          // التبويب الأول: ملخص الرصيد المالي
          ListView(
            padding: const EdgeInsets.all(16),
            children: [
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  gradient: AppColors.brandGradient,
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: [
                    BoxShadow(
                      color: AppColors.brandPurple.withValues(alpha: 0.22),
                      blurRadius: 16,
                      offset: const Offset(0, 6),
                    ),
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      AppStrings.totalDueAmount,
                      style: TextStyle(
                        fontFamily: 'Tajawal',
                        fontSize: 13,
                        color: Colors.white.withValues(alpha: 0.85),
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      AppFormatters.money(balance.totalDue),
                      style: const TextStyle(
                        fontFamily: 'Tajawal',
                        fontSize: 28,
                        fontWeight: FontWeight.w700,
                        color: Colors.white,
                      ),
                    ),
                    const SizedBox(height: 16),
                    ClipRRect(
                      borderRadius: BorderRadius.circular(8),
                      child: LinearProgressIndicator(
                        value: paidRatio,
                        minHeight: 8,
                        backgroundColor: Colors.white.withValues(alpha: 0.2),
                        color: AppColors.accentYellow,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'نسبة السداد ${(paidRatio * 100).round()}%',
                      style: TextStyle(
                        fontFamily: 'Tajawal',
                        fontSize: 12,
                        fontWeight: FontWeight.w500,
                        color: Colors.white.withValues(alpha: 0.9),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  Expanded(
                    child: _SummaryBox(
                      label: AppStrings.totalPaidAmount,
                      value: AppFormatters.money(balance.totalPaid),
                      color: AppColors.success,
                      bg: AppColors.successLight,
                      icon: Icons.check_circle_outline_rounded,
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: _SummaryBox(
                      label: AppStrings.totalRemainingAmount,
                      value: AppFormatters.money(balance.totalRemaining),
                      color: AppColors.primaryOrange,
                      bg: AppColors.orangeLight,
                      icon: Icons.pending_outlined,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 10),
              Row(
                children: [
                  Expanded(
                    child: _SummaryBox(
                      label: 'الرصيد اليومي',
                      value: AppFormatters.money(balance.dailyBalance),
                      color: AppColors.brandPurple,
                      bg: AppColors.purpleLight,
                      icon: Icons.today_rounded,
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: _SummaryBox(
                      label: 'المبالغ المسحوبة',
                      value: AppFormatters.money(balance.withdrawnAmount),
                      color: AppColors.textPrimary,
                      bg: AppColors.surfaceMuted,
                      icon: Icons.outbox_rounded,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 20),
              Text(
                'آخر الإيداعات',
                style: Theme.of(context).textTheme.titleLarge,
              ),
              const SizedBox(height: 10),
              ...balance.movements.take(3).map(
                    (dep) => Padding(
                      padding: const EdgeInsets.only(bottom: 10),
                      child: _MovementCard(
                        date: dep.date,
                        reference: dep.referenceNumber,
                        status: dep.statusLabel,
                        due: dep.dueAmount,
                        paid: dep.paidAmount,
                        remaining: dep.remainingAmount,
                        onTap: () => showDetailDepositSheet(context, dep),
                      ),
                    ),
                  ),
            ],
          ),

          // التبويب الثاني: الحركة المالية مع فلاتر الأرباع
          Column(
            children: [
              SizedBox(
                height: 56,
                child: ListView.separated(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                  scrollDirection: Axis.horizontal,
                  itemCount: _quarters.length,
                  separatorBuilder: (_, _) => const SizedBox(width: 8),
                  itemBuilder: (context, index) {
                    final q = _quarters[index];
                    final selected = q == _selectedQuarter;
                    return ChoiceChip(
                      label: Text(q),
                      selected: selected,
                      showCheckmark: false,
                      onSelected: (_) => setState(() => _selectedQuarter = q),
                      selectedColor: AppColors.brandPurple,
                      backgroundColor: AppColors.surface,
                      side: BorderSide(
                        color: selected ? AppColors.brandPurple : AppColors.border,
                      ),
                      labelStyle: TextStyle(
                        fontFamily: 'Tajawal',
                        fontSize: 12,
                        fontWeight: FontWeight.w700,
                        color: selected ? Colors.white : AppColors.textSecondary,
                      ),
                    );
                  },
                ),
              ),
              Expanded(
                child: balance.movements.isEmpty
                    ? const EmptyStateWidget(
                        icon: Icons.receipt_long_outlined,
                        title: AppStrings.noData,
                      )
                    : ListView.separated(
                        padding: const EdgeInsets.fromLTRB(16, 4, 16, 24),
                        itemCount: balance.movements.length,
                        separatorBuilder: (_, _) => const SizedBox(height: 10),
                        itemBuilder: (context, index) {
                          final dep = balance.movements[index];
                          return _MovementCard(
                            date: dep.date,
                            reference: dep.referenceNumber,
                            status: dep.statusLabel,
                            due: dep.dueAmount,
                            paid: dep.paidAmount,
                            remaining: dep.remainingAmount,
                            onTap: () => showDetailDepositSheet(context, dep),
                          );
                        },
                      ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _SummaryBox extends StatelessWidget {
  const _SummaryBox({
    required this.label,
    required this.value,
    required this.color,
    required this.bg,
    required this.icon,
  });

  final String label;
  final String value;
  final Color color;
  final Color bg;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    return CustomMainCard(
      padding: const EdgeInsets.all(14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 36,
            height: 36,
            decoration: BoxDecoration(
              color: bg,
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(icon, color: color, size: 20),
          ),
          const SizedBox(height: 10),
          Text(
            value,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              fontFamily: 'Tajawal',
              fontSize: 15,
              fontWeight: FontWeight.w700,
              color: color,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            label,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: Theme.of(context).textTheme.bodySmall,
          ),
        ],
      ),
    );
  }
}

class _MovementCard extends StatelessWidget {
  const _MovementCard({
    required this.date,
    required this.reference,
    required this.status,
    required this.due,
    required this.paid,
    required this.remaining,
    required this.onTap,
  });

  final DateTime date;
  final String reference;
  final String status;
  final double due;
  final double paid;
  final double remaining;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final isComplete = remaining == 0;
    return CustomMainCard(
      onTap: onTap,
      padding: const EdgeInsets.all(14),
      child: Column(
        children: [
          Row(
            children: [
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: isComplete ? AppColors.successLight : AppColors.orangeLight,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(
                  isComplete ? Icons.check_circle_outline_rounded : Icons.account_balance_wallet_outlined,
                  color: isComplete ? AppColors.success : AppColors.primaryOrange,
                  size: 20,
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      AppFormatters.shortDate(date),
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.w700,
                          ),
                    ),
                    Text(reference, style: Theme.of(context).textTheme.bodySmall),
                  ],
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: isComplete ? AppColors.successLight : AppColors.purpleLight,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  status,
                  style: TextStyle(
                    fontFamily: 'Tajawal',
                    fontSize: 11,
                    fontWeight: FontWeight.w700,
                    color: isComplete ? AppColors.success : AppColors.brandPurple,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          const Divider(),
          const SizedBox(height: 8),
          Row(
            children: [
              Expanded(
                child: _ColValue(label: AppStrings.dueAmount, value: AppFormatters.money(due)),
              ),
              Expanded(
                child: _ColValue(
                  label: AppStrings.paidAmount,
                  value: AppFormatters.money(paid),
                  color: AppColors.success,
                ),
              ),
              Expanded(
                child: _ColValue(
                  label: AppStrings.remainingAmount,
                  value: AppFormatters.money(remaining),
                  color: remaining > 0 ? AppColors.primaryOrange : AppColors.textSecondary,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _ColValue extends StatelessWidget {
  const _ColValue({
    required this.label,
    required this.value,
    this.color = AppColors.textPrimary,
  });

  final String label;
  final String value;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: Theme.of(context).textTheme.labelSmall?.copyWith(color: AppColors.textHint)),
        const SizedBox(height: 2),
        Text(
          value,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: TextStyle(
            fontFamily: 'Tajawal',
            fontSize: 12,
            fontWeight: FontWeight.w700,
            color: color,
          ),
        ),
      ],
    );
  }
}
