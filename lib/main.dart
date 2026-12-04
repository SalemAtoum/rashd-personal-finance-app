import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:flutter_localizations/flutter_localizations.dart'; // سطر جديد
import 'package:rashd1/core/constants/app_colors.dart';
import 'package:rashd1/presentation/screens/auth/auth_wrapper.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await initializeDateFormatting('ar_JO', null);
  

  // تأكد من تهيئة الفلاتر أولاً ✨
  WidgetsFlutterBinding.ensureInitialized();
  
  // فتح الذاكرة وتخزينها في متغير مؤقت
  final prefs = await SharedPreferences.getInstance();
  
  runApp(
    ProviderScope(
      overrides: [
        // رح نمرر نسخة الذاكرة للـ Provider عشان يستخدمها فوراً ✨
        sharedPreferencesProvider.overrideWithValue(prefs),
      ],
      child: const RashdApp(),
    ),
  );
}

// تعريف الـ Provider الخاص بالذاكرة ✨
final sharedPreferencesProvider = Provider<SharedPreferences>((ref) {
  throw UnimplementedError();
});


class RashdApp extends StatelessWidget {
  const RashdApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'رَشْد',
      debugShowCheckedModeBanner: false,
      
      // إعدادات اللغة العربية والاتجاه RTL ✨
      locale: const Locale('ar', 'JO'),
      supportedLocales: const [Locale('ar', 'JO')],
      localizationsDelegates: const [
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],

      // داخل ملف main.dart - سطر 34 تقريباً
theme: ThemeData(
  useMaterial3: true,
  primaryColor: AppColors.primary,
  fontFamily: 'Cairo', // قم بتغيير 'Tajawal' إلى 'Cairo' ✨
  scaffoldBackgroundColor: AppColors.background,
),
      home: const AuthWrapper(),
    );
  }
}
