// lib/data/datasources/local/mock_data_service.dart
import 'package:rashd1/domain/entities/educational_content_entity.dart';
import 'package:rashd1/domain/entities/financial_plan_entity.dart';
import 'package:rashd1/domain/entities/government_support_entity.dart';

import '../../../domain/entities/user_entity.dart';
import '../../../domain/entities/transaction_entity.dart';
import '../../../domain/entities/loan_entity.dart';
import '../../../domain/entities/financial_summary_entity.dart';
// سطر الاستيراد الجديد

class MockDataService {
  MockDataService._();
  static final MockDataService instance = MockDataService._();

  UserEntity get currentUser => const UserEntity(
        id: 'user_001',
        name: 'مستخدم تجريبي',
        nationalId: '0000000000',
        phone: '0000000000',
        monthlyIncome: 1500.0,
        monthlyBudget: 1000.0,
        city: 'عمان', email: 'demo@example.com',
      );


// داخل كلاس MockDataService
  Future<FinancialPlanEntity> generatePlan(int months) async {
    final summary = currentMonthSummary;
    final bool needsUrgentSaving = summary.deficitRiskLevel == DeficitRiskLevel.high;

    return FinancialPlanEntity(
      id: 'plan_${months}m',
      title: 'خطة رَشْد لـ $months أشهر',
      durationMonths: months,
      mainGoal: needsUrgentSaving ? 'الخروج من منطقة الخطر المالي' : 'بناء قاعدة ادخار صلبة',
      personalizedTips: [
        'قلل استهلاكك في فئة "الطعام" بنسبة 10%',
        'خصص مبلغ ${summary.totalIncome * 0.1} د.أ شهرياً للادخار الإجباري',
      ],
      // ignore: prefer_const_literals_to_create_immutables
      monthlyTasks: {
        // ignore: prefer_const_literals_to_create_immutables
        1: [
          const PlanTask(id: 't1', title: 'ضبط الميزانية', description: 'تحديد سقف صرف يومي لا يتجاوز 15 د.أ'),
          const PlanTask(id: 't2', title: 'سداد دفعة إضافية', description: 'حاول دفع 50 د.أ إضافية من أصل القرض'),
        ],
        // ignore: prefer_const_literals_to_create_immutables
        2: [
          const PlanTask(id: 't3', title: 'صندوق الطوارئ', description: 'توفير أول 100 د.أ في حساب منفصل'),
        ],
        // توليد باقي الأشهر بناءً على المدة...
      },
    );
  }

  

// داخل كلاس MockDataService
List<EducationalContentEntity> get academyContent => [
  const EducationalContentEntity(
    id: 'edu_1',
    title: 'قاعدة 50/30/20 للادخار',
    description: 'تعلم كيف تقسم راتبك باحترافية لتغطي احتياجاتك وتدخر للمستقبل.',
    thumbnailUrl: 'https://images.unsplash.com/photo-1579621970563-ebec7560ff3e',
    videoUrl: 'https://www.youtube.com/watch?v=M5G87CofjGg',
    rewardPoints: 50,
    type: ContentType.video,
  ),
  const EducationalContentEntity(
    id: 'quiz_1',
    title: 'اختبر ذكاءك المالي',
    description: 'تحدي سريع من 3 أسئلة لتقييم معرفتك بإدارة الديون.',
    thumbnailUrl: 'https://images.unsplash.com/photo-1434030216411-0b793f4b4173',
    rewardPoints: 100,
    type: ContentType.quiz,
    questions: [
      QuizQuestion(
        question: 'ما هي النسبة الصحية القصوى للدين من الدخل الشهري؟',
        options: ['20%', '40%', '60%', '80%'],
        correctAnswerIndex: 1,
      ),
    ],
  ),
];

  List<TransactionEntity> get recentTransactions => [
        TransactionEntity(
          id: '1', 
          title: 'مطعم قصر الضيافة', 
          rawTitle: 'POS-AMMAN-QASR AL DIAFA',
          amount: 45.0, 
          type: TransactionType.expense,
          categoryId: 'food', 
          date: DateTime.now().subtract(const Duration(hours: 3)),
          isAiCategorized: true,
          aiConfidence: 0.98,
          merchantName: 'قصر الضيافة',
        ),
        TransactionEntity(
          id: '2', 
          title: 'دعم المعونة الوطنية', 
          rawTitle: 'TRANSFER-NAF-JORDAN',
          amount: 150.0, 
          type: TransactionType.income,
          categoryId: 'government', 
          date: DateTime.now().subtract(const Duration(days: 1)),
          isGovernmentTransaction: true,
          isAiCategorized: true,
          aiConfidence: 0.99,
        ),
        TransactionEntity(
          id: '3', 
          title: 'الباص السريع', 
          rawTitle: 'BRT-AMMAN-RECHARGE',
          amount: 0.65, 
          type: TransactionType.expense,
          categoryId: 'transport', 
          date: DateTime.now().subtract(const Duration(days: 2)),
          isAiCategorized: true,
          aiConfidence: 0.95,
        ),
        TransactionEntity(
          id: '4', 
          title: 'كارفور سيتي مول', 
          rawTitle: 'POS-CITYMALL-CARREFOUR',
          amount: 120.0, 
          type: TransactionType.expense,
          categoryId: 'food', 
          date: DateTime.now().subtract(const Duration(days: 2)),
          isAiCategorized: true,
          aiConfidence: 0.92,
          merchantName: 'كارفور الأردن',
        ),
        TransactionEntity(
          id: '5', 
          title: 'إي فواتيركم - كهرباء', 
          rawTitle: 'EFAWATEERCOM-NEPCO-AMMAN',
          amount: 35.0, 
          type: TransactionType.expense,
          categoryId: 'housing', 
          date: DateTime.now().subtract(const Duration(days: 5)),
          isAiCategorized: true,
          aiConfidence: 1.0,
        ),
      ];

