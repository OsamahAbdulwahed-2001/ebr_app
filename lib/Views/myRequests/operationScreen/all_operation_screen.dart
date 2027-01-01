import 'package:material_ui/material_ui.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:yexpress_app/Constants/app_colors.dart';
import 'package:yexpress_app/Constants/app_strings.dart';
import 'package:yexpress_app/Controllers/app_state_provider.dart';
import 'package:yexpress_app/CustomWidgets/empty_state_widget.dart';
import 'package:yexpress_app/CustomWidgets/filter_widget.dart';
import 'package:yexpress_app/CustomWidgets/operation_widget.dart';
import 'package:yexpress_app/Models/operation_model.dart';
import 'package:yexpress_app/Utils/formatters.dart';
import 'package:yexpress_app/Utils/routing_manager.dart';

/// قائمة جميع العمليات (`AllOperationScreen`).
class AllOperationScreen extends StatefulWidget {
  const AllOperationScreen({super.key});

  @override
  State<AllOperationScreen> createState() => _AllOperationScreenState();
}

class _AllOperationScreenState extends State<AllOperationScreen> {
  OperationStatus? _selectedStatus;
  OperationSortOrder _sortOrder = OperationSortOrder.newest;
  DateTimeRange? _dateRange;

  Future<void> _pickDateRange() async {
    final now = DateTime.now();
    final picked = await showDateRangePicker(
      context: context,
      firstDate: now.subtract(const Duration(days: 365)),
      lastDate: now.add(const Duration(days: 1)),
      initialDateRange: _dateRange,
      saveText: AppStrings.confirm,
      cancelText: AppStrings.cancel,
      helpText: AppStrings.filterByDate,
    );
    if (picked != null) {
      setState(() => _dateRange = picked);
    }
  }

  @override
  Widget build(BuildContext context) {
    final allOps = context.watch<AppStateProvider>().operations;
    var filtered = allOps.where((op) {
      if (_selectedStatus != null && op.status != _selectedStatus) return false;
      if (_dateRange != null) {
        final d = DateTime(op.createdAt.year, op.createdAt.month, op.createdAt.day);
        final start = DateTime(_dateRange!.start.year, _dateRange!.start.month, _dateRange!.start.day);
        final end = DateTime(_dateRange!.end.year, _dateRange!.end.month, _dateRange!.end.day);
        if (d.isBefore(start) || d.isAfter(end)) return false;
      }
      return true;
    }).toList();

    filtered.sort((a, b) => _sortOrder == OperationSortOrder.newest
        ? b.createdAt.compareTo(a.createdAt)
        : a.createdAt.compareTo(b.createdAt));

    final dateLabel = _dateRange == null
        ? null
        : '${AppFormatters.shortDate(_dateRange!.start)}${AppStrings.toDate}${AppFormatters.shortDate(_dateRange!.end)}';

    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
          child: FilterWidget(
            selectedStatus: _selectedStatus,
            sortOrder: _sortOrder,
            dateRangeLabel: dateLabel,
            onStatusChanged: (s) => setState(() => _selectedStatus = s),
            onSortChanged: (o) => setState(() => _sortOrder = o),
            onPickDateRange: _pickDateRange,
          ),
        ),
        if (_dateRange != null)
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Align(
              alignment: AlignmentDirectional.centerStart,
              child: TextButton.icon(
                onPressed: () => setState(() => _dateRange = null),
                icon: const Icon(Icons.close_rounded, size: 16),
                label: const Text('مسح فلتر التاريخ'),
                style: TextButton.styleFrom(
                  foregroundColor: AppColors.error,
                  padding: EdgeInsets.zero,
                ),
              ),
            ),
          ),
        Expanded(
          child: filtered.isEmpty
              ? const EmptyStateWidget(
                  icon: Icons.inbox_outlined,
                  title: AppStrings.noOperations,
                  subtitle: 'جرّب تغيير معايير الفلترة أو إضافة طلب جديد',
                )
              : ListView.separated(
                  padding: const EdgeInsets.fromLTRB(16, 8, 16, 88),
                  itemCount: filtered.length,
                  separatorBuilder: (_, _) => const SizedBox(height: 10),
                  itemBuilder: (context, index) {
                    final op = filtered[index];
                    return OperationWidget(
                      operation: op,
                      onTap: () => context.push(
                        AppRoutes.operationDetail,
                        extra: op.numberRequest,
                      ),
                    );
                  },
                ),
        ),
      ],
    );
  }
}
