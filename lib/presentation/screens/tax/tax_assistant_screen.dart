import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:rashd1/presentation/providers/tax_provider.dart';
import '../../../core/constants/app_colors.dart';

class FinancialAssistantScreen extends StatefulWidget {
  const FinancialAssistantScreen({super.key});

  @override
  State<FinancialAssistantScreen> createState() => _FinancialAssistantScreenState();
}

class _FinancialAssistantScreenState extends State<FinancialAssistantScreen> {
  final List<Map<String, dynamic>> _messages = [
    {'text': 'أهلاً بك في رَشْد AI. أنا مستشارك المالي الشامل، كيف أساعدك في إدارة أموالك اليوم؟', 'isUser': false}
  ];

  final Map<String, List<String>> _categorizedQuestions = {
    'الضرائب ⚖️': [
      'كيف أحسب ضريبتي لعام 2026؟',
      'ما هي إعفاءات العائلة بالأردن؟',
      'متى الموعد النهائي للإقرار؟',
      'ما هي ضريبة المسقفات؟',
    ],
    'القروض 💰': [
      'كيف أسدد قرضي مبكراً؟',
      'هل القرض الشخصي أفضل أم التمويل؟',
      'كيف أحسن تصنيفي الائتماني؟',
      'ما هي فوائد إعادة الجدولة؟',
    ],
    'الادخار 🏦': [
      'كيف أوزع راتبي (50/30/20)؟',
      'ما هو صندوق الطوارئ المناسب؟',
      'كيف أستثمر 100 دينار شهرياً؟',
      'ما هي فوائد الادخار الرقمي؟',
    ],
    'عام 🌍': [
      'كيف أحسب زكاة أموالي؟',
      'كيف أتعامل مع الديون المتراكمة؟',
      'كيف أستفيد من دعم الخبز؟',
    ],
  };

  String _selectedCategory = 'الضرائب ⚖️';

  String handleTaxQuery(String userMessage, WidgetRef ref) {
  if (userMessage.contains('ضريبة') || userMessage.contains('كم أدفع')) {
    final monthlyReserve = ref.read(monthlyTaxReserveProvider);
    final annualTax = ref.read(estimatedTaxProvider);

    return '''
بناءً على دخلك الحالي يا بطل، حسبة رَشْد لعام 2026 بتحكي:
- لازم تخبي **${monthlyReserve.toStringAsFixed(2)} د.أ** من راتب هاد الشهر للضريبة.
- مجموع ضريبتك السنوية المتوقعة هو **${annualTax.toStringAsFixed(2)} د.أ**.
نصيحة رَشْد: حاول ترفع مصاريفك التشغيلية (فواتير، معدات) عشان ننزل هاي الحسبة! 📉
''';
  }
  return "سؤال ممتاز! خليني أحلل بياناتك وأردلك خبر.";
}
  // محرك الإجابات الذكي ✨
  String _getSmartResponse(String question) {
    if (question.contains('ضريبتي لعام 2026')) {
      return "في 2026، الضريبة تُحسب بعد خصم 9,000 دينار إعفاء شخصي. النسب تبدأ من 5% لأول 5,000 دينار زيادة، وتصل لـ 30% للمبالغ العالية.";
    } else if (question.contains('إعفاءات العائلة')) {
      return "الإعفاءات تشمل 9,000 دينار للمعالين، بالإضافة لـ 1,000 دينار لكل ابن (بحد أقصى 3 أبناء) وفواتير طبية وتعليمية موثقة.";
    } else if (question.contains('الموعد النهائي')) {
      return "آخر موعد لتقديم إقرار الدخل لعام 2025 هو 30 نيسان 2026. تأخرك قد يعرضك لغرامات تبدأ من 100 دينار.";
    } else if (question.contains('المسقفات')) {
      return "ضريبة المسقفات تُدفع لأمانة عمان أو البلدية عن العقارات، وتبلغ عادةً 15% من القيمة الإيجارية المقدرة للعقار بعد الخصومات.";
    } else if (question.contains('أسدد قرضي مبكراً')) {
      return "السداد المبكر يقلل الفوائد المتبقية، لكن تأكد من نسبة 'عمولة السداد المبكر' في عقدك، وغالباً ما تكون 1% من المبلغ المتبقي.";
    } else if (question.contains('تصنيفي الائتماني')) {
      return "لتحسين تصنيفك في (CRIF)، سدد الأقساط بموعدها، قلل من طلب القروض المتكرر، ولا تتجاوز 50% من سقف بطاقتك الائتمانية.";
    } else if (question.contains('50/30/20')) {
      return "قاعدة ذهبية: 50% لالتزاماتك (إيجار، فواتير)، 30% لرغباتك، و20% للادخار أو سداد الديون. ابدأ بتطبيقها فوراً!";
    } else if (question.contains('100 دينار')) {
      return "يمكنك البدء بصناديق الاستثمار المشتركة أو الذهب، أو فتح حساب توفير بعائد تراكمي. الاستمرار أهم من المبلغ!";
    } else if (question.contains('زكاة')) {
      return "الزكاة 2.5% من أموالك المدخرة إذا بلغت النصاب (قيمة 85 غرام ذهب) وحال عليها الحول (سنة هجرية).";
    } else if (question.contains('دعم الخبز')) {
      return "يتم التقديم عبر منصة (تكملة) التابعة لصندوق المعونة الوطنية، ويستهدف الأسر الأردنية التي يقل دخلها عن حد معين.";
    }
    return "هذا سؤال مهم جداً في الإدارة المالية. أنصحك بمراجعة سجلاتك المالية واستخدام أدوات التحليل في 'رَشْد' للحصول على أدق نتيجة.";
  }

