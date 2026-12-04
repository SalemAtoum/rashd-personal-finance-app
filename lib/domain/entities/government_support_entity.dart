import 'package:equatable/equatable.dart';

enum SupportCategory { financial, health, education, housing }

class GovernmentSupportEntity extends Equatable {
  final String id;
  final String title;            // اسم البرنامج (مثلاً: تكافل 1)
  final String provider;         // الجهة (مثلاً: صندوق المعونة الوطنية)
  final String description;      // وصف البرنامج
  final double incomeCeiling;    // سقف الدخل للتأهل
  final SupportCategory category;
  final String officialLink;     // رابط التقديم الرسمي
  final double? estimatedAmount; // مبلغ تقريبي (إذا وجد)

  const GovernmentSupportEntity({
    required this.id,
    required this.title,
    required this.provider,
    required this.description,
    required this.incomeCeiling,
    required this.category,
    required this.officialLink,
    this.estimatedAmount,
  });

  @override
  List<Object?> get props => [id, incomeCeiling];
}