import 'package:flutter/material.dart';

import '../constants/app_colors.dart';

/// App-wide theme. Build the [MaterialApp] from [AppTheme.light].
class AppTheme {
  AppTheme._();

  static ThemeData get light => ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: AppColors.facebookBlue),
        scaffoldBackgroundColor: AppColors.scaffoldBackground,
      );
}
