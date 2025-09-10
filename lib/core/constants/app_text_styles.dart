import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'app_colors.dart';

class AppTextStyles {
  static final title24Bold = GoogleFonts.inter(
    fontSize: 24,
    height: 1.2,
    fontWeight: FontWeight.w700,
    color: AppColors.textPrimary,
  );

  static final body14 = GoogleFonts.inter(
    fontSize: 14,
    height: 1.5,
    color: AppColors.textSecondary,
  );
}