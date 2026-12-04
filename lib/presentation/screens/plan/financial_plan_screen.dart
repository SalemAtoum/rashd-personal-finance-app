import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:rashd1/core/constants/app_colors.dart';
import 'package:rashd1/core/constants/app_text_styles.dart';
import 'package:rashd1/domain/entities/financial_plan_entity.dart';
import 'package:rashd1/presentation/providers/app_providers.dart';

class FinancialPlanScreen extends ConsumerWidget {
  const FinancialPlanScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final planAsync = ref.watch(financialPlanProvider);
    final selectedDuration = ref.watch(selectedPlanDurationProvider);

    return Scaffold(
      backgroundColor: AppColors.background,
      body: CustomScrollView(
        slivers: [
          // ── Header فخم ──────────────────────
          SliverAppBar(
            expandedHeight: 85,
            pinned: true,
            flexibleSpace: FlexibleSpaceBar(
              title: const Text('خطة التحسين المالي', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
              background: Container(
                decoration: const BoxDecoration(gradient: AppColors.primaryGradient),
              ),
            ),
          ),

          // ── تبديل المدة (3 أو 6 أشهر) ──────────────────────
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: SegmentedButton<int>(
                segments: const [
                  ButtonSegment(value: 3, label: Text('3 أشهر')),
                  ButtonSegment(value: 6, label: Text('6 أشهر')),
                ],
                selected: {selectedDuration},
                onSelectionChanged: (val) => ref.read(selectedPlanDurationProvider.notifier).state = val.first,
              ),
            ),
          ),

          // ── الإضافة الجديدة: شريط التقدم الإجمالي ──────────────────────
          SliverToBoxAdapter(
            child: planAsync.whenData((plan) {
              final completedCount = ref.watch(completedTasksProvider).length;
              final totalTasks = plan.monthlyTasks.values.expand((t) => t).length;
              final progress = totalTasks > 0 ? completedCount / totalTasks : 0.0;

              return Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text('تقدمك في الخطة', style: TextStyle(fontWeight: FontWeight.bold)),
                        Text('${(progress * 100).toInt()}%', style: const TextStyle(color: AppColors.primary, fontWeight: FontWeight.bold)),
                      ],
                    ),
                    const SizedBox(height: 8),
                    LinearProgressIndicator(
                      value: progress,
                      backgroundColor: AppColors.primary.withOpacity(0.1),
                      color: AppColors.primary,
                      minHeight: 10,
                      borderRadius: BorderRadius.circular(5),
                    ),
                  ],
                ),
              );
            }).value ?? const SizedBox(),
          ),

          // ── عرض الخطة ──────────────────────
          planAsync.when(
            data: (plan) => SliverList(
              delegate: SliverChildBuilderDelegate(
                (context, index) {
                  final month = plan.monthlyTasks.keys.elementAt(index);
                  final tasks = plan.monthlyTasks[month]!;
                  return _buildMonthSection(context, ref, month, tasks);
                },
                childCount: plan.monthlyTasks.length,
              ),
            ),
            loading: () => const SliverFillRemaining(child: Center(child: CircularProgressIndicator())),
            error: (_, __) => const SliverFillRemaining(child: Center(child: Text('خطأ في تحميل الخطة'))),
          ),
          
          // ── نصائح الـ AI المخصصة ──────────────────────
          SliverToBoxAdapter(
            child: planAsync.whenData((plan) => _buildAiTips(plan.personalizedTips)).value ?? const SizedBox(),
          ),
          const SliverToBoxAdapter(child: SizedBox(height: 50)),
        ],
      ),
    );
  }

  Widget _buildMonthSection(BuildContext context, WidgetRef ref, int month, List<dynamic> tasks) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('الشهر $month', style: AppTextStyles.labelLarge.copyWith(color: AppColors.primary)),
          const SizedBox(height: 10),
          ...tasks.map((task) {
            final item = task as PlanTask; 
            final isCompleted = ref.watch(completedTasksProvider).contains(item.id);
            
            return Card(
              elevation: 0,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(15),
                side: BorderSide(color: isCompleted ? AppColors.primary.withOpacity(0.5) : Colors.grey.withOpacity(0.2)),
              ),
              child: ListTile(
                leading: IconButton(
                  icon: Icon(
                    isCompleted ? Icons.check_circle : Icons.check_circle_outline,
                    color: isCompleted ? AppColors.primary : Colors.grey,
                    size: 28,
                  ),
                  onPressed: () => ref.read(completedTasksProvider.notifier).toggleTask(item.id),
                ),
                title: Text(item.title, style: TextStyle(fontWeight: FontWeight.bold, decoration: isCompleted ? TextDecoration.lineThrough : null)),
                subtitle: Text(item.description),
              ),
            );
          }),
        ],
      ),
    );
  }

  Widget _buildAiTips(List<String> tips) {
    return Container(
      margin: const EdgeInsets.all(16),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColors.primarySurface,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppColors.primary.withOpacity(0.1)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Row(
            children: [
              Icon(Icons.auto_awesome, color: AppColors.primary, size: 20),
              SizedBox(width: 10),
              Text('نصائح مخصصة لك (AI)', style: TextStyle(fontWeight: FontWeight.bold)),
            ],
          ),
          const SizedBox(height: 15),
          ...tips.map((tip) => Padding(
            padding: const EdgeInsets.only(bottom: 8.0),
            child: Row(children: [
              const Icon(Icons.lightbulb_outline, size: 16, color: Colors.orange),
              const SizedBox(width: 10),
              Expanded(child: Text(tip, style: const TextStyle(fontSize: 12))),
            ])),
          ),
        ],
      ),
    );
  }
}