  void _handleQuestion(String question) {
    setState(() => _messages.add({'text': question, 'isUser': true}));
    
    Future.delayed(const Duration(milliseconds: 800), () {
      String answer = _getSmartResponse(question);
      setState(() => _messages.add({'text': answer, 'isUser': false}));
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFC),
      appBar: AppBar(title: const Text('مساعد رَشْد المالي'), centerTitle: true, elevation: 0.5),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(20),
              itemCount: _messages.length,
              itemBuilder: (context, index) => _buildChatBubble(_messages[index]),
            ),
          ),

          // ── منطقة المقترحات المطورّة ✨ ──
          Container(
            padding: const EdgeInsets.fromLTRB(0, 15, 0, 95),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: const BorderRadius.vertical(top: Radius.circular(32)),
              boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 20)],
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // شريط التصنيفات بعرض مرن ✨
              // 1. شريط التصنيفات المطور (بدون ChoiceChip النكد) ✨
SizedBox(
  height: 45, // مساحة كافية للتحرك
  child: ListView(
    scrollDirection: Axis.horizontal,
    padding: const EdgeInsets.symmetric(horizontal: 20),
    children: _categorizedQuestions.keys.map((cat) {
      bool isSelected = _selectedCategory == cat;
      return Padding(
        padding: const EdgeInsets.only(left: 10),
        child: InkWell(
          onTap: () => setState(() => _selectedCategory = cat),
          mouseCursor: SystemMouseCursors.click, // الماوس بصير إيد ✨
          borderRadius: BorderRadius.circular(16),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 250),
            padding: const EdgeInsets.symmetric(horizontal: 25, vertical: 10), // مساحة عرضية ضخمة عشان ما يقص ✨
            decoration: BoxDecoration(
              color: isSelected ? AppColors.primary : Colors.grey[100],
              borderRadius: BorderRadius.circular(16),
              border: Border.all(
                color: isSelected ? AppColors.primary : Colors.transparent,
                width: 1.5
              ),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min, // بياخد مساحة النص فقط ✨
              children: [
                Text(
                  cat,
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                    color: isSelected ? Colors.white : Colors.black87,
                  ),
                ),
                if (isSelected) ...[
                  const SizedBox(width: 8),
                  const Icon(Icons.check_circle_outline, color: Colors.white, size: 16), // علامة الصح بتبين إنك اخترت ✨
                ]
              ],
            ),
          ),
        ),
      );
    }).toList(),
  ),
),
                // 2. منطقة الأسئلة المقترحة ✨
                SingleChildScrollView(
                  child: Column(
                    children: _categorizedQuestions[_selectedCategory]!
                        .map((q) => _buildSuggestedRow(q))
                        .toList(),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
                
  }

  Widget _buildChatBubble(Map<String, dynamic> msg) {
    bool isUser = msg['isUser'];
    return Align(
      alignment: isUser ? Alignment.centerRight : Alignment.centerLeft,
      child: Container(
        margin: const EdgeInsets.only(bottom: 15),
        padding: const EdgeInsets.all(16),
        constraints: BoxConstraints(maxWidth: MediaQuery.of(context).size.width * 0.78),
        decoration: BoxDecoration(
          color: isUser ? AppColors.primary : Colors.white,
          borderRadius: BorderRadius.circular(20).copyWith(
            bottomRight: isUser ? const Radius.circular(0) : null,
            bottomLeft: !isUser ? const Radius.circular(0) : null,
          ),
          boxShadow: [if (!isUser) BoxShadow(color: Colors.black.withOpacity(0.02), blurRadius: 10)],
        ),
        child: Text(msg['text'], style: TextStyle(color: isUser ? Colors.white : Colors.black87, fontSize: 13, height: 1.5)),
      ),
    ).animate().fadeIn().slideY(begin: 0.05);
  }

  Widget _buildSuggestedRow(String text) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      child: InkWell( // استخدام InkWell بدلاً من GestureDetector للتفاعل ✨
        onTap: () => _handleQuestion(text),
        mouseCursor: SystemMouseCursors.click, // تحويل الماوس لشكل اليد ✨
        borderRadius: BorderRadius.circular(12),
        hoverColor: AppColors.primary.withOpacity(0.05), // لون عند التحويم ✨
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
          decoration: BoxDecoration(
            color: const Color(0xFFF1F5F9).withOpacity(0.7), 
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: Colors.black.withOpacity(0.03)),
          ),
          child: Row(
            children: [
              const Icon(Icons.help_outline, size: 16, color: AppColors.primary),
              const SizedBox(width: 12),
              Expanded(child: Text(text, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: Color(0xFF334155)))),
              const Icon(Icons.arrow_back_ios_new, size: 12, color: Colors.grey),
            ],
          ),
        ),
      ),
    ).animate().fadeIn(delay: 100.ms);
  }
}