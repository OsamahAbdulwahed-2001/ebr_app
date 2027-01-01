import 'package:material_ui/material_ui.dart';
import 'package:yexpress_app/Constants/app_colors.dart';
import 'package:yexpress_app/Constants/app_strings.dart';
import 'package:yexpress_app/CustomWidgets/app_card.dart';
import 'package:yexpress_app/Models/operation_model.dart';
import 'package:yexpress_app/Utils/formatters.dart';

/// شارة حالة العملية.
class OperationStatusBadge extends StatelessWidget {
  const OperationStatusBadge({super.key, required this.status});

  final OperationStatus status;

  @override
  Widget build(BuildContext context) {
    final (bg, fg, icon) = switch (status) {
      OperationStatus.approved => (
          AppColors.successLight,
          AppColors.success,
          Icons.check_circle_outline_rounded,
        ),
      OperationStatus.pending => (
          AppColors.infoLight,
          AppColors.brandPurple,
          Icons.hourglass_top_rounded,
        ),
      OperationStatus.rejected => (
          AppColors.errorLight,
          AppColors.error,
          Icons.cancel_outlined,
        ),
      OperationStatus.suspended => (
          AppColors.warningLight,
          AppColors.warning,
          Icons.pause_circle_outline_rounded,
        ),
    };

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 14, color: fg),
          const SizedBox(width: 4),
          Text(
            status.label,
            style: TextStyle(
              fontFamily: 'Tajawal',
              fontSize: 11,
              fontWeight: FontWeight.w700,
              color: fg,
            ),
          ),
        ],
      ),
    );
  }
}

/// بطاقة عرض عملية/طلب (`OperationWidget`).
class OperationWidget extends StatelessWidget {
  const OperationWidget({
    super.key,
    required this.operation,
    required this.onTap,
  });

  final OperationModel operation;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return CustomMainCard(
      onTap: onTap,
      padding: const EdgeInsets.all(14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: AppColors.orangeLight,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Icon(
                  Icons.storefront_rounded,
                  color: AppColors.primaryOrange,
                  size: 20,
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      operation.clientName,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.w700,
                          ),
                    ),
                    Text(
                      '${operation.numberRequest} • ${operation.phone}',
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                  ],
                ),
              ),
              OperationStatusBadge(status: operation.status),
            ],
          ),
          const SizedBox(height: 12),
          const Divider(),
          const SizedBox(height: 10),
          Row(
            children: [
              Expanded(
                child: _MiniAmount(
                  label: AppStrings.dueAmount,
                  value: AppFormatters.money(operation.dueAmount),
                ),
              ),
              Expanded(
                child: _MiniAmount(
                  label: AppStrings.paidAmount,
                  value: AppFormatters.money(operation.paidAmount),
                  color: AppColors.success,
                ),
              ),
              Expanded(
                child: _MiniAmount(
                  label: AppStrings.remainingAmount,
                  value: AppFormatters.money(operation.remainingAmount),
                  color: operation.remainingAmount > 0 ? AppColors.primaryOrange : AppColors.textSecondary,
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Row(
            children: [
              const Icon(Icons.schedule_rounded, size: 14, color: AppColors.textHint),
              const SizedBox(width: 4),
              Text(
                AppFormatters.relativeArabic(operation.createdAt),
                style: Theme.of(context).textTheme.bodySmall,
              ),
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
              const SizedBox(width: 2),
              const Icon(
                Icons.arrow_forward_ios_rounded,
                size: 12,
                color: AppColors.brandPurple,
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _MiniAmount extends StatelessWidget {
  const _MiniAmount({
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
