// lib/presentation/screens/loans/loan_checker_screen.dart
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:intl/intl.dart';

// استيراد باستخدام المسارات النسبية لضمان عدم وجود أخطاء
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_text_styles.dart';
import '../../../domain/entities/loan_safety_entity.dart';
import '../../../domain/entities/loan_calculator_entities.dart';
import '../../widgets/common/rashd_button.dart';
import '../../widgets/common/rashd_text_field.dart';

class LoanCheckerScreen extends StatefulWidget {
  const LoanCheckerScreen({super.key});

  @override
  State<LoanCheckerScreen> createState() => _LoanCheckerScreenState();
}

class _LoanCheckerScreenState extends State<LoanCheckerScreen> {
  final _amountController = TextEditingController();
  final _periodController = TextEditingController();
  LoanSafetyEntity? _result;

  // قيم افتراضية لمستخدمنا "محمد"
  final double _monthlyIncome = 1500.0;
  final double _existingInstallments = 150.0;

  void _onCalculate() {
    final amount = double.tryParse(_amountController.text) ?? 0;
    final months = int.tryParse(_periodController.text) ?? 0;

    if (amount > 0 && months > 0) {
      setState(() {
        _result = LoanCalculatorService.calculateSafety(
          amount: amount,
          months: months,
          monthlyIncome: _monthlyIncome,
          existingInstallments: _existingInstallments,
        );
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final fmt = NumberFormat('#,##0.00', 'ar_JO');

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text('فاحص القروض الذكي', style: AppTextStyles.headlineMedium),
        centerTitle: true,
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            // قسم المدخلات
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(24),
                boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.03), blurRadius: 15)],
              ),
              child: Column(
                children: [
                  const Text('أدخل تفاصيل القرض المقترح', style: AppTextStyles.labelLarge),
                  const SizedBox(height: 20),
                  RashdTextField(
                    controller: _amountController,
                    label: 'مبلغ القرض (د.أ)',
                    prefixIcon: Icons.payments_outlined,
                    keyboardType: TextInputType.number,
                  ),
                  const SizedBox(height: 15),
                  RashdTextField(
                    controller: _periodController,
                    label: 'مدة السداد (بالأشهر)',
                    prefixIcon: Icons.calendar_month_outlined,
                    keyboardType: TextInputType.number,
                  ),
                  const SizedBox(height: 20),
                  RashdButton(
                    label: 'تحليل القدرة على الاقتراض',
                    onPressed: _onCalculate,
                  ),
                ],
              ),
            ),
            
            const SizedBox(height: 30),

            // قسم النتائج
            if (_result != null) 
              _buildResultCard(_result!, fmt).animate().fadeIn().slideY(begin: 0.2)
          ],
        ),
      ),
    );
  }

  Widget _buildResultCard(LoanSafetyEntity res, NumberFormat fmt) {
    // تحديد اللون بناءً على الحالة
    Color statusColor = res.status == LoanSafetyStatus.safe ? Colors.green : 
                       res.status == LoanSafetyStatus.caution ? Colors.orange : Colors.red;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: statusColor.withOpacity(0.05),
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: statusColor.withOpacity(0.3)),
      ),
      child: Column(
        children: [
          const Text('نسبة عبء الدين المتوقعة (DTI)', style: AppTextStyles.labelSmall),
          Text('${res.dtiRatio.toStringAsFixed(1)}%', 
            style: AppTextStyles.amountLarge.copyWith(color: statusColor, fontSize: 44)),
          
          const Divider(height: 30),
          
          _buildRow('القسط الشهري:', '${fmt.format(res.monthlyInstallment)} د.أ'),
          const SizedBox(height: 8),
          _buildRow('إجمالي الفوائد:', '${fmt.format(res.totalInterest)} د.أ'),
          const SizedBox(height: 8),
          _buildRow('هامش الأمان المتبقي:', '${fmt.format(res.safetyMargin)} د.أ'),
          
          const SizedBox(height: 20),
          
          Text(res.recommendation, 
            style: AppTextStyles.bodyMedium.copyWith(fontWeight: FontWeight.bold), 
            textAlign: TextAlign.center),
        ],
      ),
    );
  }

  Widget _buildRow(String label, String value) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label, style: AppTextStyles.bodySmall),
        Text(value, style: AppTextStyles.labelLarge),
      ],
    );
  }

}