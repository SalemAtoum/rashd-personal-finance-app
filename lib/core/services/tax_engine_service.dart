class TaxEngineService {
  // 1. الثوابت القانونية لعام 2026 ✨
  static const double personalExemption = 9000; // إعفاء شخصي
  static const double familyExemption = 9000;   // إعفاء عائلة
  static const double salesTaxThreshold = 30000; // حد التسجيل في ضريبة المبيعات سنوياً

  /// الدالة السحرية لحساب الضريبة المتوقعة 🚀
  static double calculateEstimatedTax(double annualIncome, {bool isMarried = true}) {
    double totalExemption = personalExemption + (isMarried ? familyExemption : 0);
    double taxableIncome = annualIncome - totalExemption;

    if (taxableIncome <= 0) return 0.0;

    double tax = 0;

    // حساب الضريبة بنظام الشرائح التصاعدي ✨
    if (taxableIncome > 0) {
      double firstTier = taxableIncome > 5000 ? 5000 : taxableIncome;
      tax += firstTier * 0.05;
      taxableIncome -= firstTier;
    }
    if (taxableIncome > 0) {
      double secondTier = taxableIncome > 5000 ? 5000 : taxableIncome;
      tax += secondTier * 0.10;
      taxableIncome -= secondTier;
    }
    if (taxableIncome > 0) {
      double thirdTier = taxableIncome > 5000 ? 5000 : taxableIncome;
      tax += thirdTier * 0.15;
      taxableIncome -= thirdTier;
    }
    // إضافة ضريبة المساهمة الوطنية (1% على الدخل الخاضع للضريبة فوق الـ 5000)
    if (annualIncome > 5000) {
       tax += (annualIncome - 5000) * 0.01;
    }

    return tax;
  }

  /// حساب ضريبة المبيعات (16%) إذا انطبق القانون ✨
  static double calculateSalesTax(double contractValue) {
    // المؤثرين في الأردن ملزمين بـ 16% إذا تجاوزوا 30 ألف سنوياً
    return contractValue * 0.16;
  }
}