// lib/domain/entities/loan_safety_entity.dart
import 'package:equatable/equatable.dart';

enum LoanSafetyStatus { safe, caution, risky, dangerous }

class LoanSafetyEntity extends Equatable {
  final double requestedAmount;      // المبلغ المطلوب
  final int repaymentMonths;         // مدة السداد
  final double monthlyInstallment;   // القسط الشهري
  final double totalInterest;        // إجمالي الفوائد المدفوعة
  final double totalRepayment;       // إجمالي المبلغ مع الفوائد
  final double dtiRatio;             // نسبة عبء الدين (DTI)
  final double remainingSalary;      // الراتب المتبقي بعد القسط
  final LoanSafetyStatus status;     // حالة الأمان
  final String recommendation;       // توصية ذكية مفصلة
  final double safetyMargin;         // هامش الأمان (كم بقدر أقترض زيادة؟)

  const LoanSafetyEntity({
    required this.requestedAmount,
    required this.repaymentMonths,
    required this.monthlyInstallment,
    required this.totalInterest,
    required this.totalRepayment,
    required this.dtiRatio,
    required this.remainingSalary,
    required this.status,
    required this.recommendation,
    required this.safetyMargin,
  });

  @override
  List<Object?> get props => [requestedAmount, dtiRatio, status];
}