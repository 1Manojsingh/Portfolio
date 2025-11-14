import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_staggered_animations/flutter_staggered_animations.dart';
import 'package:portfolio/core/theme/app_colors.dart';
import 'package:portfolio/core/provider/theme_provider.dart';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_staggered_animations/flutter_staggered_animations.dart';
import 'package:portfolio/core/theme/app_colors.dart';
import 'package:portfolio/core/provider/theme_provider.dart';
import 'package:portfolio/core/theme/text_theme.dart';
import 'package:portfolio/core/utilities/design_utility.dart';

class ExperienceSection extends ConsumerWidget {
  final GlobalKey sectionKey;

  const ExperienceSection({super.key, required this.sectionKey});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final themeMode = ref.watch(themeProvider);
    final isDark = themeMode == ThemeMode.dark;

    final List<Map<String, dynamic>> experiences = [
      {
        "company": "Dev-Story/Flutternest",
        "position": "Software Developer",
        "duration": "May 2023 - Current",
        "location": "Chandigarh, India",
        "points": [
          "Built scalable Flutter apps using MVVM and clean architecture.",
          "Deployed apps on Play Store & App Store.",
          "Developed admin web panels and maintained technical documentation.",
          "Used Git and GitHub for version control and collaborative workflow.",
        ],
      },
      {
        "company": "Cognizant",
        "position": "Programmer Analyst Trainee",
        "duration": "June 2022 - Dec 2022",
        "location": "Pune, India",
        "points": [
          "Developed Salesforce apps and automated workflows.",
          "Optimized SQL and NoSQL databases for performance.",
        ],
      },
    ];

    return Container(
      key: sectionKey,
      padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 80),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Section header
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
                'Experience',
                style:appTextTheme.headlineLarge?.copyWith(fontSize: 40,  color: isDark
                    ? AppColors.textPrimaryDark
                    : AppColors.textPrimaryLight)
              ),
            ],
          ),
          verticalSpaceMedium,
          Text(
            'Explore My Journey',
            style: appTextTheme.titleMedium?.copyWith(color: isDark
            ? AppColors.textPrimaryDark
                : AppColors.textPrimaryLight)
            ),
          verticalSpaceRegular,
          Column(
            children: experiences.asMap().entries.map((entry) {
              int index = entry.key;
              var exp = entry.value;

              return AnimationConfiguration.staggeredList(
                position: index,
                duration: const Duration(milliseconds: 600),
                child: SlideAnimation(
                  horizontalOffset: 50,
                  child: FadeInAnimation(
                    child: Container(
                      margin: const EdgeInsets.only(bottom: 50),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // Timeline dots + line
                          Column(
                            children: [
                              Container(
                                width: 16,
                                height: 16,
                                decoration: const BoxDecoration(
                                  color: AppColors.primary,
                                  shape: BoxShape.circle,
                                ),
                              ),
                              if (index != experiences.length - 1)
                                Container(
                                  width: 4,
                                  height: 80,
                                  color: AppColors.primary.withOpacity(0.3),
                                ),
                            ],
                          ),
                          const SizedBox(width: 24),

                          // Content
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  exp["company"] as String,
                                  style: TextStyle(
                                    fontSize: 20,
                                    fontWeight: FontWeight.bold,
                                    color: isDark
                                        ? AppColors.textPrimaryDark
                                        : AppColors.textPrimaryLight,
                                  ),
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  "${exp["position"]} • ${exp["duration"]}",
                                  style: TextStyle(
                                    fontSize: 14,
                                    color: isDark
                                        ? AppColors.textSecondaryDark
                                        : AppColors.textSecondaryLight,
                                    fontStyle: FontStyle.italic,
                                  ),
                                ),
                                const SizedBox(height: 12),
                                Text(
                                  exp["location"] as String,
                                  style: TextStyle(
                                    fontSize: 14,
                                    color: isDark
                                        ? AppColors.textSecondaryDark
                                        : AppColors.textSecondaryLight,
                                  ),
                                ),
                                const SizedBox(height: 12),

                                // Points / bullets
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: (exp["points"] as List<String>)
                                      .map((point) => Padding(
                                    padding:
                                    const EdgeInsets.only(bottom: 6),
                                    child: Row(
                                      crossAxisAlignment:
                                      CrossAxisAlignment.start,
                                      children: [
                                        Container(
                                          margin: const EdgeInsets.only(
                                              top: 6, right: 12),
                                          width: 6,
                                          height: 6,
                                          decoration: const BoxDecoration(
                                            color: AppColors.primary,
                                            shape: BoxShape.circle,
                                          ),
                                        ),
                                        Expanded(
                                          child: Text(
                                            point,
                                            style: TextStyle(
                                              fontSize: 15,
                                              color: isDark
                                                  ? AppColors
                                                  .textSecondaryDark
                                                  : AppColors
                                                  .textSecondaryLight,
                                              height: 1.5,
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ))
                                      .toList(),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              );
            }).toList(),
          ),
        ],
      ),
    );
  }
}