  FinancialSummaryEntity get currentMonthSummary => const FinancialSummaryEntity(
        totalIncome: 1650.0,
        totalExpenses: 980.0,
        totalSavings: 250.0,
        netBalance: 670.0,
        budgetUsedPercentage: 65.3,
        expensesByCategory: {
          'housing': 350.0,
          'transport': 45.0,
          'food': 165.0,
          'shopping': 120.0,
        },
        financialScore: 82,
        upcomingObligations: 145.0,
        currentLoansTotal: 4500.0,
        monthlyHistory: [950, 1100, 850, 980, 1050, 980],
        predictedClosingBalance: 125.0,
        deficitRiskLevel: DeficitRiskLevel.medium,
        daysUntilBalanceExhaustion: 18,
      );

  List<FinancialInsightEntity> get aiInsights => [
    const FinancialInsightEntity(
      id: 'i1',
      title: 'تحليل ذكي (رَشْد)',
      description: 'لاحظنا زيادة في مصروفات "المطاعم" هذا الأسبوع بنسبة 15%. ننصحك بالاعتماد أكثر على وجبات المنزل لتوفير 40 د.أ شهرياً.',
      severity: InsightSeverity.medium, 
    ),
    const FinancialInsightEntity(
      id: 'i3',
      title: 'تنبؤ بالعجز',
      description: 'بالنظر لنمط صرفك والالتزامات القادمة، قد يتبقى معك 125 د.أ فقط بنهاية الشهر. ننصح بتقليل "التسوق" غير الضروري.',
      severity: InsightSeverity.high, 
    ),
  ];

  // ── تحديث القروض النشطة (بمستوى برو) ──────────────────────
  List<LoanEntity> get activeLoans => [
        LoanEntity(
          id: 'L1',
          bankName: 'البنك العربي',
          loanTitle: 'قرض شخصي',
          totalAmount: 5000.0,
          remainingAmount: 4500.0,
          monthlyInstallment: 150.0,
          dueDate: DateTime.now().add(const Duration(days: 15)),
          // البيانات الجديدة
          interestRate: 0.0825, // 8.25%
          startDate: DateTime(2025, 1, 1), // بدأ في بداية العام
          loanTermMonths: 48, // قرض لـ 4 سنوات
          schedule: _generateMockSchedule(), // توليد جدول وهمي للدفعة الحالية والسابقة
        ),
      ];

  // دالة مساعدة لتوليد جزء بسيط من جدول السداد للعرض
  List<RepaymentScheduleItem> _generateMockSchedule() {
    return [
      RepaymentScheduleItem(
        monthNumber: 1,
        date: DateTime(2025, 2, 1),
        installment: 150.0,
        principalComponent: 115.0,
        interestComponent: 35.0,
        remainingBalance: 4885.0,
      ),
      RepaymentScheduleItem(
        monthNumber: 2,
        date: DateTime(2025, 3, 1),
        installment: 150.0,
        principalComponent: 116.0,
        interestComponent: 34.0,
        remainingBalance: 4769.0,
      ),
    ];
  }
  List<GovernmentSupportEntity> get availableSupport => [
  const GovernmentSupportEntity(
    id: 'gov_1',
    title: 'برنامج تكافل (المعونة الشهرية)',
    provider: 'صندوق المعونة الوطنية',
    description: 'دعم نقدي للأسر العفيفة وذوي الدخل المحدود لتأمين الاحتياجات الأساسية.',
    incomeCeiling: 600.0, // سقف تقديري
    category: SupportCategory.financial,
    officialLink: 'https://reg.naf.gov.jo/',
    estimatedAmount: 100.0,
  ),
  const GovernmentSupportEntity(
    id: 'gov_2',
    title: 'دعم الإيجار للمتضررين',
    provider: 'وزارة التنمية الاجتماعية',
    description: 'تغطية جزئية لتكاليف السكن للأسر التي انقطع دخلها بشكل مفاجئ.',
    incomeCeiling: 450.0,
    category: SupportCategory.housing,
    officialLink: 'https://www.mosd.gov.jo/',
  ),
];
}