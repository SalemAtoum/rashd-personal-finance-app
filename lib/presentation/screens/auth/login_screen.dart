import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:rashd1/presentation/providers/app_providers.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_text_styles.dart';
import 'signup_screen.dart';

class LoginScreen extends ConsumerStatefulWidget { // حولناه لـ Stateful عشان الـ Controllers ✨
  const LoginScreen({super.key});

  @override
  ConsumerState<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends ConsumerState<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 60),
        child: Form( // 1. تغليف النموذج بالـ Form ✨
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Column(
                  children: [
                    Image.asset('assets/images/Main_logo.png', width: 100)
                        .animate().fadeIn().scale(),
                    const SizedBox(height: 24),
                    Text('مرحباً بك في رَشْد', style: AppTextStyles.headlineLarge),
                    const Text('مستشارك المالي الذكي بانتظارك', style: AppTextStyles.bodyMedium),
                  ],
                ),
              ),
              
              const SizedBox(height: 50),

              // 2. حقول الإدخال مع الـ Validator ✨
              _buildTextField(
                hint: 'البريد الإلكتروني', 
                icon: Icons.email_outlined, 
                controller: _emailController,
                validator: (value) {
                  if (value == null || value.isEmpty) return 'البريد الإلكتروني مطلوب';
                  if (!value.contains('@')) return 'يرجى إدخال بريد صحيح';
                  return null;
                },
              ),
              const SizedBox(height: 20),
              _buildTextField(
                hint: 'كلمة المرور', 
                icon: Icons.lock_outline, 
                isPassword: true,
                controller: _passwordController,
                validator: (value) {
                  if (value == null || value.isEmpty) return 'كلمة المرور مطلوبة';
                  if (value.length < 6) return 'يجب أن تكون 6 خانات على الأقل';
                  return null;
                },
              ),

              Align(
                alignment: Alignment.centerLeft,
                child: TextButton(
                  onPressed: () {},
                  child: const Text('نسيت كلمة المرور؟', style: TextStyle(color: AppColors.primary)),
                ),
              ),

              const SizedBox(height: 30),

              ElevatedButton(
                onPressed: () {
                  // 3. التحقق قبل تسجيل الدخول ✨
                  if (_formKey.currentState!.validate()) {
                    ref.read(authProvider.notifier).login(
                      'سالم عتوم', 
                      _emailController.text
                    );
                  }
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primary,
                  minimumSize: const Size(double.infinity, 56),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                ),
                child: const Text('تسجيل الدخول', 
                  style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16)),
              ).animate().shimmer(delay: 1.seconds),

              const SizedBox(height: 24),

              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text('ليس لديك حساب؟'),
                  TextButton(
                    onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (context) => const SignUpScreen())),
                    child: const Text('أنشئ حساباً الآن', style: TextStyle(fontWeight: FontWeight.bold, color: AppColors.primary)),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTextField({
    required String hint, 
    required IconData icon, 
    bool isPassword = false,
    required TextEditingController controller,
    String? Function(String?)? validator,
  }) {
    return TextFormField( // استبدال TextField بـ TextFormField ✨
      controller: controller,
      obscureText: isPassword,
      validator: validator,
      decoration: InputDecoration(
        hintText: hint,
        prefixIcon: Icon(icon, color: AppColors.primary),
        filled: true,
        fillColor: Colors.white,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide.none,
        ),
        errorStyle: const TextStyle(height: 0.8), // لتحسين شكل رسالة الخطأ
      ),
    );
  }
}