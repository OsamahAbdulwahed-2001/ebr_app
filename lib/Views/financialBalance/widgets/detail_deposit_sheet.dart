import 'package:material_ui/material_ui.dart';
import 'package:yexpress_app/Constants/app_colors.dart';
import 'package:yexpress_app/Constants/app_strings.dart';
import 'package:yexpress_app/CustomWidgets/attachments_widget.dart';
import 'package:yexpress_app/Models/detail_deposit_model.dart';
import 'package:yexpress_app/Utils/formatters.dart';

/// ورقة سفلية لعرض تفاصيل الإيداع لتاريخ محدد (مقابل `showDetailDeposit`).
Future<void> showDetailDepositSheet(
  BuildContext context,
  DetailDepositModel deposit,
) {
  return showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    backgroundColor: AppColors.surface,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
    ),
    builder: (ctx) => SafeArea(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(20, 12, 20, 24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Container(
                width: 44,
                height: 4,
                decoration: BoxDecoration(
                  color: AppColors.border,
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
            ),
            const SizedBox(height: 16),
            Text(
              '${AppStrings.depositDetailsForDate}${AppFormatters.shortDate(deposit.date)}',
              style: Theme.of(ctx).textTheme.titleLarge,
            ),
            const SizedBox(height: 4),
            Text(
              'المرجع: ${deposit.referenceNumber} • ${deposit.statusLabel}',
              style: Theme.of(ctx).textTheme.bodySmall,
            ),
            const SizedBox(height: 16),
            const Divider(),
            const SizedBox(height: 12),
            _AmountLine(label: AppStrings.dueAmount, value: AppFormatters.money(deposit.dueAmount)),
            _AmountLine(
              label: AppStrings.paidAmount,
              value: AppFormatters.money(deposit.paidAmount),
              valueColor: AppColors.success,
            ),
            _AmountLine(
              label: AppStrings.remainingAmount,
              value: AppFormatters.money(deposit.remainingAmount),
              valueColor: deposit.remainingAmount > 0 ? AppColors.primaryOrange : AppColors.textPrimary,
            ),
            const SizedBox(height: 14),
            const Divider(),
            const SizedBox(height: 12),
            Text(
              AppStrings.adminNote,
              style: Theme.of(ctx).textTheme.titleSmall?.copyWith(
                    color: AppColors.brandPurple,
                    fontWeight: FontWeight.w700,
                  ),
            ),
            const SizedBox(height: 6),
            Text(
              deposit.adminNote.isEmpty ? AppStrings.noNote : deposit.adminNote,
              style: Theme.of(ctx).textTheme.bodyMedium?.copyWith(
                    color: deposit.adminNote.isEmpty ? AppColors.textHint : AppColors.textPrimary,
                  ),
            ),
            const SizedBox(height: 14),
            Text(
              'المرفقات',
              style: Theme.of(ctx).textTheme.titleSmall?.copyWith(
                    color: AppColors.brandPurple,
                    fontWeight: FontWeight.w700,
                  ),
            ),
            const SizedBox(height: 8),
            AttachmentsWidget(attachments: deposit.attachments, readOnly: true),
            const SizedBox(height: 20),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () => Navigator.of(ctx).pop(),
                child: const Text(AppStrings.close),
              ),
            ),
          ],
        ),
      ),
    ),
  );
}

class _AmountLine extends StatelessWidget {
  const _AmountLine({
    required this.label,
    required this.value,
    this.valueColor = AppColors.textPrimary,
  });

  final String label;
  final String value;
  final Color valueColor;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 5),
      child: Row(
        children: [
          Text(label, style: Theme.of(context).textTheme.bodyMedium),
          const Spacer(),
          Text(
            value,
            style: TextStyle(
              fontFamily: 'Tajawal',
              fontSize: 15,
              fontWeight: FontWeight.w700,
              color: valueColor,
            ),
          ),
        ],
      ),
    );
  }
}
