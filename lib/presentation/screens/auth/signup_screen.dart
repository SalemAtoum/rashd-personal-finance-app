import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_text_styles.dart';

class SignUpScreen extends StatefulWidget { // حولناه لـ StatefulWidget عشان الـ Controllers ✨
  const SignUpScreen({super.key});

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  final _formKey = GlobalKey<FormState>();
  
  // تعريف الـ Controllers لكل الحقول ✨
  final _nameController = TextEditingController();
  final _nationalIdController = TextEditingController();
  final _phoneController = TextEditingController();
  final _emailController = TextEditingController();
  final _incomeController = TextEditingController();
  final _budgetController = TextEditingController();
  final _cityController = TextEditingController();
  final _passwordController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(backgroundColor: Colors.transparent, elevation: 0),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Form( // 1. تغليف النموذج بالـ Form ✨
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Column(
                  children: [
                    Image.asset(
                      'assets/images/Main_logo.png',
                      width: 100,
                      height: 100
                    ).animate().fadeIn().scale(delay: 200.ms),

                    const SizedBox(height: 24),
                    Text('إنشاء حساب جديد', style: AppTextStyles.headlineLarge),
                    const Text('ابدأ رحلة الاستقرار المالي اليوم', style: AppTextStyles.bodyMedium),
                  ],
                ),
              ),
              
              const SizedBox(height: 32),

              // 2. توزيع الحقول مع الـ Validators ✨
              _buildInput('الاسم الكامل', Icons.person_outline, _nameController, (v) => v!.isEmpty ? 'مطلوب' : null),
              _buildInput('الالرقم الوطني', Icons.badge_outlined, _nationalIdController, (v) => v!.length != 10 ? 'يجب أن يكون 10 خانات' : null),
              _buildInput('رقم الهاتف', Icons.phone_android_outlined, _phoneController, (v) => v!.isEmpty ? 'مطلوب' : null),
              _buildInput('البريد الإلكتروني', Icons.email_outlined, _emailController, (v) => !v!.contains('@') ? 'إيميل غير صحيح' : null),
              _buildInput('إجمالي الدخل الشهري', Icons.money, _incomeController, (v) => v!.isEmpty ? 'مطلوب' : null),
              _buildInput('الميزانية الشهرية المستهدفة', Icons.savings_outlined, _budgetController, (v) => v!.isEmpty ? 'مطلوب' : null),
              _buildInput('المدينة', Icons.location_city_outlined, _cityController, (v) => v!.isEmpty ? 'مطلوب' : null),
              _buildInput('كلمة المرور', Icons.lock_outline, _passwordController, (v) => v!.length < 6 ? 'قصيرة جداً' : null, isPassword: true),

              const SizedBox(height: 40),

              ElevatedButton(
                onPressed: () {
                  // 3. فحص البيانات قبل التنفيذ ✨
                  if (_formKey.currentState!.validate()) {
                    print("تم التحقق! جاري إنشاء حساب لـ ${_nameController.text}");
                  }
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primary,
                  minimumSize: const Size(double.infinity, 56),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                ),
                child: const Text('إنشاء الحساب', 
                  style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
              ),
              
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildInput(String hint, IconData icon, TextEditingController controller, String? Function(String?)? validator, {bool isPassword = false}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: TextFormField( // استبدال TextField بـ TextFormField ✨
        controller: controller,
        obscureText: isPassword,
        validator: validator,
        decoration: InputDecoration(
          hintText: hint,
          prefixIcon: Icon(icon, color: AppColors.primary, size: 20),
          filled: true,
          fillColor: Colors.white,
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(16), borderSide: BorderSide.none),
          errorStyle: const TextStyle(height: 0.5, fontSize: 10),
        ),
      ),
    );
  }
}