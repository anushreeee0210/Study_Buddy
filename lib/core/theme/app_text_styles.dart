import 'package:flutter/material.dart';

import 'app_colors.dart';

class AppTextStyles {
  static const title = TextStyle(
      fontSize: 28, fontWeight: FontWeight.w700, color: AppColors.text);
  static const heading = TextStyle(
      fontSize: 22, fontWeight: FontWeight.w700, color: AppColors.text);
  static const body = TextStyle(
      fontSize: 15, height: 1.5, color: AppColors.muted);
  static const label = TextStyle(
      fontSize: 14, fontWeight: FontWeight.w600, color: AppColors.text);
}
