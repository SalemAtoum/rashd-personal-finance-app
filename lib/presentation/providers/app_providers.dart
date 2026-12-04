// lib/presentation/providers/app_providers.dart
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:rashd1/domain/entities/educational_content_entity.dart';
import 'package:rashd1/domain/entities/financial_summary_entity.dart';
import 'package:rashd1/main.dart';
import '../../data/datasources/local/mock_data_service.dart';
import '../../domain/entities/user_entity.dart';
import '../../domain/entities/transaction_entity.dart';
import '../../domain/entities/loan_entity.dart';
import '../../domain/entities/financial_plan_entity.dart';

// ── حالة المصادقة (Auth State) ────────────────────────────
enum AuthStatus { authenticated, unauthenticated, loading }

class AuthState {
  final AuthStatus status;
  final UserEntity? user;

  const AuthState({this.status = AuthStatus.unauthenticated, this.user});
}

class AuthNotifier extends StateNotifier<AuthState> {
  AuthNotifier() : super(const AuthState());

  Future<void> login(String name, String email) async {
    state = const AuthState(status: AuthStatus.loading);
    await Future.delayed(const Duration(seconds: 2)); // محاكاة الاتصال
    final user = MockDataService.instance.currentUser;
    state = AuthState(status: AuthStatus.authenticated, user: user);
  }

  void logout() {
  // بنرجع الحالة لـ "غير مسجل" وبنمسح اليوزر ✨
  state = const AuthState(
    status: AuthStatus.unauthenticated, 
    user: null
  );
}
}

final authProvider = StateNotifierProvider<AuthNotifier, AuthState>((ref) => AuthNotifier());

final activeLoansProvider = FutureProvider((ref) async {
  return MockDataService.instance.activeLoans;
});

// ── مزودات البيانات المالية ─────────────────────────────

// مزود ملخص الشهر الحالي
final financialSummaryProvider = FutureProvider<FinancialSummaryEntity>((ref) async {
  await Future.delayed(const Duration(milliseconds: 800));
  return MockDataService.instance.currentMonthSummary;
});

// مزود العمليات الأخيرة
final transactionsProvider = FutureProvider<List<TransactionEntity>>((ref) async {
  await Future.delayed(const Duration(milliseconds: 600));
  return MockDataService.instance.recentTransactions;
});

// مزود القروض النشطة
final loansProvider = FutureProvider<List<LoanEntity>>((ref) async {
  await Future.delayed(const Duration(milliseconds: 700));
  return MockDataService.instance.activeLoans;
});

// مزود الفهرس الحالي لشريط التنقل السفلي
final bottomNavIndexProvider = StateProvider<int>((ref) => 0);

final insightsProvider = FutureProvider<List<FinancialInsightEntity>>((ref) async {
  return MockDataService.instance.aiInsights;
});

// Provider يراقب المدة المختارة (3 أشهر كافتراضي)
final selectedPlanDurationProvider = StateProvider<int>((ref) => 3);

// Provider يجلب الخطة من الـ Mock Data
final financialPlanProvider = FutureProvider<FinancialPlanEntity>((ref) async {
  final duration = ref.watch(selectedPlanDurationProvider);
  return MockDataService.instance.generatePlan(duration);
});

// ── الإضافة الجديدة: نظام تتبع الإنجاز ──────────────────────
final completedTasksProvider = StateNotifierProvider<CompletedTasksNotifier, List<String>>((ref) {
  return CompletedTasksNotifier();
});

class CompletedTasksNotifier extends StateNotifier<List<String>> {
  CompletedTasksNotifier() : super([]);

  void toggleTask(String taskId) {
    if (state.contains(taskId)) {
      state = state.where((id) => id != taskId).toList();
    } else {
      state = [...state, taskId];
    }
  }
}

// مزود محتوى الأكاديمية التعليمي
final academyContentProvider = FutureProvider<List<EducationalContentEntity>>((ref) async {
  await Future.delayed(const Duration(milliseconds: 500));
  return MockDataService.instance.academyContent;
});

// مزود نقاط المكافآت (تبدأ بـ 0)
final userPointsProvider = StateProvider<int>((ref) => 0);

// 1. مفتاح تشغيل وضع المحاكاة
final isSimulationModeProvider = StateProvider<bool>((ref) => false);

