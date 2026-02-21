import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:myapp/screens/essay_screen.dart';
import 'package:myapp/screens/glossary_screen.dart';
import 'package:myapp/screens/quiz_screen.dart';
import 'package:myapp/theme.dart';
import 'package:provider/provider.dart';

// Placeholder screens - will be moved to their own files
import 'package:myapp/screens/home_screen.dart';
import 'package:myapp/screens/lesson_list_screen.dart';
import 'package:myapp/screens/lesson_screen.dart';

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (context) => ThemeProvider(),
      child: const MyApp(),
    ),
  );
}

class ThemeProvider with ChangeNotifier {
  ThemeMode _themeMode = ThemeMode.system;

  ThemeMode get themeMode => _themeMode;

  void toggleTheme() {
    _themeMode = _themeMode == ThemeMode.light ? ThemeMode.dark : ThemeMode.light;
    notifyListeners();
  }
}

// GoRouter configuration
final _router = GoRouter(
  initialLocation: '/',
  routes: [
    GoRoute(
      path: '/',
      builder: (context, state) => const HomeScreen(),
    ),
    GoRoute(
      path: '/topic/:topicId',
      builder: (context, state) {
        final topicId = state.pathParameters['topicId']!;
        return LessonListScreen(topicId: topicId);
      },
    ),
    GoRoute(
      path: '/lesson/:lessonId',
      builder: (context, state) {
        final lessonId = state.pathParameters['lessonId']!;
        return LessonScreen(lessonId: lessonId);
      },
      routes: [
        GoRoute(
          path: 'quiz',
          builder: (context, state) {
            final lessonId = state.pathParameters['lessonId']!;
            return QuizScreen(lessonId: lessonId);
          },
        ),
      ],
    ),
    GoRoute(
      path: '/glossary',
      builder: (context, state) => const GlossaryScreen(),
    ),
    GoRoute(
      path: '/essay',
      builder: (context, state) => const EssayScreen(),
    ),
  ],
);

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<ThemeProvider>(
      builder: (context, themeProvider, child) {
        return MaterialApp.router(
          routerConfig: _router,
          title: 'Ultimate Civic App',
          debugShowCheckedModeBanner: false,
          theme: lightTheme,
          darkTheme: darkTheme,
          themeMode: themeProvider.themeMode,
        );
      },
    );
  }
}
