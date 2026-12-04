import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_text_styles.dart';
import '../../providers/app_providers.dart';

class ProfileScreen extends ConsumerWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final user = ref.watch(authProvider).user;
    final isPrivate = ref.watch(isPrivacyModeProvider);

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text('إدارة حساب رَشْد'),
        centerTitle: true,
        backgroundColor: Colors.white,
        elevation: 0.5,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: AppColors.textPrimary, size: 20),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          // 1. قسم الصورة والمعلومات الأساسية ✨
          Center(
            child: Column(
              children: [
                Stack(
                  children: [
                    CircleAvatar(
                      radius: 50,
                      backgroundColor: AppColors.primary.withOpacity(0.1),
                      child: Text(
                        (user?.name != null && user!.name.isNotEmpty) ? user.name[0].toUpperCase() : 'U',
                        style: const TextStyle(fontSize: 40, fontWeight: FontWeight.bold, color: AppColors.primary),
                      ),
                    ),
                    const Positioned(
                      bottom: 0,
                      right: 0,
                      child: CircleAvatar(
                        radius: 18,
                        backgroundColor: AppColors.primary,
                        child: Icon(Icons.edit, color: Colors.white, size: 18),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                Text(user?.name ?? 'المستخدم', style: AppTextStyles.headlineSmall),
                Text(user?.email ?? 'user@rashd.jo', style: AppTextStyles.bodyMedium.copyWith(color: Colors.grey)),
              ],
            ),
          ),

          const SizedBox(height: 32),

          // 2. قسم الإعدادات المالية (المحرك الحقيقي) ✨
          _buildSectionTitle('الإعدادات المالية'),
          _buildProfileTile(
            icon: Icons.account_balance_wallet_outlined,
            title: 'إجمالي الدخل الشهري',
            subtitle: '1,200.00 د.أ',
            onTap: () {},
          ),
          _buildProfileTile(
            icon: Icons.trending_down_rounded,
            title: 'الالتزامات الثابتة',
            subtitle: '450.00 د.أ (قروض، إيجار...)',
            onTap: () {},
          ),

          const SizedBox(height: 24),

          // 3. قسم الخصوصية (اللي اتفقنا عليه) ✨
          _buildSectionTitle('الخصوصية والأمان'),
          SwitchListTile(
            secondary: Icon(Icons.security_outlined, color: isPrivate ? AppColors.primary : Colors.grey),
            title: const Text('وضع الخصوصية', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
            subtitle: const Text('إخفاء الأرقام الحساسة في الداشبورد', style: TextStyle(fontSize: 12)),
            value: isPrivate,
            onChanged: (val) => ref.read(isPrivacyModeProvider.notifier).toggle(val),
            activeColor: AppColors.primary,
          ),

          const SizedBox(height: 24),

          // 4. قسم الدعم والخروج
          _buildSectionTitle('عام'),
          _buildProfileTile(icon: Icons.help_outline, title: 'مركز المساعدة', onTap: () {}),
          
          // ويدجت تسجيل الخروج المصلّح ✨
          _buildSettingsItem(
            title: 'تسجيل الخروج',
            icon: Icons.logout_rounded,
            textColor: Colors.red,
            onTap: () {
              showDialog(
                context: context,
                builder: (context) => AlertDialog(
                  title: const Text('تسجيل الخروج'),
                  content: const Text('هل أنت متأكد أنك تريد مغادرة رَشْد؟'),
                  actions: [
                    TextButton(
                      onPressed: () => Navigator.pop(context), 
                      child: const Text('إلغاء')
                    ),
                    TextButton(
                      onPressed: () {
                        Navigator.pop(context);
                        ref.read(authProvider.notifier).logout();
                      }, 
                      child: const Text('خروج', style: TextStyle(color: Colors.red))
                    ),
                  ],
                ),
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12, right: 8),
      child: Text(title, style: const TextStyle(color: Colors.grey, fontWeight: FontWeight.bold, fontSize: 13)),
    );
  }

  Widget _buildProfileTile({
    required IconData icon, 
    required String title, 
    String? subtitle, 
    required VoidCallback onTap,
    Color? textColor,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.02), blurRadius: 10)],
      ),
      child: ListTile(
        leading: Icon(icon, color: textColor ?? AppColors.primary),
        title: Text(title, style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14, color: textColor)),
        subtitle: subtitle != null ? Text(subtitle, style: const TextStyle(fontSize: 12)) : null,
        trailing: const Icon(Icons.arrow_forward_ios, size: 14, color: Colors.grey),
        onTap: onTap,
      ),
    );
  }

  // تصليح الدالة اللي كانت تسبب الإيرور ✨
  Widget _buildSettingsItem({
    required String title, 
    required IconData icon, 
    required Color textColor, 
    required VoidCallback onTap
  }) {
    return _buildProfileTile(
      icon: icon,
      title: title,
      onTap: onTap,
      textColor: textColor,
    );
  }
}