import 'package:equatable/equatable.dart';

// ── إضافة جديدة: حالات وضع الطوارئ ──────────────────────
enum EmergencyModeStatus { inactive, warning, austerity }

// تعريف مستويات الخطورة للتحليلات
enum InsightSeverity { low, medium, high, critical }

// ── إضافة جديدة: مستويات خطر العجز المالي ──────────────────────
enum DeficitRiskLevel { none, low, medium, high }

class FinancialInsightEntity extends Equatable {
  final String id;
  final String title;
  final String description;
  final InsightSeverity severity;

  const FinancialInsightEntity({
    required this.id,
    required this.title,
    required this.description,
    this.severity = InsightSeverity.medium,
  });

  @override
  List<Object?> get props => [id, title, description, severity];
}

class FinancialSummaryEntity extends Equatable {
  final double totalIncome;
  final double totalExpenses;
  final double totalSavings;
  final double netBalance;
  final double budgetUsedPercentage;
  final Map<String, double> expensesByCategory;
  final int financialScore;
  final double upcomingObligations;
  final double currentLoansTotal;
  final List<double> monthlyHistory;

  // ── حقول التنبؤ الذكي (الإضافة الثالثة) ──────────────────────
  final double predictedClosingBalance;   // الرصيد المتوقع نهاية الشهر
  final DeficitRiskLevel deficitRiskLevel; // مستوى خطر العجز
  final int? daysUntilBalanceExhaustion;  // كم يوم سيصمد الرصيد الحالي؟
  
  // ── حقول وضع الطوارئ (المرحلة الأولى) ──────────────────────
  final EmergencyModeStatus emergencyStatus;
  final List<String> austerityMeasures; // قائمة نصائح التقشف عند الخطر

  const FinancialSummaryEntity({
    required this.totalIncome,
    required this.totalExpenses,
    required this.totalSavings,
    required this.netBalance,
    required this.budgetUsedPercentage,
    required this.expensesByCategory,
    required this.financialScore,
    required this.upcomingObligations,
    required this.currentLoansTotal,
    required this.monthlyHistory,
    // الحقول الجديدة
    required this.predictedClosingBalance,
    required this.deficitRiskLevel,
    this.daysUntilBalanceExhaustion,
    // قيم افتراضية للطوارئ ✨
    this.emergencyStatus = EmergencyModeStatus.inactive,
    this.austerityMeasures = const [],
  });

  double get surplusOrDeficit => totalIncome - totalExpenses;
  bool get isDeficit => surplusOrDeficit < 0;

  // هل يوجد خطر حقيقي بالعجز؟
  bool get hasHighRisk => deficitRiskLevel == DeficitRiskLevel.high;

  @override
  List<Object?> get props => [
        totalIncome,
        totalExpenses,
        netBalance,
        financialScore,
        upcomingObligations,
        currentLoansTotal,
        predictedClosingBalance,
        deficitRiskLevel,
        daysUntilBalanceExhaustion,
      ];

  FinancialSummaryEntity copyWith({
    double? totalIncome,
    double? totalExpenses,
    double? netBalance,
    Map<String, double>? expensesByCategory,
    int? financialScore,
    DeficitRiskLevel? deficitRiskLevel,
  }) {
    return FinancialSummaryEntity(
      totalIncome: totalIncome ?? this.totalIncome,
      totalExpenses: totalExpenses ?? this.totalExpenses,
      totalSavings: this.totalSavings, // أضفنا this هنا ✨
      netBalance: netBalance ?? this.netBalance,
      budgetUsedPercentage: this.budgetUsedPercentage, // أضفنا this هنا ✨
      expensesByCategory: expensesByCategory ?? this.expensesByCategory,
      financialScore: financialScore ?? this.financialScore,
      upcomingObligations: this.upcomingObligations, // أضفنا this هنا ✨
      currentLoansTotal: this.currentLoansTotal, // أضفنا this هنا ✨
      monthlyHistory: this.monthlyHistory, // أضفنا this هنا ✨
      predictedClosingBalance: this.predictedClosingBalance, // أضفنا this هنا ✨
      deficitRiskLevel: deficitRiskLevel ?? this.deficitRiskLevel,
      daysUntilBalanceExhaustion: this.daysUntilBalanceExhaustion, // أضفنا this هنا ✨
    );
  }
}
