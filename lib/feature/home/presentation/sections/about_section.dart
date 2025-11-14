import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_staggered_animations/flutter_staggered_animations.dart';
import 'package:portfolio/core/constants/paths.dart';
import 'package:portfolio/core/theme/app_colors.dart';
import 'package:portfolio/core/provider/theme_provider.dart';
import 'package:portfolio/core/theme/text_theme.dart';
import 'package:portfolio/core/utilities/design_utility.dart';

class AboutSection extends ConsumerWidget {
  final GlobalKey sectionKey;

  const AboutSection({super.key, required this.sectionKey});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final themeMode = ref.watch(themeProvider);
    final isDark = themeMode == ThemeMode.dark;

    final textColor =
        isDark ? AppColors.textPrimaryDark : AppColors.textPrimaryLight;

    final techStack = [
      "Flutter",
      "Firebase",
      "Supabase",
      "REST APIs",
      "Git"
    ];

    return Container(
      key: sectionKey,
      padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 80),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            child: AnimatedSwitcher(
              duration: const Duration(milliseconds: 600),
              transitionBuilder: (child, animation) {
                final rotateAnim = Tween(begin: 1.0, end: 0.0).animate(animation);
                return AnimatedBuilder(
                  animation: rotateAnim,
                  child: child,
                  builder: (context, child) {
                    final angle = rotateAnim.value * 3.1416;
                    return Transform(
                      transform: Matrix4.rotationY(angle),
                      alignment: Alignment.center,
                      child: child,
                    );
                  },
                );
              },
              child: Container(
                key: ValueKey(isDark),
                height: MediaQuery.of(context).size.height * 0.5,
                width: MediaQuery.of(context).size.width * 0.2,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(8),
                  image: const DecorationImage(
                    image: AssetImage(AppPaths.myPhoto),
                    fit: BoxFit.cover,
                  ),
                  boxShadow: [
                    BoxShadow(
                      blurRadius: 12,
                      spreadRadius: 1,
                      color: isDark ? Colors.white.withOpacity(0.6) : Colors.black.withOpacity(0.5) ,
                    )
                  ],
                ),
              ),
            ),
          ),
          horizontalSpaceMedium,
          Expanded(
            child: AnimationLimiter(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: AnimationConfiguration.toStaggeredList(
                  duration: const Duration(milliseconds: 600),
                  childAnimationBuilder: (widget) => SlideAnimation(
                    horizontalOffset: 40,
                    child: FadeInAnimation(child: widget),
                  ),
                  children: [
                    _sectionHeader("About Me", textColor),
                    verticalSpaceMedium,
                    Text(
                      "I’m a passionate Flutter Developer from India 🇮🇳.\n"
                      "I build beautiful, modern, and scalable mobile apps.\n"
                      "I love turning ideas into real products that users enjoy.",
                      style: TextStyle(
                        fontSize: 18,
                        height: 1.6,
                        color: isDark
                            ? AppColors.textSecondaryDark
                            : AppColors.textSecondaryLight,
                      ),
                    ),
                    verticalSpaceMedium,
                    Row(
                      children: [
                        _statBox("3", "Apps Published", isDark),
                        const SizedBox(width: 20),
                        _statBox("2+", "Years Exp", isDark),
                      ],
                    ),
                    verticalSpaceMedium,
                    Text(
                      "Tools & Skills:",
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: textColor,
                      ),
                    ),
                    verticalSpaceRegular,
                    Wrap(
                      spacing: 10,
                      runSpacing: 10,
                      children: techStack
                          .map((tech) => _buildTechChip(tech, isDark))
                          .toList(),
                    )
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _sectionHeader(String text, Color color) {
    final textStyle = appTextTheme.headlineLarge?.copyWith(fontSize: 40,color: color);

    // Calculate text width
    final textPainter = TextPainter(
      text: TextSpan(text: text, style: textStyle),
      maxLines: 1,
      textDirection: TextDirection.ltr,
    )..layout();

    final textWidth = textPainter.width;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(text, style: textStyle),
        const SizedBox(height: 8),
        TweenAnimationBuilder<double>(
          duration: const Duration(milliseconds: 600),
          tween: Tween(begin: 0, end: textWidth),
          curve: Curves.easeOutBack,
          builder: (context, value, _) {
            return Container(
              width: value,
              height: 5,
              decoration: BoxDecoration(
                color: AppColors.primary,
                borderRadius: BorderRadius.circular(6),
              ),
            );
          },
        ),
      ],
    );
  }

  Widget _statBox(String number, String label, bool isDark) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 18),
      decoration: BoxDecoration(
        color: isDark ? const Color(0xff231712) : Colors.white,
        borderRadius: BorderRadius.circular(8),
        boxShadow: [
          BoxShadow(
            blurRadius: 12,
            spreadRadius: 1,
            color: isDark ? Colors.white.withOpacity(0.1) : Colors.black.withOpacity(0.5) ,
          )
        ],
      ),
      child: Column(
        children: [
          Text(number,
              style: const TextStyle(
                  fontSize: 32,
                  fontWeight: FontWeight.bold,
                  color: Color(0xffE3B565))),
          Text(label, style: const TextStyle(fontSize: 14)),
        ],
      ),
    );
  }

  Widget _buildTechChip(String text, bool isDark) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 400),
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
      decoration: BoxDecoration(
        color: isDark ? Colors.white.withOpacity(0.08) : Colors.black12,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Text(
        text,
        style: TextStyle(
          fontSize: 14,
          color: isDark ? Colors.white : Colors.black87,
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }
}
