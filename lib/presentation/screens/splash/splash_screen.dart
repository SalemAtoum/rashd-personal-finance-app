import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:go_router/go_router.dart';
import '../../../core/constants/app_colors.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    // الانتقال للداشبورد بعد 3 ثوانٍ ✨
    Future.delayed(const Duration(seconds: 3), () {
      if (mounted) context.go('/dashboard');
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // استخدام اللون الكحلي الغامق من ملف الألوان ليبرز اللوجو ✨
      backgroundColor: AppColors.primaryDark, 
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // اللوجو مع أنيميشن "الظهور والارتفاع"
            Image.asset(
              'assets/images/Main_logo.png', // تأكد من المسار الصحيح
              width: 180,
            )
            .animate()
            .fadeIn(duration: 800.ms) // ظهور تدريجي
            .slideY(begin: 0.2, end: 0, curve: Curves.easeOutBack) // حركة للأعلى
            .then() // بعد الانتهاء..
            .shimmer(duration: 1200.ms), // إضافة لمعة ذكية على السهم الأخضر ✨

            const SizedBox(height: 24),
            
            // نص ترحيبي بسيط
            const Text(
              'ذكاء مالي.. لمستقبل مستدام',
              style: TextStyle(color: Colors.white54, fontSize: 14, letterSpacing: 1.2),
            ).animate().fadeIn(delay: 1.seconds),
          ],
        ),
      ),
    );
  }
}