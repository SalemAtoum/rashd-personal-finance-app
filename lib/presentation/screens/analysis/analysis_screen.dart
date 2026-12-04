import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart'; // أضفنا ريفربود ✨
import 'dart:math' as math;
import 'package:intl/intl.dart';
import 'package:rashd1/core/constants/app_colors.dart';
import 'package:rashd1/core/constants/app_text_styles.dart';
import 'package:rashd1/domain/entities/financial_summary_entity.dart';
import 'package:rashd1/presentation/providers/app_providers.dart';

class AnalysisScreen extends ConsumerWidget { // تحولت لـ ConsumerWidget ✨
  const AnalysisScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final summary = ref.watch(simulatedSummaryProvider);
    final isSim = ref.watch(isSimulationModeProvider);
    final fmt = NumberFormat('#,##0', 'ar_JO');
    
    if (summary == null) return const Scaffold(body: Center(child: CircularProgressIndicator()));

    final List<Color> chartColors = [
      const Color(0xFF0D4761), Colors.orange, Colors.redAccent, Colors.blueAccent,
    ];


    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text('مختبر التحليل المالي', style: AppTextStyles.headlineMedium),
        centerTitle: true,
        actions: [
          // مفتاح تشغيل المحاكاة في الـ AppBar ✨
          Switch(
            value: isSim,
            activeColor: Colors.amber,
            onChanged: (val) => ref.read(isSimulationModeProvider.notifier).state = val,
          ),
        ],
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            // ── لوحة تحكم المحاكاة (تظهر فقط عند التفعيل) ──
            if (isSim) _buildSimulationControls(context, ref),

            const SizedBox(height: 20),
            
            // ── الدائرة (ستتفاعل الآن مع المحاكاة!) ──
            Stack(
              alignment: Alignment.center,
              children: [
SizedBox(
  width: 240, height: 240,
  child: CustomPaint(
    painter: MultiColorPiePainter(
      values: summary.expensesByCategory.values.toList(),
      colors: chartColors,
      total: summary.totalExpenses,
      gradientColors: [
        [const Color(0xFF0A4D6B), const Color(0xFF1A6B8A)], // كحلي رَشْد
        [const Color(0xFF68B92E), const Color(0xFF8ED651)], // أخضر النمو (اللوغو)
        [const Color(0xFFB8860B), const Color(0xFFFFD700)], // ذهبي التميز
        [const Color(0xFFE91E63), const Color(0xFFFF6090)], // وردي العمليات
      ],
    ),
  ),
),
                Column(
                  children: [
                    Text(isSim ? 'المصاريف المتوقعة' : 'إجمالي المصاريف', 
                      style: const TextStyle(color: Colors.grey, fontSize: 12)),
                    Text('${fmt.format(summary.totalExpenses)} د.أ', 
                      style: TextStyle(fontWeight: FontWeight.bold, fontSize: 22, 
                      color: isSim ? Colors.orange : AppColors.textPrimary)),
                  ],
                ),
              ],
            ),
            
            const SizedBox(height: 50),
            
            // ── ملخص المحاكاة السريع ──
            if (isSim) _buildSimSummary(summary, fmt),

            const SizedBox(height: 20),
            const Align(
              alignment: Alignment.centerRight,
              child: Text('توزيع المصاريف حسب الفئة', style: AppTextStyles.labelLarge),
            ),
            const SizedBox(height: 20),
            
