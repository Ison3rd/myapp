import 'package:myapp/features/civics_library/document_detail_screen.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:myapp/dashboard_screen.dart';
import 'package:myapp/landing_page.dart';
import 'package:myapp/splash_screen.dart';
import 'package:myapp/settings_screen.dart';
import 'package:myapp/progress_screen.dart';

final GoRouter router = GoRouter(
  routes: <RouteBase>[
    GoRoute(
      path: '/',
      builder: (BuildContext context, GoRouterState state) {
        return const SplashScreen();
      },
    ),
    GoRoute(
      path: '/landing',
      builder: (BuildContext context, GoRouterState state) {
        return const LandingPage();
      },
    ),
    GoRoute(
      path: '/dashboard',
      builder: (BuildContext context, GoRouterState state) {
        return const DashboardScreen();
      },
    ),
    GoRoute(
      path: '/settings',
      builder: (BuildContext context, GoRouterState state) {
        return const SettingsScreen();
      },
    ),
    GoRoute(
      path: '/progress',
      builder: (BuildContext context, GoRouterState state) {
        return const ProgressScreen();
      },
    ),
    GoRoute(
      path: '/document-detail/:title',
      builder: (BuildContext context, GoRouterState state) {
        final title = state.pathParameters['title']!;
        return DocumentDetailScreen(documentTitle: title);
      },
    ),
  ],
);
