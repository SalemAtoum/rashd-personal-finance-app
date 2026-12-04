// lib/presentation/widgets/cards/quick_stat_card.dart
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../../../core/constants/app_text_styles.dart';

class QuickStatCard extends StatelessWidget {
  final String title;
  final double amount;
  final IconData icon;
  final Color color;
  final String suffix;

  const QuickStatCard({
    super.key, required this.title, required this.amount, 
    required this.icon, required this.color, required this.suffix
  });

  @override
  Widget build(BuildContext context) {
    final fmt = NumberFormat('#,##0', 'ar_JO');
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: Colors.grey.withOpacity(0.2)),
      ),
      child: Column(
        children: [
          Icon(icon, color: color, size: 20),
          const SizedBox(height: 8),
          Text(fmt.format(amount), style: AppTextStyles.labelLarge),
          Text(title, style: AppTextStyles.labelSmall),
        ],
      ),
    );
  }
}