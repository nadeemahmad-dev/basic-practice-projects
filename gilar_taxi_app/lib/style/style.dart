import 'package:flutter/material.dart';

/// ---------- COLORS ----------
class AppColors {
  static const Color primaryBlack = Colors.black;
  static const Color primaryWhite = Colors.white;
  static const Color accentRed = Color(0xFFFF3B30);
  static const Color textGrey = Color(0xFF7A7A7A);
  static const Color buttonBlack = Color(0xFF1C1C1C);
}

/// ---------- TEXT STYLES ----------
class AppTextStyles {
  static const TextStyle Title = TextStyle(
    fontFamily: 'Poppins',
    fontSize: 18,
    fontWeight: FontWeight.bold,
    color: AppColors.primaryBlack,
    letterSpacing: 1.2,
  );

  static const TextStyle onboardingTitle = TextStyle(
    fontFamily: 'Poppins',
    fontSize: 21,
    letterSpacing: 5,
    fontWeight: FontWeight.w600,
    color: AppColors.primaryBlack,
  );

  static const TextStyle description = TextStyle(
    fontFamily: 'Poppins',
    fontSize: 14,
    fontWeight: FontWeight.normal,
    color: Color(0xff2F2E41),
    height: 1.5,
  );
  static const TextStyle subtitle = TextStyle(
    fontFamily: 'Poppins',
    fontSize: 14,
    fontWeight: FontWeight.bold,
    color: AppColors.primaryBlack,
    height: 1.5,
  );

  static const TextStyle redHighlight = TextStyle(
    fontFamily: 'Poppins',
    fontSize: 14,
    fontWeight: FontWeight.bold,
    color: AppColors.accentRed,
  );

  static const TextStyle buttonText = TextStyle(
    fontFamily: 'Poppins',
    fontSize: 16,
    fontWeight: FontWeight.w500,
    color: AppColors.primaryWhite,
  );
}

/// ---------- BUTTON STYLE ----------
class AppButtonStyles {
  static ButtonStyle primaryButton = ElevatedButton.styleFrom(
    backgroundColor: AppColors.buttonBlack,
    padding: const EdgeInsets.symmetric(vertical: 14),
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(8),
    ),
    elevation: 0,
  );
}