            // القائمة الملونة (ستحدث أرقامها أيضاً)
            ...summary.expensesByCategory.entries.map((entry) {
              int index = summary.expensesByCategory.keys.toList().indexOf(entry.key);
              double percentage = (entry.value / summary.totalExpenses) * 100;
              
              return _buildCategoryTile(entry, chartColors[index % chartColors.length], percentage, fmt);
            }).toList(),
          ],
        ),
      ),
    );  
  }

  // ── أدوات التحكم في المحاكاة ──
  Widget _buildSimulationControls(BuildContext context, WidgetRef ref) {
    final inc = ref.watch(incomeSimProvider);
    final exp = ref.watch(expenseSimProvider);

    return Container(
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: Colors.amber.withOpacity(0.1),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.amber.withOpacity(0.3)),
      ),
      child: Column(
        children: [
          const Text('🧪 محاكي القرارات الذكي', style: TextStyle(fontWeight: FontWeight.bold, color: Colors.amber)),
          _buildSlider('زيادة الدخل', inc, (v) => ref.read(incomeSimProvider.notifier).state = v),
          _buildSlider('تغير الضرائب/المصاريف', exp, (v) => ref.read(expenseSimProvider.notifier).state = v),
        ],
      ),
    );
  }

  Widget _buildSlider(String label, double val, Function(double) onChanged) {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [Text(label, style: const TextStyle(fontSize: 12)), Text('${(val * 100).toInt()}%')],
        ),
        Slider(value: val, min: -0.5, max: 1.0, divisions: 30, activeColor: Colors.amber, onChanged: onChanged),
      ],
    );
  }

  Widget _buildSimSummary(FinancialSummaryEntity summary, NumberFormat fmt) {
    return Container(
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(color: AppColors.primary.withOpacity(0.05), borderRadius: BorderRadius.circular(15)),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _stat('صافي الرصيد الجديد', '${fmt.format(summary.netBalance)} د.أ'),
          _stat('حالة الاستقرار', summary.netBalance > 0 ? 'آمن ✅' : 'خطر ⚠️'),
        ],
      ),
    );
  }

  Widget _stat(String label, String val) {
    return Column(children: [Text(label, style: const TextStyle(fontSize: 10, color: Colors.grey)), Text(val, style: const TextStyle(fontWeight: FontWeight.bold))]);
  }

  Widget _buildCategoryTile(MapEntry<String, double> entry, Color color, double percentage, NumberFormat fmt) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(20)),
      child: Row(
        children: [
          Container(width: 14, height: 14, decoration: BoxDecoration(color: color, shape: BoxShape.circle)),
          const SizedBox(width: 15),
          Text(_translateCategory(entry.key), style: AppTextStyles.labelMedium),
          const Spacer(),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text('${fmt.format(entry.value)} د.أ', style: const TextStyle(fontWeight: FontWeight.bold)),
              Text('${percentage.toStringAsFixed(1)}%', style: const TextStyle(fontSize: 10, color: Colors.grey)),
            ],
          ),
        ],
      ),
    );
  }

  String _translateCategory(String key) {
    switch (key) {
      case 'housing': return 'السكن والفواتير';
      case 'transport': return 'المواصلات';
      case 'food': return 'الطعام والشراب';
      case 'shopping': return 'التسوق والترفيه';
      default: return 'أخرى';
    }
  }
}

class MultiColorPiePainter extends CustomPainter {
  final List<double> values;
  final List<List<Color>> gradientColors; // تعديل لنوع البيانات ✨
  final double total;

  MultiColorPiePainter({required this.values, required this.gradientColors, required this.total, required List<Color> colors});

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = size.width / 2;
    final rect = Rect.fromCircle(center: center, radius: radius);
    
    final Paint paint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 38.0 // تسميك الخط قليلاً للفخامة
      ..strokeCap = StrokeCap.round; // جعل الحواف دائرية وناعمة ✨

    double startAngle = -math.pi / 2;

    for (int i = 0; i < values.length; i++) {
      if (total <= 0) continue;
      final sweepAngle = (values[i] / total) * 2 * math.pi;
      
      // تطبيق التدرج اللوني على القوس ✨
      paint.shader = SweepGradient(
        colors: gradientColors[i % gradientColors.length],
        startAngle: 0.0,
        endAngle: sweepAngle,
        transform: GradientRotation(startAngle),
      ).createShader(rect);

      canvas.drawArc(rect, startAngle + 0.05, sweepAngle - 0.1, false, paint);
      
      startAngle += sweepAngle;
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}