import 'package:flutter/material.dart';
import 'package:rashd1/core/constants/app_text_styles.dart';
import 'package:rashd1/domain/entities/financial_summary_entity.dart';

class InsightCard extends StatelessWidget {
  final FinancialInsightEntity insight;
  final bool isCompact;

  const InsightCard({super.key, required this.insight, this.isCompact = false});

  @override
  Widget build(BuildContext context) {
    // استدعاء دالة الألوان بأمان
    final severityColor = _getSeverityColor(insight.severity);
    
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: isCompact ? severityColor.withOpacity(0.08) : Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: severityColor.withOpacity(0.2)),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: severityColor.withOpacity(0.1),
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Icon(Icons.auto_awesome_rounded, color: Colors.blueAccent),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(insight.title, style: AppTextStyles.headlineSmall.copyWith(fontSize: 14)),
                const SizedBox(height: 4),
                Text(insight.description, style: AppTextStyles.bodyMedium, maxLines: 2),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // دالة مصلحة بالكامل لمنع الـ Null Error
  Color _getSeverityColor(InsightSeverity severity) {
    switch (severity) {
      case InsightSeverity.critical: return Colors.red;
      case InsightSeverity.high: return Colors.orange;
      case InsightSeverity.medium: return Colors.blue;
      case InsightSeverity.low: return Colors.green;
      }
  }
}