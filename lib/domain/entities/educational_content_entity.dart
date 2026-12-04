import 'package:equatable/equatable.dart';

// أنواع المحتوى التعليمي
enum ContentType { video, quiz }

class EducationalContentEntity extends Equatable {
  final String id;
  final String title;
  final String description;
  final String thumbnailUrl; // صورة غلاف الفيديو
  final String? videoUrl;    // رابط الفيديو (YouTube أو محلي)
  final int rewardPoints;    // النقاط اللي بيكسبها اليوزر
  final ContentType type;
  final List<QuizQuestion>? questions; // فقط إذا كان النوع Quiz

  const EducationalContentEntity({
    required this.id,
    required this.title,
    required this.description,
    required this.thumbnailUrl,
    this.videoUrl,
    required this.rewardPoints,
    required this.type,
    this.questions,
  });

  @override
  List<Object?> get props => [id, title, rewardPoints, type];
}

class QuizQuestion extends Equatable {
  final String question;
  final List<String> options;
  final int correctAnswerIndex;

  const QuizQuestion({
    required this.question,
    required this.options,
    required this.correctAnswerIndex,
  });

  @override
  List<Object?> get props => [question, options, correctAnswerIndex];
}