import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_text_styles.dart';
import '../../../domain/entities/educational_content_entity.dart';
import '../../providers/app_providers.dart';

class QuizScreen extends StatefulWidget {
  final EducationalContentEntity content;
  const QuizScreen({super.key, required this.content});

  @override
  State<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> {
  int _currentQuestionIndex = 0;
  int _score = 0;

  void _answerQuestion(int selectedIndex, WidgetRef ref) {
    if (selectedIndex == widget.content.questions![_currentQuestionIndex].correctAnswerIndex) {
      _score++;
    }

    if (_currentQuestionIndex < widget.content.questions!.length - 1) {
      setState(() => _currentQuestionIndex++);
    } else {
      _showResults(ref);
    }
  }

  void _showResults(WidgetRef ref) {
    // 1. تحديد ما إذا كان المستخدم قد نجح (مثلاً أجاب على نصف الأسئلة أو أكثر) ✨
    bool isPassed = _score >= (widget.content.questions!.length / 2);

    if (isPassed) {
      // 2. إضافة النقاط لرصيد المستخدم
      ref.read(userPointsProvider.notifier).state += widget.content.rewardPoints;
      
      // 3. إظهار رسالة النجاح (SnackBar) كما في شاشة الفيديو ✨
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('أحسنت! كسبت ${widget.content.rewardPoints} نقطة 🎉'),
          backgroundColor: AppColors.success, // استخدام أخضر رَشْد
        ),
      );
    }

    // 4. عرض ملخص النتيجة في Dialog
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)), // توحيد الحواف
        title: Text(isPassed ? 'تهانينا! 🎉' : 'حاول مرة أخرى 🫡', textAlign: TextAlign.center),
        content: Text(
          'لقد أجبت على $_score من أصل ${widget.content.questions!.length} أسئلة بشكل صحيح.',
          textAlign: TextAlign.center,
        ),
        actions: [
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () {
                Navigator.pop(context); // إغلاق الديالوج
                Navigator.pop(context); // العودة لشاشة الأكاديمية
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primary,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              ),
              child: const Text('العودة للأكاديمية', style: TextStyle(color: Colors.white)),
            ),
          ),
        ],
      ),
    );
  }
  
  @override
  Widget build(BuildContext context) {
    final question = widget.content.questions![_currentQuestionIndex];

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(title: const Text('تحدي رَشْد الذكي'), centerTitle: true),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          children: [
            LinearProgressIndicator(
              value: (_currentQuestionIndex + 1) / widget.content.questions!.length,
              color: AppColors.primary,
              backgroundColor: AppColors.divider,
            ),
            const SizedBox(height: 40),
            Text(question.question, style: AppTextStyles.labelLarge, textAlign: TextAlign.center),
            const SizedBox(height: 30),
            ...List.generate(question.options.length, (index) => 
              Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: Consumer(builder: (context, ref, _) => OutlinedButton(
                  onPressed: () => _answerQuestion(index, ref),
                  style: OutlinedButton.styleFrom(
                    minimumSize: const Size(double.infinity, 56),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                  ),
                  child: Text(question.options[index]),
                )),
              )
            ),
          ],
        ),
      ),
    );
  }
}