// 2. نسبة زيادة الدخل (مثلاً 0.1 تعني 10%)
final incomeSimProvider = StateProvider<double>((ref) => 0.0);

// 3. نسبة زيادة المصاريف/الضرائب
final expenseSimProvider = StateProvider<double>((ref) => 0.0);

// 4. المزود العبقري: يحسب الملخص المالي "التخيلي" لحظياً ✨
final simulatedSummaryProvider = Provider<FinancialSummaryEntity?>((ref) {
  final originalAsync = ref.watch(financialSummaryProvider);
  final isSim = ref.watch(isSimulationModeProvider);
  final incAdj = ref.watch(incomeSimProvider);
  final expAdj = ref.watch(expenseSimProvider);

  return originalAsync.whenData((original) {
    if (!isSim) return original;

    // معادلات المحاكاة الاحترافية 🧪
    final simulatedIncome = original.totalIncome * (1 + incAdj);
    final simulatedExpenses = original.totalExpenses * (1 + expAdj);
    
    // تحديث الفئات نسبياً (كأن الضريبة زادت على كل شيء)
    final simulatedCategories = original.expensesByCategory.map(
      (key, value) => MapEntry(key, value * (1 + expAdj))
    );

    // حساب مستوى الخطر التخيلي
    final newBalance = simulatedIncome - simulatedExpenses;
    final risk = newBalance < 0 ? DeficitRiskLevel.high : DeficitRiskLevel.none;

    return original.copyWith(
      totalIncome: simulatedIncome,
      totalExpenses: simulatedExpenses,
      netBalance: newBalance,
      expensesByCategory: simulatedCategories,
      deficitRiskLevel: risk,
      financialScore: newBalance < original.netBalance ? 70 : 90, // مثال بسيط
    );
  }).value;
});

// 1. مزود قائمة التنبيهات الذكية
final smartAlertsProvider = Provider<List<Map<String, dynamic>>>((ref) {
  final summaryAsync = ref.watch(financialSummaryProvider);
  
  return summaryAsync.whenData((s) {
    List<Map<String, dynamic>> alerts = [];

    // أ- تنبيه تجاوز الميزانية ⚠️
    if (s.budgetUsedPercentage > 0.9) {
      alerts.add({'title': 'تجاوزت 90% من الميزانية', 'type': 'danger'});
    }

    // ب- تنبيه ارتفاع نسبة الدين (أكثر من 40% من الدخل)
    if (s.currentLoansTotal / s.totalIncome > 0.4) {
      alerts.add({'title': 'تحذير: نسبة الدين مرتفعة جداً', 'type': 'critical'});
    }

    // ج- تنبيه خطر العجز المالي
    if (s.deficitRiskLevel == DeficitRiskLevel.high) {
      alerts.add({'title': 'خطر عجز مالي نهاية الشهر', 'type': 'emergency'});
    }

    return alerts;
  }).value ?? [];
});

// 2. مزود وضع الطوارئ التلقائي
final isEmergencyModeActiveProvider = Provider<bool>((ref) {
  final summary = ref.watch(financialSummaryProvider).value;
  // يتفعل تلقائياً إذا كان خطر العجز مرتفعاً
  return summary?.deficitRiskLevel == DeficitRiskLevel.high;
});// lib/presentation/providers/app_providers.dart ✨

class PrivacyModeNotifier extends Notifier<bool> {
  static const _key = 'is_privacy_mode_enabled';

  @override
  bool build() {
    // 1. عند تشغيل التطبيق، اقرأ القيمة المخزنة (إذا مش موجودة اعتبرها false) ✨
    final prefs = ref.watch(sharedPreferencesProvider);
    return prefs.getBool(_key) ?? false;
  }

  void toggle(bool value) async {
    // 2. تحديث الحالة في الواجهة ✨
    state = value;
    // 3. حفظ القيمة الجديدة في الذاكرة الدائمة ✨
    final prefs = ref.read(sharedPreferencesProvider);
    await prefs.setBool(_key, value);
  }
}

// تعريف الـ Provider الجديد ✨
final isPrivacyModeProvider = NotifierProvider<PrivacyModeNotifier, bool>(() {
  return PrivacyModeNotifier();
});