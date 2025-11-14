import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:portfolio/core/provider/theme_provider.dart';
import 'package:portfolio/core/theme/text_theme.dart';
import 'package:portfolio/core/utilities/design_utility.dart';
import 'package:portfolio/feature/home/presentation/widgets/navigation_bar.dart';
import 'package:portfolio/feature/home/presentation/widgets/theme_toggle_button.dart';
import 'package:portfolio/feature/home/presentation/sections/hero_section.dart';
import 'package:portfolio/feature/home/presentation/sections/about_section.dart';
import 'package:portfolio/feature/home/presentation/sections/experience_section.dart';
import 'package:portfolio/feature/home/presentation/sections/projects_section.dart';
import 'package:portfolio/feature/home/presentation/sections/contact_section.dart';

import '../sections/games_section.dart';

class HomePage extends ConsumerStatefulWidget {
  const HomePage({super.key});

  @override
  ConsumerState<HomePage> createState() => _HomePageState();
}

class _HomePageState extends ConsumerState<HomePage>
    with TickerProviderStateMixin {
  late ScrollController _scrollController;
  late AnimationController _fadeController;
  late Animation<double> _fadeAnimation;
  
  // Global keys for navigation
  final GlobalKey _aboutKey = GlobalKey();
  final GlobalKey _experienceKey = GlobalKey();
  final GlobalKey _projectsKey = GlobalKey();
  final GlobalKey _contactKey = GlobalKey();
  final GlobalKey _gameKey = GlobalKey();

  @override
  void initState() {
    super.initState();
    _scrollController = ScrollController();
    _fadeController = AnimationController(
      duration: const Duration(milliseconds: 1000),
      vsync: this,
    );

    _fadeAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _fadeController,
      curve: Curves.easeInOut,
    ));

    _fadeController.forward();
  }

  @override
  void dispose() {
    _scrollController.dispose();
    _fadeController.dispose();
    super.dispose();
  }

  void _scrollToSection(GlobalKey key) {
    final context = key.currentContext;
    if (context != null) {
      Scrollable.ensureVisible(
        context,
        duration: const Duration(milliseconds: 1200),
        curve: Curves.easeInOutCubic,
        alignment: 0.0,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final themeMode = ref.watch(themeProvider);
    final isDark = themeMode == ThemeMode.dark;

    return Scaffold(
      body: SafeArea(
        child: Container(
          decoration:   BoxDecoration(
            gradient:isDark ? const LinearGradient(colors: [Color(0xff1A0F0A),Color(0xff5B2A18)],begin: Alignment.center,end: Alignment.bottomRight)
          :  const LinearGradient(
              colors: [Color(0xffFDF8F1), Color(0xffE9D6B4)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        )
      ),
          child: Column(
            children: [
              CustomNavigationBar(
                onNavItemPressed: _scrollToSection,
                aboutKey: _aboutKey,
                experienceKey: _experienceKey,
                projectsKey: _projectsKey,
                contactKey: _contactKey,
                child: const ThemeToggleButton(),
              ),
              Expanded(
                child: SingleChildScrollView(
                  controller: _scrollController,
                  child: Column(
                    children: [
                      HeroSection(fadeAnimation: _fadeAnimation),
                      AboutSection(sectionKey: _aboutKey),
                      ExperienceSection(sectionKey: _experienceKey),
                      ProjectsSection(sectionKey: _projectsKey),
                      GamesSection(sectionKey: _gameKey),
                      // EducationSection(sectionKey: _educationKey),
                      ContactSection(sectionKey: _contactKey),
                      // Footer
                      Text(
                        """Crafted for the best experience ✨\n© 2025 Manoj Singh. All rights reserved.
                      """,
                        style: appTextTheme.titleMedium?.copyWith(color:isDark ? Colors.white : Colors.black),
                        textAlign: TextAlign.center,
                      ),
                      verticalSpaceMedium,
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
} 