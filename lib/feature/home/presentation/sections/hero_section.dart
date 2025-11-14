import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:animated_text_kit/animated_text_kit.dart';
import 'package:portfolio/core/theme/app_colors.dart';
import 'package:portfolio/core/provider/theme_provider.dart';
import 'package:portfolio/core/theme/text_theme.dart';
import 'package:portfolio/core/utilities/design_utility.dart';
import '../../../../core/constants/paths.dart';

class HeroSection extends ConsumerWidget {
  final Animation<double> fadeAnimation;

  const HeroSection({super.key, required this.fadeAnimation});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final themeMode = ref.watch(themeProvider);
    final isDark = themeMode == ThemeMode.dark;

    return FadeTransition(
      opacity: fadeAnimation,
      child: SlideTransition(
        position: Tween<Offset>(
          begin: const Offset(0,0.9),
          end: Offset.zero,
        ).animate(CurvedAnimation(
          parent: fadeAnimation,
          curve: Curves.easeOut,
        )),
        child: AnimatedSwitcher(
          duration: const Duration(milliseconds: 800),
          switchInCurve: Curves.easeInOut,
          switchOutCurve: Curves.easeInOut,
          child: Container(
            key: ValueKey(isDark),
            height: MediaQuery.of(context).size.height,
            width: double.infinity,
            decoration: BoxDecoration(
              image: DecorationImage(
                image: AssetImage(
                  isDark ? AppPaths.headerImgDark : AppPaths.headerImgLight,
                ),
                fit: BoxFit.cover,
              ),
            ),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 800),
              curve: Curves.easeInOut,
              color: isDark
                  ? Colors.black.withOpacity(0.3)
                  : Colors.white.withOpacity(0.3),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  verticalSpaceMedium,
                  AnimatedDefaultTextStyle(
                    duration: const Duration(milliseconds: 500),
                    style: appTextTheme.headlineLarge!.copyWith(
                      fontSize: 48,
                      fontWeight: FontWeight.bold,
                      color: isDark ? Colors.white : Colors.black,
                      shadows: [
                        Shadow(
                          color: Colors.black.withOpacity(0.2),
                          blurRadius: 10,
                          offset: const Offset(2, 2),
                        )
                      ],
                    ),
                    child: const Text('Hello'),
                  ),
                  verticalSpaceSmall,
                  AnimatedTextKit(
                    repeatForever: true,
                    pause: const Duration(seconds: 2),
                    animatedTexts: [
                      TypewriterAnimatedText(
                        '— I’m Manoj Singh, a Software Developer 💻',
                        textAlign: TextAlign.center,
                        textStyle: appTextTheme.headlineSmall?.copyWith(
                          fontSize: 22,
                          fontWeight: FontWeight.w500,
                          color: isDark
                              ? AppColors.textSecondaryLight
                              : AppColors.textSecondaryDark,
                        ),
                        speed: const Duration(milliseconds: 80),
                      ),
                      TypewriterAnimatedText(
                        '— I build beautiful mobile & web apps 🚀',
                        textAlign: TextAlign.center,
                        textStyle: appTextTheme.headlineSmall?.copyWith(
                          fontSize: 22,
                          fontWeight: FontWeight.w500,
                          color: isDark
                              ? AppColors.textSecondaryLight
                              : AppColors.textSecondaryDark,
                        ),
                        speed: const Duration(milliseconds: 80),
                      ),
                      TypewriterAnimatedText(
                        '— Flutter | Firebase | Supabase | Cross-Platform App ✨',
                        textAlign: TextAlign.center,
                        textStyle: appTextTheme.headlineSmall?.copyWith(
                          fontSize: 22,
                          fontWeight: FontWeight.w500,
                          color: isDark
                              ? AppColors.textSecondaryLight
                              : AppColors.textSecondaryDark,
                        ),
                        speed: const Duration(milliseconds: 80),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
