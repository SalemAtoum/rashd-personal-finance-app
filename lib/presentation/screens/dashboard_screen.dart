// lib/presentation/screens/dashboard/dashboard_screen.dart
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart'; 
import 'package:rashd1/core/constants/app_colors.dart';
import 'package:rashd1/core/constants/app_text_styles.dart';
import 'package:rashd1/presentation/providers/app_providers.dart';
import 'package:rashd1/presentation/providers/tax_provider.dart';
import 'package:rashd1/presentation/screens/profile/profile_screen.dart';
import 'package:rashd1/presentation/widgets/cards/balance_card.dart';
import 'package:rashd1/presentation/widgets/cards/transaction_tile.dart';
import 'package:rashd1/presentation/widgets/cards/insight_card.dart';
import 'package:rashd1/presentation/widgets/common/section_header.dart';
import 'package:rashd1/presentation/widgets/common/shimmer_loader.dart';
import 'package:rashd1/domain/entities/financial_summary_entity.dart';
// استيراد صفحة التحليل (الدائرة) ✨
import 'package:rashd1/presentation/screens/analysis/analysis_screen.dart';
// استيراد صفحة الخطة المالية 🚀
import 'package:rashd1/presentation/screens/plan/financial_plan_screen.dart';

class DashboardScreen extends ConsumerWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final user = ref.watch(authProvider).user;
    final summaryAsync = ref.watch(financialSummaryProvider);
    final transactionsAsync = ref.watch(transactionsProvider);
    final insightsAsync = ref.watch(insightsProvider);
    
    // 🔔 مراقبة الإنذارات الذكية
    final alerts = ref.watch(smartAlertsProvider);

    return Scaffold(
      backgroundColor: AppColors.background,
      body: CustomScrollView(
        physics: const BouncingScrollPhysics(),
        slivers: [
          SliverAppBar(
            expandedHeight: 85,
            toolbarHeight: 80,
            floating: true,
            pinned: true,
            backgroundColor: AppColors.background,
            elevation: 0,
            centerTitle: false,
            flexibleSpace: FlexibleSpaceBar(
              titlePadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              title: ConstrainedBox(
                constraints: const BoxConstraints(maxHeight: 45),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween, 
                  children: [
                    // 1. 🏛️ اللوجو والاسم (صار الآن على اليسار) ✨
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Image.asset(
                          'assets/images/Main_logo.png', 
                          width: 45,
                          height: 45,
                        ).animate().fadeIn().scale(delay: 200.ms),
                        const SizedBox(width: 12),
                        Flexible(
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            crossAxisAlignment: CrossAxisAlignment.start, // محاذاة لليسار ✨
                            children: [
                              Text('مرحباً بك،', style: AppTextStyles.bodySmall.copyWith(fontSize: 10)),
                              Text(
                                user?.name.split(' ').first ?? 'المستخدم',
                                style: AppTextStyles.headlineSmall.copyWith(fontSize: 14, fontWeight: FontWeight.bold),
                                overflow: TextOverflow.ellipsis,
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),

                    // 2. 👤 دائرة الحساب (صارت الآن على اليمين) ✨
                    InkWell(
                      onTap: () => _showProfileMenu(context, ref),
                      borderRadius: BorderRadius.circular(20),
                      child: Container(
                        padding: const EdgeInsets.all(2),
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(color: AppColors.primary.withOpacity(0.2), width: 1.5),
                        ),
                        child: CircleAvatar(
                          radius: 13,
                          backgroundColor: AppColors.primary.withOpacity(0.1),
                          child: Text(
                            user?.name[0].toUpperCase() ?? 'U',
                            style: const TextStyle(color: AppColors.primary, fontSize: 12, fontWeight: FontWeight.bold),
                          ),
                        ),
                      ),
                    ).animate().fadeIn(delay: 300.ms).slideX(begin: 0.2), // عكسنا الإزاحة لتناسب الجهة الجديدة ✨
                  ],
                ),
              ),
            ),
          ),  

          // ── قسم الإنذارات الذكية ⚠️ ──
          if (alerts.isNotEmpty)
            SliverPadding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              sliver: SliverList(
                delegate: SliverChildBuilderDelegate(
                  (context, index) => _buildAlertTile(alerts[index])
                      .animate()
                      .shake(delay: (index * 100).ms)
                      .fadeIn(),
                  childCount: alerts.length,
                ),
              ),
            ),

          SliverPadding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            sliver: SliverList(
              delegate: SliverChildListDelegate([
                
                // 1. بطاقة الرصيد والتوقعات
                summaryAsync.when(
                  data: (summary) => Column(
                    children: [
                      if (summary.deficitRiskLevel == DeficitRiskLevel.high)
                        _buildEmergencyBanner(context, summary),
                      
                      const SizedBox(height: 16),
                      BalanceCard(summary: summary).animate().fadeIn().slideY(begin: 0.1),
                      const SizedBox(height: 16),
                      _buildTaxInsightCard(ref),
                      const SizedBox(height: 16),
                      _buildPredictionCard(summary, ref),
                    ],
                  ),
                  loading: () => const ShimmerLoader(height: 200, borderRadius: 24),
                  error: (err, _) => const Text('خطأ في تحميل البيانات'),
                ),
                
                const SizedBox(height: 16),

                // 2. بطاقة خطة التحسين المالي
                _buildPlanCTA(context).animate().fadeIn(delay: 400.ms).slideX(begin: 0.1),

                const SizedBox(height: 24),
                
                // 3. توصيات رَشْد
                const SectionHeader(title: 'توصيات رَشْد'),
                insightsAsync.when(
                  data: (insights) => insights.isNotEmpty 
                    ? Column(
                        children: insights.map((i) => Padding(
                          padding: const EdgeInsets.only(bottom: 12),
                          child: InsightCard(insight: i, isCompact: true).animate().fadeIn(),
                        )).toList(),
                      )
                    : const SizedBox(),
                  loading: () => const ShimmerLoader(height: 80),
                  error: (_, __) => const SizedBox(),
                ),
                
                const SizedBox(height: 24),

                // 4. تحليل المصروفات
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text('تحليل المصروفات', style: AppTextStyles.headlineSmall),
                    TextButton.icon(
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) => const AnalysisScreen()),
                        );
                      },
                      icon: const Icon(Icons.pie_chart_outline_rounded, size: 18, color: AppColors.primary),
                      label: const Text('التفاصيل', style: TextStyle(color: AppColors.primary, fontWeight: FontWeight.bold)),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                
                // 5. العمليات الأخيرة
                const SectionHeader(title: 'آخر العمليات'),
                transactionsAsync.when(
                  data: (transactions) => ListView.separated(
                    shrinkWrap: true,
                    padding: EdgeInsets.zero,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: transactions.take(5).length,
                    separatorBuilder: (_, __) => const SizedBox(height: 8),
                    itemBuilder: (context, index) => TransactionTile(transaction: transactions[index]),
                  ),
                  loading: () => Column(
                    children: List.generate(3, (index) => const Padding(
                      padding: EdgeInsets.only(bottom: 12),
                      child: ShimmerLoader(height: 60),
                    )),
                  ),
                  error: (_, __) => const SizedBox(),
                ),
                const SizedBox(height: 100),
              ]),
            ),
          ),
        ],
      ),
    );
  }

  // ── دالة إظهار قائمة الحساب (YouTube Style) ✨ ──
  void _showProfileMenu(BuildContext context, WidgetRef ref) {
    final user = ref.read(authProvider).user;
    showGeneralDialog(
      context: context,
      barrierDismissible: true,
      barrierLabel: "Profile",
      transitionDuration: const Duration(milliseconds: 250),
      pageBuilder: (context, anim1, anim2) {
        return Align(
          alignment: Alignment.topLeft,
          child: Container(
            margin: const EdgeInsets.only(top: 60, left: 20),
            width: 280,
            decoration: BoxDecoration(
              color: const Color(0xFF1E1E1E), 
              borderRadius: BorderRadius.circular(20),
              boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.4), blurRadius: 20)],
            ),
            child: Material(
              color: Colors.transparent,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                   _buildProfileHeader(user?.name ?? 'المستخدم', 'user@rashd.jo'),
                   const Divider(color: Colors.white10, height: 1),
                   _buildMenuItem(Icons.account_circle_outlined, 'إدارة حساب رَشْد', () {
  Navigator.pop(context); // إغلاق المنيو أولاً
  Navigator.push(
    context,
    MaterialPageRoute(builder: (context) => const ProfileScreen()), // فتح الشاشة الجديدة ✨
  );
}),
                ]
              ),
            ),
          ),
        );
      },
      transitionBuilder: (context, anim1, anim2, child) {
        return FadeTransition(opacity: anim1, child: ScaleTransition(scale: anim1, child: child));
      },
    );
  }

  Widget _buildProfileHeader(String name, String email) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Row(
        children: [
          CircleAvatar(
            radius: 20,
            backgroundColor: AppColors.primary,
            child: Text(name[0].toUpperCase(), style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(name, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 14)),
                Text(email, style: const TextStyle(color: Colors.white54, fontSize: 10)),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMenuItem(IconData icon, String title, VoidCallback onTap, {bool isDestructive = false, bool isToggle = false, WidgetRef? ref}) {
    return ListTile(
      dense: true,
      leading: Icon(icon, color: isDestructive ? Colors.redAccent : Colors.white70, size: 20),
      title: Text(title, style: TextStyle(color: isDestructive ? Colors.redAccent : Colors.white, fontSize: 13)),
      trailing: isToggle && ref != null 
          ? Transform.scale(
              scale: 0.7, // هيك بنصغر السويتش صح ✨
              child: Switch(
                value: ref.watch(isPrivacyModeProvider), 
                onChanged: (v) => ref.read(isPrivacyModeProvider.notifier).toggle(v),
                activeColor: AppColors.primary,
              ),
            )
          : const Icon(Icons.arrow_back_ios_new, color: Colors.white24, size: 12),
      onTap: onTap,
    );
  }

  Widget _buildAlertTile(Map<String, dynamic> alert) {
    final isCritical = alert['type'] == 'emergency' || alert['type'] == 'critical';
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: isCritical ? Colors.red.withOpacity(0.05) : Colors.orange.withOpacity(0.05),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: isCritical ? Colors.red.withOpacity(0.3) : Colors.orange.withOpacity(0.3)),
      ),
      child: Row(
        children: [
          Icon(Icons.warning_amber_rounded, color: isCritical ? Colors.red : Colors.orange, size: 20),
          const SizedBox(width: 12),
          Expanded(
            child: Text(alert['title'], style: AppTextStyles.labelSmall.copyWith(fontWeight: FontWeight.bold)),
          ),
        ],
      ),
    );
  }

  Widget _buildEmergencyBanner(BuildContext context, FinancialSummaryEntity summary) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        gradient: const LinearGradient(colors: [Color(0xFFD32F2F), Color(0xFFEF5350)]),
        borderRadius: BorderRadius.circular(20),
        boxShadow: [BoxShadow(color: Colors.red.withOpacity(0.3), blurRadius: 10, offset: const Offset(0, 4))],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Row(
            children: [
              Icon(Icons.gpp_maybe_rounded, color: Colors.white),
              SizedBox(width: 10),
              Text('وضع الطوارئ مفعل', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
            ],
          ),
          const SizedBox(height: 8),
          const Text(
            'تم رصد خطر عجز مالي مرتفع. قمنا بتفعيل خطة تقشف مقترحة لضمان استقرارك.',
            style: TextStyle(color: Colors.white70, fontSize: 11),
          ),
          const SizedBox(height: 10),
          ElevatedButton(
            onPressed: () {},
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.white.withOpacity(0.2),
              foregroundColor: Colors.white,
              elevation: 0,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
            ),
            child: const Text('عرض خطة التقشف ↗', style: TextStyle(fontSize: 12)),
          ),
        ],
      ),
    );
  }

  Widget _buildPlanCTA(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: Ink(
        decoration: BoxDecoration(
          gradient: AppColors.primaryGradient,
          borderRadius: BorderRadius.circular(24),
          boxShadow: [BoxShadow(color: AppColors.primary.withOpacity(0.3), blurRadius: 10, offset: const Offset(0, 5))],
        ),
        child: InkWell(
          onTap: () => Navigator.push(context, MaterialPageRoute(builder: (context) => const FinancialPlanScreen())),
          borderRadius: BorderRadius.circular(24),
          mouseCursor: SystemMouseCursors.click, 
          splashColor: Colors.white.withOpacity(0.1),
          hoverColor: Colors.white.withOpacity(0.05),
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Row(
              children: [
                const Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('اكتشف خطتك المالية الشخصية', 
                        style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16)),
                      SizedBox(height: 5),
                      Text('AI يولد لك خارطة طريق لـ 6 أشهر القادمة', 
                        style: TextStyle(color: Colors.white70, fontSize: 12)),
                    ],
                  ),
                ),
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(color: Colors.white.withOpacity(0.2), shape: BoxShape.circle),
                  child: const Icon(Icons.arrow_forward_ios, color: Colors.white, size: 14),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // 1. أضفنا WidgetRef كـ parameter للدالة ✨
Widget _buildPredictionCard(FinancialSummaryEntity summary, WidgetRef ref) {
    final isPrivate = ref.watch(isPrivacyModeProvider); // 2. مراقبة وضع الخصوصية ✨
    final fmt = NumberFormat('#,##0', 'ar_JO');
    
    Color riskColor;
    String riskText;
    switch (summary.deficitRiskLevel) {
      case DeficitRiskLevel.high: riskColor = AppColors.error; riskText = 'خطر عجز مرتفع'; break;
      case DeficitRiskLevel.medium: riskColor = Colors.orange; riskText = 'خطر عجز متوسط'; break;
      default: riskColor = AppColors.success; riskText = 'وضع مستقر';
    }
    
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: riskColor.withOpacity(0.3)),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(color: riskColor.withOpacity(0.1), shape: BoxShape.circle),
            child: Icon(Icons.auto_awesome, color: riskColor, size: 24),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text('تنبؤ رَشْد لنهاية الشهر', style: AppTextStyles.labelLarge),
                    Text(riskText, style: AppTextStyles.labelSmall.copyWith(color: riskColor)),
                  ],
                ),
                const SizedBox(height: 4),
                RichText(
                  text: TextSpan(
                    style: AppTextStyles.bodyMedium.copyWith(color: AppColors.textSecondary),
                    children: [
                      const TextSpan(text: 'يتوقع النظام بقاء '),
                      TextSpan(
                        // 3. السحر هون: إذا الخصوصية مفعلة اظهر نجوم ✨
                        text: isPrivate ? '**** د.أ' : '${fmt.format(summary.predictedClosingBalance)} د.أ',
                        style: const TextStyle(fontWeight: FontWeight.bold, color: AppColors.textPrimary),
                      ),
                      TextSpan(text: '. رصيدك سيصمد لـ ${summary.daysUntilBalanceExhaustion} يوماً.'),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
  // 🟢 حط الدالة هون في آخر الكلاس
  Widget _buildTaxInsightCard(WidgetRef ref) {
    final monthlyTax = ref.watch(monthlyTaxReserveProvider);
    final isPrivate = ref.watch(isPrivacyModeProvider);

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.amber.withOpacity(0.1),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: Colors.amber.withOpacity(0.3)),
        ),
        child: Row(
          children: [
            const Icon(Icons.account_balance_outlined, color: Colors.amber, size: 30),
            const SizedBox(width: 15),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('مخصصات الضريبة (تقديري)', 
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13, color: AppColors.textPrimary)),
                  Text(
                    isPrivate ? '**** د.أ' : '${monthlyTax.toStringAsFixed(2)} د.أ هاد الشهر',
                    style: const TextStyle(color: Colors.amber, fontWeight: FontWeight.bold),
                  ),
                ],
              ),
            ),
            const Icon(Icons.info_outline, size: 16, color: Colors.grey),
          ],
        ),
      ),
    ).animate().slideX(begin: 0.2); // حركة دخول أنيقة من اليمين ✨
  }
}