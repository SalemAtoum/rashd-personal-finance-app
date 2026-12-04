import '../government_support_entity.dart';
import '../user_entity.dart';

class GovernmentSupportService {
  
  /// فحص الأهلية الذكي
  static Map<String, dynamic> checkEligibility({
    required UserEntity user,
    required GovernmentSupportEntity support,
  }) {
    // منطق برمجي: فحص الدخل الشهري مقابل سقف البرنامج
    bool isEligibleByIncome = user.monthlyIncome <= support.incomeCeiling;
    
    // حساب فجوة الاستحقاق (كم الفرق عن السقف)
    double gap = support.incomeCeiling - user.monthlyIncome;
    
    String message;
    if (isEligibleByIncome) {
      message = "أنت مؤهل مبدئياً بناءً على دخلك الشهري (${user.monthlyIncome} د.أ).";
    } else {
      message = "دخلك الحالي يتجاوز سقف هذا البرنامج بواقع ${gap.abs().toStringAsFixed(0)} د.أ.";
    }

    return {
      'isEligible': isEligibleByIncome,
      'statusMessage': message,
      'recommendation': isEligibleByIncome 
          ? "ننصحك بتجهيز الوثائق المطلوبة والتقديم عبر الرابط الرسمي." 
          : "يمكنك البحث عن برامج دعم بسقوف دخل أعلى.",
    };
  }
}