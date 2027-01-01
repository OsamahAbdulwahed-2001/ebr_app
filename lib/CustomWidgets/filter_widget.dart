import 'package:material_ui/material_ui.dart';
import 'package:yexpress_app/Constants/app_colors.dart';
import 'package:yexpress_app/Constants/app_strings.dart';
import 'package:yexpress_app/Models/operation_model.dart';

enum OperationSortOrder { newest, oldest }

/// مكوّن الفلترة والترتيب (`FilterWidget`) بحسب الحالة والتاريخ.
class FilterWidget extends StatelessWidget {
  const FilterWidget({
    super.key,
    required this.selectedStatus,
    required this.sortOrder,
    required this.onStatusChanged,
    required this.onSortChanged,
    this.dateRangeLabel,
    this.onPickDateRange,
  });

  final OperationStatus? selectedStatus;
  final OperationSortOrder sortOrder;
  final ValueChanged<OperationStatus?> onStatusChanged;
  final ValueChanged<OperationSortOrder> onSortChanged;
  final String? dateRangeLabel;
  final VoidCallback? onPickDateRange;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            children: [
              _FilterChipItem(
                label: AppStrings.all,
                selected: selectedStatus == null,
                onTap: () => onStatusChanged(null),
              ),
              const SizedBox(width: 8),
              ...OperationStatus.values.map(
                (status) => Padding(
                  padding: const EdgeInsetsDirectional.only(end: 8),
                  child: _FilterChipItem(
                    label: status.label,
                    selected: selectedStatus == status,
                    onTap: () => onStatusChanged(status),
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 10),
        Row(
          children: [
            _CompactActionChip(
              icon: Icons.swap_vert_rounded,
              label: sortOrder == OperationSortOrder.newest
                  ? AppStrings.newest
                  : AppStrings.oldest,
              onTap: () => onSortChanged(
                sortOrder == OperationSortOrder.newest
                    ? OperationSortOrder.oldest
                    : OperationSortOrder.newest,
              ),
            ),
            if (onPickDateRange != null) ...[
              const SizedBox(width: 8),
              Flexible(
                child: _CompactActionChip(
                  icon: Icons.date_range_rounded,
                  label: dateRangeLabel ?? AppStrings.filterByDate,
                  highlighted: dateRangeLabel != null,
                  onTap: onPickDateRange!,
                ),
              ),
            ],
          ],
        ),
      ],
    );
  }
}

class _FilterChipItem extends StatelessWidget {
  const _FilterChipItem({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return ChoiceChip(
      label: Text(label),
      selected: selected,
      onSelected: (_) => onTap(),
      showCheckmark: false,
      selectedColor: AppColors.brandPurple,
      backgroundColor: AppColors.surface,
      side: BorderSide(color: selected ? AppColors.brandPurple : AppColors.border),
      labelStyle: TextStyle(
        fontFamily: 'Tajawal',
        fontSize: 12,
        fontWeight: FontWeight.w700,
        color: selected ? Colors.white : AppColors.textSecondary,
      ),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
    );
  }
}

class _CompactActionChip extends StatelessWidget {
  const _CompactActionChip({
    required this.icon,
    required this.label,
    required this.onTap,
    this.highlighted = false,
  });

  final IconData icon;
  final String label;
  final VoidCallback onTap;
  final bool highlighted;

  @override
  Widget build(BuildContext context) {
    final fg = highlighted ? AppColors.primaryOrange : AppColors.brandPurple;
    final bg = highlighted ? AppColors.orangeLight : AppColors.purpleLight;
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(10),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 7),
        decoration: BoxDecoration(
          color: bg,
          borderRadius: BorderRadius.circular(10),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 16, color: fg),
            const SizedBox(width: 6),
            Flexible(
              child: Text(
                label,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontFamily: 'Tajawal',
                  fontSize: 12,
                  fontWeight: FontWeight.w700,
                  color: fg,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
