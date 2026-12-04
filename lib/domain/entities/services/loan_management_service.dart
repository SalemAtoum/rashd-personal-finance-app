// lib/domain/entities/services/loan_management_service.dart
import 'dart:math';
import '../loan_entity.dart'; // هذا السطر هو مفتاح الحل، أخدناه "خطوة لورا" بس

class LoanManagementService {
  
  /// توليد جدول سداد كامل بناءً على معايير الفائدة المتناقصة الأردنية
  static List<RepaymentScheduleItem> generateFullSchedule({
    required double totalAmount,
    required double annualRate,
    required int termMonths,
    required DateTime startDate,
  }) {
    List<RepaymentScheduleItem> schedule = [];
    double monthlyRate = annualRate / 12;
    
    // معادلة القسط الثابت (PMT Formula)
    double installment = (totalAmount * monthlyRate * pow(1 + monthlyRate, termMonths)) / 
                        (pow(1 + monthlyRate, termMonths) - 1);
    
    double currentBalance = totalAmount;

    for (int i = 1; i <= termMonths; i++) {
      double interestComponent = currentBalance * monthlyRate;
      double principalComponent = installment - interestComponent;
      currentBalance -= principalComponent;

      if (currentBalance < 0 || i == termMonths) currentBalance = 0;

      schedule.add(
        RepaymentScheduleItem(
          monthNumber: i,
          date: DateTime(startDate.year, startDate.month + i, startDate.day),
          installment: installment,
          principalComponent: principalComponent,
          interestComponent: interestComponent,
          remainingBalance: currentBalance,
        ),
      );
    }
    return schedule;
  }

  /// محاكاة التسديد المبكر وحساب الوفر في الفوائد
  static Map<String, dynamic> simulateEarlyRepayment({
    required LoanEntity loan,
    required double extraAmount,
  }) {
    // حساب الفائدة المتبقية (الوضع الطبيعي)
    double originalRemainingInterest = loan.remainingAmount * (loan.interestRate * (loan.estimatedRemainingMonths / 12));
    
    // حساب الوضع الجديد بعد دفع مبلغ إضافي (Extra Payment)
    double newBalance = loan.remainingAmount - extraAmount;
    int newRemainingMonths = (newBalance / loan.monthlyInstallment).ceil();
    double newRemainingInterest = newBalance * (loan.interestRate * (newRemainingMonths / 12));

    return {
      'interestSaved': originalRemainingInterest - newRemainingInterest > 0 
          ? originalRemainingInterest - newRemainingInterest 
          : 0,
      'monthsSaved': loan.estimatedRemainingMonths - newRemainingMonths > 0 
          ? loan.estimatedRemainingMonths - newRemainingMonths 
          : 0,
      'newRemainingMonths': newRemainingMonths,
    };
  }
}