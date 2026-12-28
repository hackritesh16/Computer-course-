import 'package:flutter/material.dart';

import 'screens/courses_screen.dart';
import 'screens/exams_screen.dart';
import 'screens/home_screen.dart';
import 'screens/profile_screen.dart';
import 'services/app_controller.dart';
import 'theme/app_theme.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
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
        return MaterialApp(
          debugShowCheckedModeBanner: false,
          title: 'Computer Course',
          theme: buildAppTheme(),
          home: !_controller.loaded
              ? const Scaffold(
                  body: Center(
                    child: CircularProgressIndicator(color: AppColors.gold),
                  ),
                )
              : Scaffold(
                  body: SafeArea(
                    child: IndexedStack(
                      index: _controller.selectedTab,
                      children: [
                        HomeScreen(controller: _controller),
                        CoursesScreen(controller: _controller),
                        ExamsScreen(controller: _controller),
                        ProfileScreen(controller: _controller),
                      ],
                    ),
                  ),
                  bottomNavigationBar: NavigationBar(
                    selectedIndex: _controller.selectedTab,
                    onDestinationSelected: _controller.setTab,
                    backgroundColor: AppColors.navBar,
                    indicatorColor: AppColors.gold.withOpacity(.17),
                    destinations: [
                      NavigationDestination(
                        icon: const Icon(Icons.home_outlined),
                        selectedIcon:
                            const Icon(Icons.home, color: AppColors.gold),
                        label: _controller.tr('होम', 'Home'),
                      ),
                      NavigationDestination(
                        icon: const Icon(Icons.menu_book_outlined),
                        selectedIcon:
                            const Icon(Icons.menu_book, color: AppColors.gold),
                        label: _controller.tr('कोर्स', 'Courses'),
                      ),
                      NavigationDestination(
                        icon: const Icon(Icons.fact_check_outlined),
                        selectedIcon:
                            const Icon(Icons.fact_check, color: AppColors.gold),
                        label: _controller.tr('टेस्ट', 'Tests'),
                      ),
                      NavigationDestination(
                        icon: const Icon(Icons.person_outline),
                        selectedIcon:
                            const Icon(Icons.person, color: AppColors.gold),
                        label: _controller.tr('प्रोफाइल', 'Profile'),
                      ),
                    ],
                  ),
                ),
        );
      },
    );
  }
}
