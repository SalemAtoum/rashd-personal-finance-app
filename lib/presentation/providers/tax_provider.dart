import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../core/services/tax_engine_service.dart';
import 'app_providers.dart';

// Provider بحسب الضريبة السنوية المتوقعة بناءً على دخل المستخدم الحالي ✨
final estimatedTaxProvider = Provider<double>((ref) {
  final user = ref.watch(authProvider).user;
  if (user == null) return 0.0;

  // بنضرب الدخل الشهري بـ 12 عشان نطلع الدخل السنوي ونحسب الضريبة 📈
  double annualIncome = user.monthlyIncome * 12;
  
  return TaxEngineService.calculateEstimatedTax(annualIncome);
});

// Provider بحسب كم لازم "تقتطع" من راتبك هاد الشهر للضريبة ✨
final monthlyTaxReserveProvider = Provider<double>((ref) {
  final annualTax = ref.watch(estimatedTaxProvider);
  return annualTax / 12;
});