import 'package:equatable/equatable.dart';

// تمثيل لمهمة واحدة داخل الخطة
class PlanTask extends Equatable {
  final String id;
  final String title;
  final String description;
  final bool isCompleted;

  const PlanTask({
    required this.id,
    required this.title,
    required this.description,
    this.isCompleted = false,
  });

  @override
  List<Object?> get props => [id, title, description, isCompleted];
}

// الكيان الرئيسي للخطة المالية
class FinancialPlanEntity extends Equatable {
  final String id;
  final String title; // مثلاً: "خطة الاستقرار المالي"
  final int durationMonths; // 3 أو 6
  final String mainGoal; // الهدف الرئيسي للخطة
  final Map<int, List<PlanTask>> monthlyTasks; // مهام كل شهر (الشهر 1، الشهر 2...)
  final List<String> personalizedTips;

  const FinancialPlanEntity({
    required this.id,
    required this.title,
    required this.durationMonths,
    required this.mainGoal,
    required this.monthlyTasks,
    required this.personalizedTips,
  });

  @override
  List<Object?> get props => [id, title, durationMonths, mainGoal, monthlyTasks, personalizedTips];
}