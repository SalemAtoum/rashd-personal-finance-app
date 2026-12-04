// lib/domain/entities/transaction_entity.dart
import 'package:equatable/equatable.dart';

enum TransactionType { income, expense }

class TransactionEntity extends Equatable {
  final String id;
  final String title;               // العنوان الذي يظهر للمستخدم
  final String rawTitle;            // النص الأصلي من البنك (مثلاً: POS-CARREFOUR-AMMAN)
  final double amount;
  final TransactionType type;
  final String categoryId;
  final DateTime date;
  final bool isGovernmentTransaction;
  
  // ── حقول الذكاء الاصطناعي الجديدة (للإضافة الثانية) ──────────────
  final bool isAiCategorized;       // هل تم تصنيفها بواسطة الذكاء الاصطناعي؟
  final double aiConfidence;        // نسبة التأكد من التصنيف (0.0 إلى 1.0)
  final String? merchantName;       // اسم التاجر المستخلص ذكياً

  const TransactionEntity({
    required this.id,
    required this.title,
    required this.rawTitle,
    required this.amount,
    required this.type,
    required this.categoryId,
    required this.date,
    this.isGovernmentTransaction = false,
    this.isAiCategorized = false,
    this.aiConfidence = 0.0,
    this.merchantName,
  });

  bool get isExpense => type == TransactionType.expense;

  @override
  List<Object?> get props => [id, date, amount, categoryId, isAiCategorized];
}