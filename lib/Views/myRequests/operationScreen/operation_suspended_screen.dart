import 'package:material_ui/material_ui.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:yexpress_app/Constants/app_colors.dart';
import 'package:yexpress_app/Constants/app_strings.dart';
import 'package:yexpress_app/Controllers/app_state_provider.dart';
import 'package:yexpress_app/CustomWidgets/empty_state_widget.dart';
import 'package:yexpress_app/CustomWidgets/operation_widget.dart';
import 'package:yexpress_app/Utils/custom_toast.dart';
import 'package:yexpress_app/Utils/routing_manager.dart';

/// قائمة العمليات المعلّقة/الموقوفة (`OperationSuspendedScreen`).
class OperationSuspendedScreen extends StatelessWidget {
  const OperationSuspendedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final state = context.watch<AppStateProvider>();
    final suspended = state.suspendedOperations;

    if (suspended.isEmpty) {
      return const EmptyStateWidget(
        icon: Icons.verified_outlined,
        title: AppStrings.noOperations,
        subtitle: 'لا توجد طلبات معلّقة حالياً',
      );
    }

    return ListView.separated(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 88),
      itemCount: suspended.length,
      separatorBuilder: (_, _) => const SizedBox(height: 12),
      itemBuilder: (context, index) {
        final op = suspended[index];
        return Column(
          children: [
            OperationWidget(
              operation: op,
              onTap: () => context.push(
                AppRoutes.operationDetail,
                extra: op.numberRequest,
              ),
            ),
            const SizedBox(height: 6),
            SizedBox(
              width: double.infinity,
              child: OutlinedButton.icon(
                style: OutlinedButton.styleFrom(
                  minimumSize: const Size.fromHeight(42),
                  side: const BorderSide(color: AppColors.primaryOrange),
                  foregroundColor: AppColors.primaryOrange,
                ),
                onPressed: () {
                  state.resendOperation(op.numberRequest);
                  CustomToast.show(
                    context,
                    AppStrings.requestUpdatedSuccess,
                    type: ToastType.success,
                  );
                },
                icon: const Icon(Icons.refresh_rounded, size: 18),
                label: const Text('إعادة إرسال للمراجعة'),
              ),
            ),
          ],
        );
      },
    );
  }
}
