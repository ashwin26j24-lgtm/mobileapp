import 'package:material_ui/material_ui.dart';

import 'core/app_constants.dart';
import 'screens/screens.dart';
import 'theme/theme.dart';
import 'widgets/widgets.dart';

class CivQuizApp extends StatefulWidget {
  const CivQuizApp({super.key});

  @override
  State<CivQuizApp> createState() => _CivQuizAppState();
}

class _CivQuizAppState extends State<CivQuizApp> {
  final ThemeMode _themeMode = ThemeMode.system;
  int _selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    final destinations = <Widget>[
      HomeScreen(onExploreQuizzes: () => setState(() => _selectedIndex = 1)),
      const QuizzesScreen(),
      const ProgressScreen(),
      const AboutScreen(),
    ];

    return MaterialApp(
      title: AppConstants.appName,
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      darkTheme: AppTheme.dark,
      themeMode: _themeMode,
      home: Scaffold(
        body: IndexedStack(index: _selectedIndex, children: destinations),
        bottomNavigationBar: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const TricolorAccentBar(height: 3),
            NavigationBar(
              selectedIndex: _selectedIndex,
              onDestinationSelected: (index) => setState(() => _selectedIndex = index),
              destinations: const [
                NavigationDestination(
                  icon: Icon(Icons.home_outlined),
                  selectedIcon: Icon(Icons.home),
                  label: 'Home',
                ),
                NavigationDestination(
                  icon: Icon(Icons.quiz_outlined),
                  selectedIcon: Icon(Icons.quiz),
                  label: 'Quizzes',
                ),
                NavigationDestination(
                  icon: Icon(Icons.insights_outlined),
                  selectedIcon: Icon(Icons.insights),
                  label: 'Progress',
                ),
                NavigationDestination(
                  icon: Icon(Icons.info_outline),
                  selectedIcon: Icon(Icons.info),
                  label: 'About',
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
