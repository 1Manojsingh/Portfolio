import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_staggered_animations/flutter_staggered_animations.dart';
import 'package:portfolio/core/theme/text_theme.dart';
import 'package:portfolio/core/utilities/design_utility.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:portfolio/core/theme/app_colors.dart';
import 'package:portfolio/core/provider/theme_provider.dart';

class ContactSection extends ConsumerWidget {
  final GlobalKey sectionKey;

  const ContactSection({super.key, required this.sectionKey});

  void _launchUrl(String url) async {
    final uri = Uri.parse(url);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    }
  }

  Widget commonSocialButton(
      String label, String url, IconData icon, bool isDark) {
    return InkWell(
      onTap: () => _launchUrl(url),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: AppColors.primary.withOpacity(0.1),
              borderRadius: BorderRadius.circular(4),
            ),
            child: Icon(
              icon,
              color: AppColors.primary,
            ),
          ),
          horizontalSpaceSmall,
          Text(
            label,
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: isDark
                  ? AppColors.textPrimaryDark
                  : AppColors.textPrimaryLight,
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final themeMode = ref.watch(themeProvider);
    final isDark = themeMode == ThemeMode.dark;

    return Container(
      key: sectionKey,
      padding: const EdgeInsets.symmetric(horizontal: 40.0, vertical: 80.0),
      child: AnimationLimiter(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: AnimationConfiguration.toStaggeredList(
            duration: const Duration(milliseconds: 700),
            childAnimationBuilder: (widget) => SlideAnimation(
              verticalOffset: 50,
              child: FadeInAnimation(child: widget),
            ),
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
                    'Contact',
                    style: appTextTheme.headlineLarge?.copyWith(
                      fontSize: 40,
                      color: isDark
                          ? AppColors.textPrimaryDark
                          : AppColors.textPrimaryLight,
                    ),
                  ),
                ],
              ),
              verticalSpaceMedium,
              Text(
                'Get In Touch',
                style: appTextTheme.titleMedium?.copyWith(
                  color: isDark
                      ? AppColors.textPrimaryDark
                      : AppColors.textPrimaryLight,
                ),
              ),
              verticalSpaceRegular,
              Text(
                """Got an idea but need help turning it into a real app?
I love working with individuals, startups, and teams to build smart, beautiful products.
I focus on great design, smooth performance, and clear communication.
Feel free to reach out anytime. I’m always happy to connect!""",
                style: TextStyle(
                  fontSize: 18,
                  height: 1.6,
                  color: isDark
                      ? AppColors.textSecondaryDark
                      : AppColors.textSecondaryLight,
                ),
              ),
              verticalSpaceRegular,
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  HoverAnimatedButton(
                    child: commonSocialButton(
                      'Email',
                      'mailto:manojsingh191099@gmail.com',
                      Icons.email,
                      isDark,
                    ),
                  ),
                  HoverAnimatedButton(
                    child: commonSocialButton(
                      'LinkedIn',
                      'https://linkedin.com/in/manoj-singh-5ab816195',
                      Icons.link,
                      isDark,
                    ),
                  ),
                  HoverAnimatedButton(
                    child: commonSocialButton(
                      'GitHub',
                      'https://github.com/1Manojsingh',
                      Icons.code,
                      isDark,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}


class HoverAnimatedButton extends StatefulWidget {
  final Widget child;
  const HoverAnimatedButton({super.key, required this.child});

  @override
  State<HoverAnimatedButton> createState() => _HoverAnimatedButtonState();
}

class _HoverAnimatedButtonState extends State<HoverAnimatedButton> {
  bool isHovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => isHovered = true),
      onExit: (_) => setState(() => isHovered = false),
      child: AnimatedScale(
        scale: isHovered ? 1.1 : 1,
        duration: const Duration(milliseconds: 200),
        child: widget.child,
      ),
    );
  }
}
