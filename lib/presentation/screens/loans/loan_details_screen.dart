// lib/presentation/screens/loans/loan_details_screen.dart
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_text_styles.dart';
import '../../../domain/entities/loan_entity.dart';
import '../../../domain/entities/services/loan_management_service.dart';

class LoanDetailsScreen extends StatefulWidget {
  final LoanEntity loan;

  const LoanDetailsScreen({super.key, required this.loan});

  @override
  State<LoanDetailsScreen> createState() => _LoanDetailsScreenState();
}

class _LoanDetailsScreenState extends State<LoanDetailsScreen> {
  double _extraPayment = 0;
  late List<RepaymentScheduleItem> _fullSchedule;
  final fmt = NumberFormat('#,##0', 'ar_JO');

  @override
  void initState() {
    super.initState();
    // توليد الجدول عند فتح الشاشة
    _fullSchedule = LoanManagementService.generateFullSchedule(
      totalAmount: widget.loan.totalAmount,
      annualRate: widget.loan.interestRate,
      termMonths: widget.loan.loanTermMonths,
      startDate: widget.loan.startDate,
    );
  }

  @override
  Widget build(BuildContext context) {
    // حساب نتائج المحاكاة لحظياً بناءً على الـ Slider
    final simulation = LoanManagementService.simulateEarlyRepayment(
      loan: widget.loan,
      extraAmount: _extraPayment,
    );

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: Text(widget.loan.loanTitle, style: AppTextStyles.headlineSmall),
        centerTitle: true,
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 1. بطاقة ملخص القرض
            _buildSummaryCard(),
            const SizedBox(height: 30),

            // 2. محاكي التسديد المبكر (الميزة الأقوى)
            _buildSimulatorSection(simulation),
            const SizedBox(height: 30),

            // 3. جدول السداد القادم
            const Text('جدول السداد القادم', style: AppTextStyles.headlineSmall),
            const SizedBox(height: 16),
            _buildScheduleList(),
          ],
        ),
      ),
    );
  }

  // 1. تحديث بطاقة الملخص لتصبح متناسقة ✨
  Widget _buildSummaryCard() {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24), // توحيد المقاس لـ 24
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.04), blurRadius: 15, offset: const Offset(0, 8))],
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(widget.loan.bankName, style: AppTextStyles.labelLarge),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(color: AppColors.primarySurface, borderRadius: BorderRadius.circular(10)),
                child: Text('${(widget.loan.paymentProgress * 100).toStringAsFixed(0)}%', 
                    style: const TextStyle(color: AppColors.primary, fontWeight: FontWeight.bold, fontSize: 12)),
              ),
            ],
          ),
          const SizedBox(height: 20),
          ClipRRect(
            borderRadius: BorderRadius.circular(6),
            child: LinearProgressIndicator(
              value: widget.loan.paymentProgress,
              backgroundColor: AppColors.divider,
              color: AppColors.primary,
              minHeight: 10,
            ),
          ),
          const SizedBox(height: 24),
          _buildRow('المبلغ الأصلي:', '${fmt.format(widget.loan.totalAmount)} د.أ'),
          const Divider(height: 20, thickness: 0.5),
          _buildRow('المتبقي حالياً:', '${fmt.format(widget.loan.remainingAmount)} د.أ'),
        ],
      ),
    );
  }

  // 2. تحديث المحاكي ليصبح "تفاعلياً" وفخماً ✨
  Widget _buildSimulatorSection(Map<String, dynamic> sim) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: AppColors.primaryDark, // استخدام الكحلي الغامق للفخامة
        borderRadius: BorderRadius.circular(24),
        boxShadow: [BoxShadow(color: AppColors.primary.withOpacity(0.3), blurRadius: 15, offset: const Offset(0, 8))],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Row(
            children: [
              Icon(Icons.auto_awesome, color: Colors.amber, size: 20),
              SizedBox(width: 8),
              Text('محاكي السداد المبكر الذكي', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
            ],
          ),
          const SizedBox(height: 16),
          Text('ادفع مبلغاً إضافياً لمرة واحدة وشاهد "سحر" التوفير:', 
              style: TextStyle(color: Colors.white.withOpacity(0.7), fontSize: 11)),
          
          const SizedBox(height: 10),
          
          // Slider ثيم مطور ✨
          SliderTheme(
            data: SliderTheme.of(context).copyWith(
              activeTrackColor: AppColors.success, // استخدام أخضر اللوجو للنمو
              inactiveTrackColor: Colors.white10,
              thumbColor: Colors.white,
              overlayColor: AppColors.success.withOpacity(0.2),
              trackHeight: 8,
            ),
            child: Slider(
              value: _extraPayment,
              min: 0,
              max: widget.loan.remainingAmount / 2,
              divisions: 20,
              onChanged: (val) => setState(() => _extraPayment = val),
            ),
          ),

          Center(
            child: Text('${fmt.format(_extraPayment)} د.أ', 
                style: const TextStyle(color: Colors.white, fontSize: 28, fontWeight: FontWeight.w900)),
          ),
          
          const SizedBox(height: 24),
          
          Row(
            children: [
              _buildSimResultCard('وفر فوائد', '${fmt.format(sim['interestSaved'])} د.أ', Icons.trending_down_rounded, AppColors.success),
              const SizedBox(width: 12),
              _buildSimResultCard('وفر وقت', '${sim['monthsSaved']} شهر', Icons.speed_rounded, Colors.blueAccent),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildSimResultCard(String label, String value, IconData icon, Color color) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(color: Colors.white.withOpacity(0.05), borderRadius: BorderRadius.circular(16)),
        child: Column(
          children: [
            Icon(icon, color: color, size: 20),
            const SizedBox(height: 8),
            Text(label, style: const TextStyle(color: Colors.white60, fontSize: 10)),
            Text(value, style: TextStyle(color: color, fontWeight: FontWeight.bold, fontSize: 16)),
          ],
        ),
      ),
    );
  }

  Widget _buildScheduleList() {
    return ListView.separated(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: 12, // نعرض أول سنة كمثال
      separatorBuilder: (_, __) => const SizedBox(height: 12),
      itemBuilder: (context, index) {
        final item = _fullSchedule[index];
        return Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: AppColors.divider.withOpacity(0.5)),
          ),
          child: Row(
            children: [
              CircleAvatar(
                backgroundColor: AppColors.background,
                child: Text('${item.monthNumber}', style: const TextStyle(fontSize: 12)),
              ),
              const SizedBox(width: 15),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(DateFormat('MMMM yyyy', 'ar').format(item.date), style: AppTextStyles.labelMedium),
                    Text('أصل الدين: ${fmt.format(item.principalComponent)} | فائدة: ${fmt.format(item.interestComponent)}', 
                        style: AppTextStyles.bodySmall),
                  ],
                ),
              ),
              Text('${fmt.format(item.installment)} د.أ', style: AppTextStyles.labelLarge),
            ],
          ),
        );
      },
    );
  }

  Widget _buildRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [Text(label, style: AppTextStyles.bodySmall), Text(value, style: AppTextStyles.labelLarge)],
      ),
    );
  }
}