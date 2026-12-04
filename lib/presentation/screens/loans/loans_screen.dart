import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

// الثوابت والستايلات
import 'package:rashd1/core/constants/app_colors.dart';
import 'package:rashd1/core/constants/app_text_styles.dart';

// الاستيرادات الأساسية للهيكلية
import 'package:rashd1/domain/entities/loan_entity.dart'; 
import 'package:rashd1/presentation/providers/app_providers.dart';
import 'package:rashd1/presentation/screens/loans/loan_checker_screen.dart';
import 'package:rashd1/presentation/screens/loans/loan_details_screen.dart'; 
import 'package:rashd1/presentation/widgets/common/shimmer_loader.dart';

class LoansScreen extends ConsumerWidget {
  const LoansScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final loansAsync = ref.watch(activeLoansProvider);
    final fmt = NumberFormat('#,##0', 'ar_JO');

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text('إدارة القروض والالتزامات', style: AppTextStyles.headlineMedium),
        centerTitle: true,
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: loansAsync.when(
        data: (loans) => CustomScrollView(
          physics: const BouncingScrollPhysics(),
          slivers: [
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: _buildCheckerPromotion(context),
              ),
            ),
            const SliverToBoxAdapter(
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 20, vertical: 8),
                child: Text('قروضك القائمة', style: AppTextStyles.headlineSmall),
              ),
            ),
            SliverPadding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              sliver: SliverList(
                delegate: SliverChildBuilderDelegate(
                  (context, index) {
                    final loan = loans[index];
                    return _buildLoanCard(loan, fmt, context)
                        .animate()
                        .fadeIn(delay: (index * 100).ms)
                        .slideY(begin: 0.2);
                  },
                  childCount: loans.length,
                ),
              ),
            ),
            const SliverToBoxAdapter(child: SizedBox(height: 100)),
          ],
        ),
        loading: () => const Center(child: ShimmerLoader(height: 400)),
        error: (_, __) => const Center(child: Text('حدث خطأ في تحميل القروض')),
      ),
    );
  }

  Widget _buildCheckerPromotion(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: AppColors.goldGradient,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [BoxShadow(color: AppColors.accent.withOpacity(0.3), blurRadius: 15)],
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.end, // لضمان بقاء الأيقونة على اليسار والنص يمين
            children: [
              const Expanded(
                child: Text('هل تخطط للحصول على قرض جديد؟',
                  style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16),
                  textAlign: TextAlign.right),
              ),
              const SizedBox(width: 12),
              const Icon(Icons.security_update_good_rounded, color: Colors.white, size: 30),
            ],
          ),
          const SizedBox(height: 12),
          const Text(
            'استخدم الفاحص الذكي لتحليل نسبة الدين للدخل وتجنب مخاطر التعثر المالي.',
            style: TextStyle(color: Colors.white70, fontSize: 12),
            textAlign: TextAlign.right,
          ),
          const SizedBox(height: 20),
          ElevatedButton(
            onPressed: () => Navigator.push(
              context, 
              MaterialPageRoute(builder: (context) => const LoanCheckerScreen())
            ),
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.white,
              foregroundColor: AppColors.primary,
              minimumSize: const Size(double.infinity, 50),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              elevation: 0,
            ),
            child: const Text('ابدأ الفحص الذكي الآن', style: TextStyle(fontWeight: FontWeight.bold)),
          ),
        ],
      ),
    );
  }

  Widget _buildLoanCard(LoanEntity loan, NumberFormat fmt, BuildContext context) {
    double progress = loan.paymentProgress; 
    
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      child: Ink(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10)],
          border: Border.all(color: AppColors.divider.withOpacity(0.5)),
        ),
        child: InkWell(
          onTap: () => Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => LoanDetailsScreen(loan: loan)),
          ),
          borderRadius: BorderRadius.circular(20),
          splashColor: AppColors.primary.withOpacity(0.1),
          hoverColor: AppColors.primary.withOpacity(0.05),
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    // النص الآن هو الأول (يعني على اليمين في RTL) ✨
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(loan.loanTitle, style: AppTextStyles.labelLarge),
                        Text(loan.bankName, style: AppTextStyles.bodySmall),
                      ],
                    ),
                    
                    // السهم الآن هو الثاني (يعني على اليسار في RTL)
                    Icon(
                      Icons.arrow_forward_ios, 
                      size: 16, 
                      color: AppColors.primary.withOpacity(0.8)
                    ),
                  ],
                ),
                const SizedBox(height: 20),

                if (loan.isDueSoon)
                  _buildDueWarning(loan),

                LinearProgressIndicator(
                  value: progress,
                  backgroundColor: AppColors.divider,
                  color: AppColors.primary,
                  minHeight: 8,
                  borderRadius: BorderRadius.circular(4),
                ),
                const SizedBox(height: 12),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    // المتبقي على اليمين والنسبة على اليسار
                    Text('المتبقي: ${fmt.format(loan.remainingAmount)} د.أ', style: AppTextStyles.labelSmall),
                    Text('${(progress * 100).toStringAsFixed(0)}%', 
                      style: const TextStyle(fontWeight: FontWeight.bold, color: AppColors.primary)),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildDueWarning(LoanEntity loan) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: Colors.red.withOpacity(0.1),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Row(
        children: [
          const Icon(Icons.warning_amber_rounded, color: Colors.red, size: 18),
          const SizedBox(width: 8),
          Text(
            'موعد القسط خلال ${loan.daysUntilDue} أيام!', 
            style: const TextStyle(color: Colors.red, fontSize: 13, fontWeight: FontWeight.bold),
          ),
        ],
      ),
    ).animate().shake(duration: 500.ms);
  }
}