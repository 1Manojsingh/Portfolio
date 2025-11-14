import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:portfolio/core/theme/text_theme.dart';
import 'package:portfolio/core/utilities/design_utility.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:portfolio/core/theme/app_colors.dart';
import 'package:portfolio/core/provider/theme_provider.dart';

class CustomNavigationBar extends ConsumerWidget {
  final Function(GlobalKey) onNavItemPressed;
  final GlobalKey aboutKey;
  final GlobalKey experienceKey;
  final GlobalKey projectsKey;
  final GlobalKey contactKey;
  final Widget child;
  
  const CustomNavigationBar({
    super.key,
    required this.onNavItemPressed,
    required this.aboutKey,
    required this.experienceKey,
    required this.projectsKey,
    required this.contactKey,
    required this.child,
  });

  void _launchUrl(String url) async {
    final uri = Uri.parse(url);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    }
  }

  Widget _buildNavButton(String label, GlobalKey key, bool isDark) {
    return TextButton(
      onPressed: () => onNavItemPressed(key),
      child: Text(
        label,
        style: TextStyle(
          color: isDark ? AppColors.textPrimaryDark : AppColors.textPrimaryLight,
          fontSize: 16,
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final themeMode = ref.watch(themeProvider);
    final isDark = themeMode == ThemeMode.dark;
    
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 20),
      decoration: BoxDecoration(
        color: isDark ? AppColors.cardBackgroundDark : AppColors.cardBackgroundLight,
        boxShadow: [
          BoxShadow(
            color: isDark ? AppColors.shadowDark : AppColors.shadowLight,
            spreadRadius: 1,
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        children: [
          // Logo
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: AppColors.primary,
              borderRadius: BorderRadius.circular(8),
            ),
            child: const Icon(
              Icons.star,
              color: Colors.white,
              size: 20,
            ),
          ),
          const SizedBox(width: 40),
          
          // Navigation Links
          Expanded(
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                _buildNavButton('About', aboutKey, isDark),
                horizontalSpaceSemiLarge,
                _buildNavButton('Experience', experienceKey, isDark),
                horizontalSpaceSemiLarge,
                _buildNavButton('Projects', projectsKey, isDark),
                horizontalSpaceSemiLarge,
                _buildNavButton('Games', projectsKey, isDark),
                horizontalSpaceSemiLarge,
                _buildNavButton('Contact', contactKey, isDark),
              ],
            ),
          ),
          
          // Theme Toggle Button
          child,
          
          const SizedBox(width: 20),
          
          // Book A Call Button
          ElevatedButton.icon(
            onPressed: () => _launchUrl('tel:+919815873961'),
            icon: const Icon(Icons.call),
            label:    Text(' Contact',style: appTextTheme.bodyMedium?.copyWith( color: Colors.white),),
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.primary,
              foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(25),
              ),
            ),
          ),
        ],
      ),
    );
  }
} 