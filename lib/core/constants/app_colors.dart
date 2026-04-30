import 'package:flutter/material.dart';

class AppColors {
  // الأزرق الملكي الأساسي
  static const Color primaryColor = Color(0xFF002366);
  
  // تدرج الخلفية الفخم
  static const Color gradientStart = Color(0xFFFFFFFF); // أبيض
  static const Color gradientEnd = Color(0xFFE0EAFC); // أزرق سماوي ناعم جداً

  // ألوان كارت الزجاج (Glassmorphism)
  static const Color glassColor = Color(0x1AFFFFFF); // أبيض شفاف جداً
  static const Color glassBorder = Color(0x33FFFFFF); // تحديد شفاف

  // النصوص
  static const Color textColor = Color(0xFF001A4D); // كحلي غامق جداً
  static const Color subtitleColor = Color(0xFF5C6B8F);

  // المؤشرات والأزرار
  static const Color indicatorActive = primaryColor;
  static const Color indicatorInactive = Color(0xFFB0BEC5);
}