import 'package:first_app/data/classes/route_names.dart';
import 'package:first_app/data/riverpod_data.dart';
import 'package:first_app/views/pages/course_page.dart';
import 'package:first_app/views/pages/error_page.dart';
import 'package:first_app/views/pages/home_page.dart';
import 'package:first_app/views/pages/login_page.dart';
import 'package:first_app/views/pages/onboarding_page.dart';
import 'package:first_app/views/pages/profile_page.dart';
import 'package:first_app/views/pages/settings_page.dart';
import 'package:first_app/views/pages/welcome_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

void main() {
  runApp(ProviderScope(child: MyApp()));
}

class MyApp extends ConsumerWidget {
  MyApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final brightnessMode = ref.watch(themeMode);

    return MaterialApp.router(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.teal,
          brightness: brightnessMode.isLightMode
              ? Brightness.light
              : Brightness.dark,
        ),
      ),
      //home: WelcomePage(),
      routerConfig: _router,
    );
  }

  final GoRouter _router = GoRouter(
    errorBuilder: (context, state) => const ErrorPage(),
    initialLocation: "/",
    routes: [
      GoRoute(
        name: RouteNames.welcome,
        path: "/",
        builder: (context, state) => const WelcomePage(),
        routes: [
          GoRoute(
            name: RouteNames.profile,
            path: "profile",
            builder: (context, state) => const ProfilePage(),
          ),
          GoRoute(
            name: RouteNames.home,
            path: "home",
            builder: (context, state) => const HomePage(),
            routes: [
              GoRoute(
                name: RouteNames.course,
                path: "course",
                pageBuilder: (context, state) {
                  return CustomTransitionPage(
                    transitionDuration: const Duration(seconds: 5),
                    key: state.pageKey,
                    child: const CoursePage(),
                    transitionsBuilder:
                        (context, animation, secondaryAnimation, child) {
                          return FadeTransition(
                            opacity: CurveTween(
                              curve: Curves.easeInOutCirc,
                            ).animate(animation),
                            child: child,
                          );
                        },
                  );
                },
              ),
            ],
          ),
          GoRoute(
            name: RouteNames.onboarding,
            path: "onboarding",
            builder: (context, state) => const OnboardingPage(),
          ),
          GoRoute(
            name: RouteNames.login,
            path: "login/:title",
            builder: (context, state) =>
                LoginPage(title: state.pathParameters['title']!),
          ),
          GoRoute(
            name: RouteNames.settings,
            path: "settings",
            builder: (context, state) => const SettingsPage(title: "Settings"),
          ),
        ],
      ),
    ],
  );
}
