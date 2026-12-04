import 'package:equatable/equatable.dart';

/// تمثيل لكل دفعة شهرية في جدول السداد
class RepaymentScheduleItem extends Equatable {
  final int monthNumber;           // رقم الشهر (1, 2, 3...)
  final DateTime date;             // تاريخ الدفعة
  final double installment;        // مبلغ القسط الإجمالي
  final double principalComponent; // جزء أصل القرض من القسط
  final double interestComponent;  // جزء الفائدة من القسط
  final double remainingBalance;   // الرصيد المتبقي بعد هذه الدفعة

  const RepaymentScheduleItem({
    required this.monthNumber,
    required this.date,
    required this.installment,
    required this.principalComponent,
    required this.interestComponent,
    required this.remainingBalance,
  });

  @override
  List<Object?> get props => [monthNumber, date, remainingBalance];
}

class LoanEntity extends Equatable {
  final String id;
  final String bankName;
  final String loanTitle;
  final double totalAmount;
  final double remainingAmount;
  final double monthlyInstallment;
  final DateTime dueDate;
  
  // ── الحقول الجديدة للإدارة المتقدمة ──────────────────────
  final double interestRate;      // نسبة الفائدة السنوية (مثلاً 0.08 للـ 8%)
  final DateTime startDate;       // تاريخ استلام القرض
  final int loanTermMonths;       // المدة الكلية للقرض بالأشهر
  final List<RepaymentScheduleItem>? schedule; // جدول السداد الكامل

  const LoanEntity({
    required this.id,
    required this.bankName,
    required this.loanTitle,
    required this.totalAmount,
    required this.remainingAmount,
    required this.monthlyInstallment,
    required this.dueDate,
    required this.interestRate,
    required this.startDate,
    required this.loanTermMonths,
    this.schedule,
  });

  // ── منطق ذكي (Getters) ──────────────────────────────────

  // حساب نسبة السداد الحالية
  double get paymentProgress => (totalAmount - remainingAmount) / totalAmount;

  // حساب عدد الأيام المتبقية للاستحقاق القادم
  int get daysUntilDue => dueDate.difference(DateTime.now()).inDays;

  // تنبيه الاستحقاق: إذا كان القسط خلال أقل من 5 أيام
  bool get isDueSoon => daysUntilDue >= 0 && daysUntilDue <= 5;

  // حساب عدد الأقساط المتبقية (بناءً على الرصيد والقسط)
  int get estimatedRemainingMonths => (remainingAmount / monthlyInstallment).ceil();

  // حساب إجمالي الفوائد التي تم دفعها حتى الآن (تقديري)
  double get estimatedInterestPaid => (totalAmount - remainingAmount) * interestRate;

  @override
  List<Object?> get props => [
        id,
        bankName,
        remainingAmount,
        dueDate,
        interestRate,
      ];
}