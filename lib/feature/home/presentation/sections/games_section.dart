import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:portfolio/core/utilities/design_utility.dart';
import '../../../../core/provider/theme_provider.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/text_theme.dart';

class GamesSection extends ConsumerStatefulWidget {
  const GamesSection({required this.sectionKey,super.key});
  final GlobalKey sectionKey;

  @override
  ConsumerState<GamesSection> createState() => _GamesSectionState();
}

class _GamesSectionState extends ConsumerState<GamesSection> {
  @override
  Widget build(BuildContext context) {
    final themeMode = ref.watch(themeProvider);
    final isDark = themeMode == ThemeMode.dark;
    return Container(
      key: widget.sectionKey,
      padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 80),
      child: Column(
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
                  'Fun & Play',
                  style:appTextTheme.headlineLarge?.copyWith(fontSize: 40,  color: isDark
                      ? AppColors.textPrimaryDark
                      : AppColors.textPrimaryLight)
              ),
            ],
          ),
          verticalSpaceLarge,
          const Text("Epic gaming adventures arriving soon. ⚡"),
        ],
      ),
    );
  }
}
