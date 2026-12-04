// lib/domain/entities/user_entity.dart
import 'package:equatable/equatable.dart';

class UserEntity extends Equatable {
  final String id;
  final String name;
  final String nationalId;
  final String phone;
  final double monthlyIncome;
  final double monthlyBudget;
  final String city;
  final String email; // 1. حولناها من var لـ final String ✨

  const UserEntity({
    required this.id,
    required this.name,
    required this.nationalId,
    required this.phone,
    required this.monthlyIncome,
    required this.monthlyBudget,
    required this.city,
    required this.email, // 2. أضفناها للمشيّد ✨
  });

  // 3. إضافة الـ props عشان يختفي إيرور الـ Equatable ✨
  @override
  List<Object?> get props => [
        id, 
        name, 
        nationalId, 
        phone, 
        monthlyIncome, 
        monthlyBudget, 
        city, 
        email,
      ];
}