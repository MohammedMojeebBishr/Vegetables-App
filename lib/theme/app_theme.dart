import 'package:flutter/material.dart';

class AppColors {
  static const Color primary = Color(0xFF1ABC9C); // Modern vibrant green (tealish)
  static const Color primaryLight = Color(0xFFE8F8F5);
  static const Color primaryDark = Color(0xFF117864);
  static const Color accent = Color(0xFF2ECC71);
  
  static const Color background = Color(0xFFF4F7F6);
  static const Color cardBackground = Colors.white;
  
  static const Color textPrimary = Color(0xFF2C3E50);
  static const Color textSecondary = Color(0xFF7F8C8D);
  static const Color textLight = Color(0xFFBDC3C7);
  
  static const Color border = Color(0xFFE0E6ED);
  static const Color divider = Color(0xFFECF0F1);
  
  static const Color badgeRed = Color(0xFFE74C3C);
  static const Color ratingOrange = Color(0xFFF39C12);
  static const Color priceGreen = Color(0xFF27AE60);
  
  static const Color inputBackground = Color(0xFFFFFFFF);
  
  // Gradients
  static const LinearGradient premiumGradient = LinearGradient(
    colors: [Color(0xFF1ABC9C), Color(0xFF2ECC71)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
}

class AppStyles {
  static BoxDecoration cardDecoration = BoxDecoration(
    color: AppColors.cardBackground,
    borderRadius: BorderRadius.circular(20),
    boxShadow: [
      BoxShadow(
        color: const Color(0xFF7F8C8D).withValues(alpha: 0.1),
        blurRadius: 20,
        offset: const Offset(0, 8),
      ),
    ],
  );

  static BoxDecoration inputDecoration = BoxDecoration(
    color: AppColors.inputBackground,
    borderRadius: BorderRadius.circular(16),
    border: Border.all(color: AppColors.border),
    boxShadow: [
      BoxShadow(
        color: const Color(0xFF7F8C8D).withValues(alpha: 0.05),
        blurRadius: 10,
        offset: const Offset(0, 4),
      ),
    ],
  );

  static BoxDecoration glassDecoration = BoxDecoration(
    color: Colors.white.withValues(alpha: 0.8),
    borderRadius: BorderRadius.circular(20),
    boxShadow: [
      BoxShadow(
        color: Colors.black.withValues(alpha: 0.05),
        blurRadius: 20,
        offset: const Offset(0, 10),
      ),
    ],
  );
}
