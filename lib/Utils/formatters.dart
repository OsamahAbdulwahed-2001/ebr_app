import 'package:intl/intl.dart';
import 'package:yexpress_app/Constants/app_strings.dart';

/// دوال تنسيق الأرقام والتواريخ العربية.
abstract final class AppFormatters {
  static final NumberFormat _numberFormat = NumberFormat('#,##0', 'en_US');

  static String money(num value) => '${_numberFormat.format(value)} ${AppStrings.currency}';

  static String number(num value) => _numberFormat.format(value);

  static String shortDate(DateTime date) {
    final y = date.year.toString();
    final m = date.month.toString().padLeft(2, '0');
    final d = date.day.toString().padLeft(2, '0');
    return '$y/$m/$d';
  }

  static String dateTimeArabic(DateTime date) {
    final hour = date.hour > 12 ? date.hour - 12 : (date.hour == 0 ? 12 : date.hour);
    final minute = date.minute.toString().padLeft(2, '0');
    final period = date.hour >= 12 ? 'م' : 'ص';
    return '${shortDate(date)} • $hour:$minute $period';
  }

  static String relativeArabic(DateTime date) {
    final diff = DateTime.now().difference(date);
    if (diff.inMinutes < 1) return 'الآن';
    if (diff.inMinutes < 60) return 'منذ ${diff.inMinutes} دقيقة';
    if (diff.inHours < 24) return 'منذ ${diff.inHours} ساعة';
    if (diff.inDays == 1) return 'أمس';
    if (diff.inDays < 7) return 'منذ ${diff.inDays} أيام';
    return shortDate(date);
  }
}
