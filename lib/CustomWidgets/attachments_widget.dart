import 'package:material_ui/material_ui.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:yexpress_app/Constants/app_colors.dart';
import 'package:yexpress_app/Constants/app_strings.dart';

/// مكوّن المرفقات (`AttachmentsWidget`) مع إرفاق وهمي للعرض التجريبي.
class AttachmentsWidget extends StatelessWidget {
  const AttachmentsWidget({
    super.key,
    required this.attachments,
    this.onAddMockAttachment,
    this.onRemoveAttachment,
    this.readOnly = false,
  });

  final List<String> attachments;
  final VoidCallback? onAddMockAttachment;
  final ValueChanged<String>? onRemoveAttachment;
  final bool readOnly;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (!readOnly && onAddMockAttachment != null)
          InkWell(
            onTap: onAddMockAttachment,
            borderRadius: BorderRadius.circular(14),
            child: CustomPaint(
              painter: _DashedBorderPainter(
                color: AppColors.primaryOrange.withValues(alpha: 0.7),
                radius: 14,
              ),
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(vertical: 18, horizontal: 16),
                decoration: BoxDecoration(
                  color: AppColors.orangeLight.withValues(alpha: 0.5),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Column(
                  children: [
                    const Icon(
                      Icons.upload_file_rounded,
                      color: AppColors.primaryOrange,
                      size: 30,
                    ),
                    const SizedBox(height: 6),
                    Text(
                      AppStrings.attachFile,
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                            color: AppColors.primaryOrange,
                            fontWeight: FontWeight.w700,
                          ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      'اضغط لإضافة مرفق تجريبي (PDF / JPG)',
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                  ],
                ),
              ),
            ),
          ),
        if (attachments.isNotEmpty) ...[
          if (!readOnly) const SizedBox(height: 10),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: attachments.map((file) {
              return Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 7),
                decoration: BoxDecoration(
                  color: AppColors.purpleLight,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(
                      Icons.insert_drive_file_outlined,
                      size: 16,
                      color: AppColors.brandPurple,
                    ),
                    const SizedBox(width: 6),
                    Text(
                      file,
                      style: const TextStyle(
                        fontFamily: 'Tajawal',
                        fontSize: 12,
                        fontWeight: FontWeight.w500,
                        color: AppColors.brandPurple,
                      ),
                    ),
                    if (!readOnly && onRemoveAttachment != null) ...[
                      const SizedBox(width: 6),
                      InkWell(
                        onTap: () => onRemoveAttachment!(file),
                        child: SvgPicture.asset(
                          'assets/icons/x.svg',
                          width: 14,
                          height: 14,
                        ),
                      ),
                    ],
                  ],
                ),
              );
            }).toList(),
          ),
        ] else if (readOnly)
          Text(
            'لا توجد مرفقات',
            style: Theme.of(context).textTheme.bodySmall,
          ),
      ],
    );
  }
}

class _DashedBorderPainter extends CustomPainter {
  _DashedBorderPainter({required this.color, required this.radius});

  final Color color;
  final double radius;

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..strokeWidth = 1.4
      ..style = PaintingStyle.stroke;

    final rrect = RRect.fromRectAndRadius(Offset.zero & size, Radius.circular(radius));
    final path = Path()..addRRect(rrect);
    const dashWidth = 6.0;
    const dashSpace = 4.0;

    for (final metric in path.computeMetrics()) {
      var distance = 0.0;
      while (distance < metric.length) {
        final next = (distance + dashWidth).clamp(0.0, metric.length);
        canvas.drawPath(metric.extractPath(distance, next), paint);
        distance += dashWidth + dashSpace;
      }
    }
  }

  @override
  bool shouldRepaint(covariant _DashedBorderPainter oldDelegate) =>
      oldDelegate.color != color || oldDelegate.radius != radius;
}
