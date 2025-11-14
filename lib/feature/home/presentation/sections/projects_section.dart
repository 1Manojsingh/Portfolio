import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_staggered_animations/flutter_staggered_animations.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:shimmer/shimmer.dart';
import 'package:portfolio/core/theme/app_colors.dart';
import 'package:portfolio/core/provider/theme_provider.dart';

import '../../../../core/theme/text_theme.dart';
import '../../../../core/utilities/design_utility.dart';

class ProjectsSection extends ConsumerWidget {
  final GlobalKey sectionKey;
  
  const ProjectsSection({super.key, required this.sectionKey});


  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final themeMode = ref.watch(themeProvider);
    final isDark = themeMode == ThemeMode.dark;

    return Container(
      key: sectionKey,
      padding: const EdgeInsets.symmetric(horizontal: 40.0, vertical: 80.0),
      child: AnimationConfiguration.staggeredList(
        position: 0,
        duration: const Duration(milliseconds: 800),
        child: SlideAnimation(
          verticalOffset: 50.0,
          child: FadeInAnimation(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Container(
                      width: 12,
                      height: 12,
                      decoration: const BoxDecoration(
                        color: AppColors.primary,
                        shape: BoxShape.circle,
                      ),
                    ),
                    horizontalSpaceRegular,
                    Text(
                        'Latest Works',
                        style:appTextTheme.headlineLarge?.copyWith(fontSize: 40,  color: isDark
                            ? AppColors.textPrimaryDark
                            : AppColors.textPrimaryLight)
                    ),
                  ],
                ),
                verticalSpaceRegular,


              ],
            ),
          ),
        ),
      ),
    );
  }
} 