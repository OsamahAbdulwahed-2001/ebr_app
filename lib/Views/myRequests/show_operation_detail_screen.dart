import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import 'package:yexpress_app/Constants/app_colors.dart';
import 'package:yexpress_app/Constants/app_strings.dart';
import 'package:yexpress_app/Controllers/app_state_provider.dart';
import 'package:yexpress_app/CustomWidgets/app_card.dart';
import 'package:yexpress_app/CustomWidgets/attachments_widget.dart';
import 'package:yexpress_app/CustomWidgets/custom_button.dart';
import 'package:yexpress_app/CustomWidgets/empty_state_widget.dart';
import 'package:yexpress_app/CustomWidgets/operation_widget.dart';
import 'package:yexpress_app/Models/operation_model.dart';
import 'package:yexpress_app/Utils/custom_toast.dart';
import 'package:yexpress_app/Utils/formatters.dart';

/// شاشة تفاصيل الطلب (`ShowOperationDetailScreen` — `/homeScreen/ShowOperationDetailScreen`).
class ShowOperationDetailScreen extends StatelessWidget {
  const ShowOperationDetailScreen({super.key, required this.requestNumber});

  final String requestNumber;

  @override
  Widget build(BuildContext context) {
    final state = context.watch<AppStateProvider>();
    final op = state.findOperationById(requestNumber);

    if (op == null) {
      return Scaffold(
        appBar: AppBar(title: const Text(AppStrings.orderDetails)),
        body: const EmptyStateWidget(
          icon: Icons.error_outline_rounded,
          title: AppStrings.noData,
        ),
      );
    }

    return Scaffold(
      appBar: AppBar(title: const Text(AppStrings.orderDetails)),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          CustomMainCard(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            op.clientName,
                            style: Theme.of(context).textTheme.titleLarge,
                          ),
                          const SizedBox(height: 4),
                          Text(
                            op.numberRequest,
                            style: Theme.of(context).textTheme.bodySmall,
                          ),
                        ],
                      ),
                    ),
                    OperationStatusBadge(status: op.status),
                  ],
                ),
                const SizedBox(height: 14),
                const Divider(),
                const SizedBox(height: 12),
                _DetailRow(label: AppStrings.phoneNumber, value: op.phone),
                _DetailRow(
                  label: AppStrings.activationCode,
                  value: op.activationCode,
                  trailing: IconButton(
                    padding: EdgeInsets.zero,
                    constraints: const BoxConstraints(),
                    tooltip: 'نسخ الرمز',
                    onPressed: () {
                      Clipboard.setData(ClipboardData(text: op.activationCode));
                      CustomToast.show(context, 'تم نسخ رمز التفعيل', type: ToastType.info);
                    },
                    icon: const Icon(Icons.copy_rounded, size: 18, color: AppColors.primaryOrange),
                  ),
                ),
                _DetailRow(label: 'المدينة / الفرع', value: '${op.cityName} • ${op.branch}'),
                _DetailRow(
                  label: 'تاريخ العملية',
                  value: AppFormatters.dateTimeArabic(op.createdAt),
                ),
              ],
            ),
          ),
          const SizedBox(height: 14),
          CustomMainCard(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'التفاصيل المالية',
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w700,
                        color: AppColors.brandPurple,
                      ),
                ),
                const SizedBox(height: 12),
                _DetailRow(label: AppStrings.dueAmount, value: AppFormatters.money(op.dueAmount)),
                _DetailRow(
                  label: AppStrings.paidAmount,
                  value: AppFormatters.money(op.paidAmount),
                  valueColor: AppColors.success,
                ),
                _DetailRow(
                  label: AppStrings.remainingAmount,
                  value: AppFormatters.money(op.remainingAmount),
                  valueColor: op.remainingAmount > 0 ? AppColors.primaryOrange : AppColors.textPrimary,
                ),
              ],
            ),
          ),
          const SizedBox(height: 14),
          CustomMainCard(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  AppStrings.adminNote,
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w700,
                        color: AppColors.brandPurple,
                      ),
                ),
                const SizedBox(height: 8),
                Text(
                  op.noteAdmin.isEmpty ? AppStrings.noNote : op.noteAdmin,
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: op.noteAdmin.isEmpty ? AppColors.textHint : AppColors.textPrimary,
                      ),
                ),
                if (op.userNote.isNotEmpty) ...[
                  const SizedBox(height: 14),
                  const Divider(),
                  const SizedBox(height: 12),
                  Text(
                    AppStrings.yourNote,
                    style: Theme.of(context).textTheme.titleSmall?.copyWith(
                          fontWeight: FontWeight.w700,
                          color: AppColors.textPrimary,
                        ),
                  ),
                  const SizedBox(height: 6),
                  Text(op.userNote, style: Theme.of(context).textTheme.bodyMedium),
                ],
              ],
            ),
          ),
          const SizedBox(height: 14),
          CustomMainCard(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'المرفقات',
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w700,
                        color: AppColors.brandPurple,
                      ),
                ),
                const SizedBox(height: 10),
                AttachmentsWidget(attachments: op.attachments, readOnly: true),
              ],
            ),
          ),
          if (op.isSuspended || op.status == OperationStatus.suspended) ...[
            const SizedBox(height: 20),
            BrandButton(
              label: 'إعادة إرسال طلب التفعيل',
              icon: Icons.refresh_rounded,
              isSecondary: true,
              onPressed: () {
                state.resendOperation(op.numberRequest);
                CustomToast.show(context, AppStrings.requestUpdatedSuccess, type: ToastType.success);
              },
            ),
          ],
          const SizedBox(height: 16),
        ],
      ),
    );
  }
}

class _DetailRow extends StatelessWidget {
  const _DetailRow({
    required this.label,
    required this.value,
    this.valueColor = AppColors.textPrimary,
    this.trailing,
  });

  final String label;
  final String value;
  final Color valueColor;
  final Widget? trailing;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        children: [
          Text(
            label,
            style: Theme.of(context).textTheme.bodyMedium,
          ),
          const Spacer(),
          Text(
            value,
            style: TextStyle(
              fontFamily: 'Tajawal',
              fontSize: 14,
              fontWeight: FontWeight.w700,
              color: valueColor,
            ),
          ),
          if (trailing != null) ...[
            const SizedBox(width: 6),
            trailing!,
          ],
        ],
      ),
    );
  }
}
