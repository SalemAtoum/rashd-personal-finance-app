// lib/domain/entities/loan_calculator_entities.dart
import 'dart:math';
import 'loan_safety_entity.dart';

class LoanCalculatorService {
  /// خوارزمية حساب القروض المتقدمة - معايير البنك المركزي الأردني
  static LoanSafetyEntity calculateSafety({
    required double amount,
    required int months,
    required double monthlyIncome,
    required double existingInstallments,
    double annualInterestRate = 0.0825, // معدل الفائدة السائد حالياً 8.25%
  }) {
    // 1. حساب الفائدة الشهرية المتناقصة
    double monthlyRate = annualInterestRate / 12;

    // 2. معادلة القسط الثابت (Amortization Formula)
    // PMT = (P * r * (1 + r)^n) / ((1 + r)^n - 1)
    double installment = (amount * monthlyRate * pow(1 + monthlyRate, months)) / 
                        (pow(1 + monthlyRate, months) - 1);

    // 3. تحليل التكلفة الإجمالية
    double totalRepayment = installment * months;
    double totalInterest = totalRepayment - amount;

    // 4. تحليل نسبة عبء الدين (DTI) - الأهم بنكياً
    double totalMonthlyCommitments = existingInstallments + installment;
    double dti = (totalMonthlyCommitments / monthlyIncome) * 100;

    // 5. الراتب المتبقي وهامش الأمان
    double remainingSalary = monthlyIncome - totalMonthlyCommitments;
    double maxAllowedDti = 50.0; // سقف البنك المركزي للأفراد
    double safetyMargin = (monthlyIncome * (maxAllowedDti / 100)) - totalMonthlyCommitments;

    // 6. منطق الذكاء الاصطناعي لتحديد الحالة والتوصية
    LoanSafetyStatus status;
    String recommendation;

    if (dti <= 30) {
      status = LoanSafetyStatus.safe;
      recommendation = "✅ وضعك المالي ممتاز. القرض ضمن النطاق الأخضر، وهامش الأمان لديك مرتفع (بواقع ${safetyMargin.toStringAsFixed(0)} د.أ).";
    } else if (dti <= 45) {
      status = LoanSafetyStatus.caution;
      recommendation = "⚠️ اقتراض حذر. القسط يستهلك جزءاً كبيراً من دخلك. ننصحك بتقليل المصاريف الترفيهية لضمان الالتزام.";
    } else if (dti <= 50) {
      status = LoanSafetyStatus.risky;
      recommendation = "🚨 خطر مرتفع! أنت تقترب من السقف القانوني للاقتراض (50%). البنوك قد ترفض طلبك أو تطلب ضمانات إضافية.";
    } else {
      status = LoanSafetyStatus.dangerous;
      recommendation = "🛑 تعثر مالي وشيك! نسبة الدين ($dti%) تتجاوز المعايير السليمة. هذا القرض سيؤثر على قدرتك على تأمين الأساسيات.";
    }

    return LoanSafetyEntity(
      requestedAmount: amount,
      repaymentMonths: months,
      monthlyInstallment: installment,
      totalInterest: totalInterest,
      totalRepayment: totalRepayment,
      dtiRatio: dti,
      remainingSalary: remainingSalary,
      status: status,
      recommendation: recommendation,
      safetyMargin: safetyMargin > 0 ? safetyMargin : 0,
    );
  }
}