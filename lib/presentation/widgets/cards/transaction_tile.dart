// lib/presentation/widgets/cards/transaction_tile.dart
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:intl/intl.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_text_styles.dart';
import '../../../domain/entities/transaction_entity.dart';

class TransactionTile extends StatelessWidget {
  final TransactionEntity transaction;
  final VoidCallback? onTap;

  const TransactionTile({super.key, required this.transaction, this.onTap});

  Color get _categoryColor {
    final colors = {
      'food': AppColors.categoryFood,
      'transport': AppColors.categoryTransport,
      'health': AppColors.categoryHealth,
      'education': AppColors.categoryEducation,
      'shopping': AppColors.categoryShopping,
      'housing': AppColors.categoryHousing,
      'entertainment': AppColors.categoryEntertainment,
      'government': AppColors.accent, // لون خاص للمعاملات الحكومية الأردنية
    };
    return colors[transaction.categoryId] ?? AppColors.categoryOther;
  }

  String get _categoryEmoji {
    const emojis = {
      'food': '🍽️',
      'transport': '🚗',
      'health': '🏥',
      'education': '📚',
      'shopping': '🛍️',
      'housing': '🏠',
      'entertainment': '🎮',
      'government': '🏛️',
    };
    return emojis[transaction.categoryId] ?? '📦';
  }

  @override
  Widget build(BuildContext context) {
    final isExpense = transaction.isExpense;
    final fmt = NumberFormat('#,##0.00', 'ar_JO');
    final dateFmt = DateFormat('d MMMM', 'ar');

    return Container(
      margin: const EdgeInsets.only(bottom: 12), // مسافة أكبر قليلاً للراحة البصرية
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(24), // توحيد الحواف لـ 24 ✨
        border: Border.all(
          // تمييز المعاملات الحكومية بإطار خفيف ✨
          color: transaction.isGovernmentTransaction 
              ? AppColors.primary.withOpacity(0.2) 
              : Colors.transparent
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.03),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(24),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                // ── أيقونة التصنيف مع توهج الـ AI ✨ ──
                Stack(
                  clipBehavior: Clip.none,
                  children: [
                    Container(
                      width: 56,
                      height: 56,
                      decoration: BoxDecoration(
                        color: _categoryColor.withOpacity(0.12),
                        borderRadius: BorderRadius.circular(18),
                      ),
                      child: Center(
                        child: Text(_categoryEmoji, style: const TextStyle(fontSize: 26)),
                      ),
                    ),
                    // علامة الـ AI المطورة (تنبض بالاحترافية) ✨
                    if (transaction.isAiCategorized)
                      Positioned(
                        top: -4,
                        left: -4,
                        child: Container(
                          padding: const EdgeInsets.all(5),
                          decoration: BoxDecoration(
                            gradient: AppColors.primaryGradient, // تدرج رَشْد ✨
                            shape: BoxShape.circle,
                            border: Border.all(color: Colors.white, width: 2),
                          ),
                          child: const Icon(Icons.auto_awesome, size: 10, color: Colors.white),
                        ),
                      ).animate(onPlay: (c) => c.repeat())
                       .shimmer(duration: 3.seconds),
                  ],
                ),

                const SizedBox(width: 16),

                // ── التفاصيل (الاسم، التاجر، التاريخ) ──
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        transaction.title,
                        style: AppTextStyles.labelLarge.copyWith(
                          fontWeight: FontWeight.bold,
                          color: AppColors.textPrimary,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      const SizedBox(height: 4),
                      Row(
                        children: [
                          if (transaction.merchantName != null) ...[
                            Text(transaction.merchantName!, 
                              style: AppTextStyles.bodySmall.copyWith(color: AppColors.primary, fontWeight: FontWeight.w600)),
                            const Text(' • ', style: TextStyle(color: Colors.grey)),
                          ],
                          Text(dateFmt.format(transaction.date), style: AppTextStyles.bodySmall),
                        ],
                      ),
                    ],
                  ),
                ),

                // ── المبلغ بتصميم "رَشْد" الأخضر ✨ ──
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(
                      '${isExpense ? '-' : '+'} ${fmt.format(transaction.amount)}',
                      style: AppTextStyles.labelLarge.copyWith(
                        color: isExpense ? AppColors.error : AppColors.success, // أخضر اللوجو ✨
                        fontWeight: FontWeight.w900,
                        fontSize: 16,
                      ),
                    ),
                    const SizedBox(height: 2),
                    const Text('د.أ', style: TextStyle(fontSize: 10, color: Colors.grey, fontWeight: FontWeight.bold)),
                  ],
                  ),
                ],
              ),
            ),
          ),
        ),
      );
    }
  }