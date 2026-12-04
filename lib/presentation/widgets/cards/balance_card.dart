// lib/presentation/widgets/cards/balance_card.dart
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:rashd1/core/constants/app_colors.dart';
import 'package:rashd1/core/constants/app_text_styles.dart';
import 'package:rashd1/domain/entities/financial_summary_entity.dart';
import 'package:rashd1/presentation/providers/app_providers.dart';



class BalanceCard extends ConsumerWidget{

  final FinancialSummaryEntity summary;
  const BalanceCard({super.key, required this.summary});

  @override
Widget build(BuildContext context, WidgetRef ref) { // 👈 أضفنا WidgetRef هون عشان نقدر نراقب الحالة
  // 1. مراقبة وضع الخصوصية ✨
  final isPrivate = ref.watch(isPrivacyModeProvider);
  
  // تنسيق الأرقام باللغة العربية والأردن
  final fmt = NumberFormat('#,##0.00', 'ar_JO');
  
  // دالة مساعدة لإخفاء الرقم
  return Container(
    width: double.infinity,
    padding: const EdgeInsets.all(24),
    decoration: BoxDecoration(
      gradient: AppColors.primaryGradient, 
      borderRadius: BorderRadius.circular(24),
      boxShadow: [
        BoxShadow(
          color: AppColors.primary.withOpacity(0.2),
          blurRadius: 15,
          offset: const Offset(0, 8),
        ),
      ],
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('الرصيد الصافي المتاح', 
                  style: AppTextStyles.bodySmall.copyWith(color: Colors.white.withOpacity(0.8))),
                const SizedBox(height: 4),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.baseline,
                  textBaseline: TextBaseline.alphabetic,
                  children: [
                    // 2. تطبيق السحر هون: إذا الخصوصية مفعلة اظهر نجوم، وإذا لا اظهر الرقم ✨
                    Text(
                      isPrivate ? '****' : fmt.format(summary.netBalance), 
                      style: AppTextStyles.amountLarge.copyWith(fontSize: 34),
                    ),
                    const SizedBox(width: 6),
                    Text('د.أ', 
                      style: AppTextStyles.labelMedium.copyWith(color: Colors.white70)),
                  ],
                ),
              ],
            ),
            // مؤشر الاستقرار المالي (Score)
            _buildStabilityScore(summary.financialScore),
          ],
        ),
          
          const SizedBox(height: 20),
          const Divider(color: Colors.white24, height: 1),
          const SizedBox(height: 16),

          // ── الجزء السفلي: الفائض/العجز وميزانية الشهر ──────────────────
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              // مؤشر الفائض أو العجز
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(summary.isDeficit ? 'العجز الحالي' : 'الفائض المتوقع',
                    style: AppTextStyles.labelSmall.copyWith(color: Colors.white70)),
                  const SizedBox(height: 4),
                  Text('${fmt.format(summary.surplusOrDeficit.abs())} د.أ',
                    style: AppTextStyles.labelLarge.copyWith(
                      color: summary.isDeficit ? Colors.orangeAccent : Colors.greenAccent,
                      fontWeight: FontWeight.bold,
                    )),
                ],
              ),
              
              // الالتزامات القادمة
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text('الالتزامات القادمة',
                    style: AppTextStyles.labelSmall.copyWith(color: Colors.white70)),
                  const SizedBox(height: 4),
                  Text('${fmt.format(summary.upcomingObligations)} د.أ',
                    style: AppTextStyles.labelLarge.copyWith(color: Colors.white)),
                ],
              ),
            ],
          ),
          
          const SizedBox(height: 20),

          // شريط استهلاك الميزانية
          ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: LinearProgressIndicator(
              value: summary.budgetUsedPercentage / 100,
              backgroundColor: Colors.white24,
              color: summary.budgetUsedPercentage > 90 ? Colors.orangeAccent : AppColors.accent,
              minHeight: 6,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'استهلكت ${summary.budgetUsedPercentage}% من ميزانيتك الشهرية',
            style: AppTextStyles.labelSmall.copyWith(color: Colors.white70),
          ),
        ],
      ),
    );
  }

  // ويدجت لعرض مؤشر الاستقرار المالي بشكل دائري صغير
  Widget _buildStabilityScore(int score) {
    return Column(
      children: [
        Stack(
          alignment: Alignment.center,
          children: [
            SizedBox(
              width: 50,
              height: 50,
              child: CircularProgressIndicator(
                value: score / 100,
                strokeWidth: 4,
                backgroundColor: Colors.white12,
                color: score > 70 ? Colors.greenAccent : Colors.orangeAccent,
              ),
            ),
            Text('$score', 
              style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 14)),
          ],
        ),
        const SizedBox(height: 4),
        const Text('مؤشر رَشْد', style: TextStyle(color: Colors.white70, fontSize: 9)),
      ],
    );
  }
}