import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'screens/courses_screen.dart';
import 'screens/exams_screen.dart';
import 'screens/home_screen.dart';
import 'screens/profile_screen.dart';
import 'services/app_controller.dart';
import 'theme/app_theme.dart';
import 'widgets/liquid_glass.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      statusBarIconBrightness: Brightness.light,
      systemNavigationBarColor: Colors.transparent,
      systemNavigationBarIconBrightness: Brightness.light,
    ),
  );
  runApp(const ComputerCourseApp());
}

class ComputerCourseApp extends StatefulWidget {
  const ComputerCourseApp({super.key});

  @override
  State<ComputerCourseApp> createState() => _ComputerCourseAppState();
}

class _ComputerCourseAppState extends State<ComputerCourseApp> {
  final AppController _controller = AppController();

  @override
  void initState() {
    super.initState();
    _controller.init();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, _) {
        final tab = _controller.selectedTab;
        final pages = [
          HomeScreen(key: const ValueKey('tab_home'), controller: _controller),
          CoursesScreen(
            key: const ValueKey('tab_courses'),
            controller: _controller,
          ),
          ExamsScreen(
            key: const ValueKey('tab_exams'),
            controller: _controller,
          ),
          ProfileScreen(
            key: const ValueKey('tab_profile'),
            controller: _controller,
          ),
        ];

        return MaterialApp(
          debugShowCheckedModeBanner: false,
          title: 'Computer Course',
          theme: buildAppTheme(),
          home: LiquidAmbientBackground(
            child: !_controller.loaded
                ? Scaffold(
                    backgroundColor: Colors.transparent,
                    body: Center(
                      child: LiquidGlassCard(
                        radius: 28,
                        goldHighlight: true,
                        padding: const EdgeInsets.symmetric(
                          horizontal: 28,
                          vertical: 24,
                        ),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Container(
                              width: 56,
                              height: 56,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(18),
                                gradient: const LinearGradient(
                                  colors: [
                                    AppColors.goldShimmer,
                                    AppColors.gold,
                                  ],
                                ),
                              ),
                              child: const Icon(
                                Icons.laptop_mac_rounded,
                                color: Colors.black,
                                size: 30,
                              ),
                            ),
                            const SizedBox(height: 16),
                            const SizedBox(
                              width: 22,
                              height: 22,
                              child: CircularProgressIndicator(
                                strokeWidth: 2.2,
                                color: AppColors.goldLight,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  )
                : Scaffold(
                    backgroundColor: Colors.transparent,
                    extendBody: true,
                    body: SafeArea(
                      bottom: false,
                      child: RepaintBoundary(
                        child: AnimatedSwitcher(
                          duration: isReducedMotion(context)
                              ? Duration.zero
                              : AppMotion.standard,
                          switchInCurve: AppMotion.iosCurve,
                          switchOutCurve: AppMotion.exitCurve,
                          transitionBuilder: (child, animation) =>
                              FadeTransition(
                            opacity: animation,
                            child: SlideTransition(
                              position: Tween<Offset>(
                                begin: const Offset(0, 0.02),
                                end: Offset.zero,
                              ).animate(animation),
                              child: child,
                            ),
                          ),
                          child: pages[tab],
                        ),
                      ),
                    ),
                    bottomNavigationBar: LiquidGlassBottomBar(
                      selectedIndex: tab,
                      onSelected: _controller.setTab,
                      items: [
                        LiquidNavItem(
                          icon: Icons.home_outlined,
                          selectedIcon: Icons.home_rounded,
                          label: _controller.tr('होम', 'Home'),
                        ),
                        LiquidNavItem(
                          icon: Icons.menu_book_outlined,
                          selectedIcon: Icons.menu_book_rounded,
                          label: _controller.tr('कोर्स', 'Courses'),
                        ),
                        LiquidNavItem(
                          icon: Icons.fact_check_outlined,
                          selectedIcon: Icons.fact_check_rounded,
                          label: _controller.tr('टेस्ट', 'Tests'),
                        ),
                        LiquidNavItem(
                          icon: Icons.person_outline_rounded,
                          selectedIcon: Icons.person_rounded,
                          label: _controller.tr('प्रोफाइल', 'Profile'),
                        ),
                      ],
                    ),
                  ),
          ),
        );
      },
    );
  }
}
