// lib/core/constants/app_colors.dart
import 'package:flutter/material.dart';

class AppColors {
  AppColors._();
  
  static const Gradient goldGradient = LinearGradient(
  colors: [Color(0xFFB8860B), Color(0xFFFFD700)],
  begin: Alignment.topLeft,
  end: Alignment.bottomRight,
  );
  // ── ألوان العلامة التجارية (Brand) ─────────────────────────
  static const Color primary = Color(0xFF0A4D6B);      
  static const Color primaryLight = Color(0xFF1A6B8A);
  static const Color primaryDark = Color(0xFF063447);
  static const Color primarySurface = Color(0xFFE8F4F8);

  static const Color secondary = Color(0xFF00897B);     
  static const Color accent = Color(0xFFB8860B);        
  static const Color accentSurface = Color(0xFFFFF8DC);

  // ── الألوان المعنوية (Semantic) ──────────────────────────
  // داخل ملف app_colors.dart - سطر 23 تقريباً
// اللون الجديد يطابق أخضر اللوجو الفاقع والحيوي ✨
  static const Color success = Color(0xFF68B92E);       
  static const Color warning = Color(0xFFE65100);       
  static const Color error = Color(0xFFC62828);         
  static const Color info = Color(0xFF0277BD);          

  // ── الألوان المحايدة (Neutral) ───────────────────────────
  static const Color background = Color(0xFFF5F7FA);    
  static const Color surface = Color(0xFFFFFFFF);       
  static const Color divider = Color(0xFFE0E4E8);       
  static const Color surfaceVariant = Color(0xFFF0F2F5); 

  static const Color textPrimary = Color(0xFF1A1F2E);   
  static const Color textSecondary = Color(0xFF5A6475); 
  static const Color textTertiary = Color(0xFF9AA3B0);  

  // ── ألوان التصنيفات (Category Colors) ──────────────────────
  // هذه الألوان كانت Null وهي سبب الإيرور
  static const Color categoryFood = Color(0xFFFF9800);          // برتقالي
  static const Color categoryTransport = Color(0xFF2196F3);     // أزرق
  static const Color categoryHealth = Color(0xFFE91E63);        // وردي
  static const Color categoryEducation = Color(0xFF9C27B0);     // بنفسجي
  static const Color categoryShopping = Color(0xFF00BCD4);      // سماوي
  static const Color categoryHousing = Color(0xFF795548);       // بني
  static const Color categoryEntertainment = Color(0xFFCDDC39); // ليموني
  static const Color categoryOther = Color(0xFF607D8B);         // رمادي

  // ── تدرجات لونية (Gradients) ─────────────────────────────
  static const LinearGradient primaryGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [primaryLight, primaryDark],

    
  );

  static const LinearGradient cardGradient = LinearGradient(
    begin: Alignment.topRight,
    end: Alignment.bottomLeft,
    colors: [primary, primaryLight],
  );
}