// lib/core/constants/app_constants.dart
class AppConstants {
  AppConstants._();

  static const String appName = 'رشد';
  static const String currencySymbol = 'د.أ';
  
  // أسماء صناديق البيانات (Hive Boxes)
  static const String userBox = 'user_box';
  static const String transactionsBox = 'transactions_box';
  static const String loansBox = 'loans_box';

  // إعدادات المسافات
  static const double spacingMD = 16.0;
  static const double radiusLG = 16.0;

  // أسماء الأشهر بالعربي للرسوم البيانية
  static const List<String> monthsArabic = [
    'يناير', 'فبراير', 'مارس', 'أبريل', 'مايو', 'يونيو',
    'يوليو', 'أغسطس', 'سبتمبر', 'أكتوبر', 'نوفمبر', 'ديسمبر',
  ];
}