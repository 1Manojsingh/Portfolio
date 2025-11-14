import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:portfolio/core/provider/theme_provider.dart';
import 'package:portfolio/core/theme/app_colors.dart';

class ThemeToggleButton extends ConsumerWidget {
  const ThemeToggleButton({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final themeMode = ref.watch(themeProvider);
    final isDark = themeMode == ThemeMode.dark;
    
    return Container(
      decoration: BoxDecoration(
        color: isDark ? AppColors.cardBackgroundDark : AppColors.cardBackgroundLight,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: isDark ? AppColors.mediumGray : AppColors.lightGray,
          width: 1,
        ),
      ),
      child: IconButton(
        onPressed: () {
          ref.read(themeProvider.notifier).toggleTheme();
        },
        icon: Icon(
          isDark ? Icons.light_mode : Icons.dark_mode,
          color: isDark ? AppColors.textPrimaryDark : AppColors.textPrimaryLight,
          size: 20,
        ),
        style: IconButton.styleFrom(
          padding: const EdgeInsets.all(8),
          minimumSize: const Size(40, 40),
        ),
      ),
    );
  }
} 