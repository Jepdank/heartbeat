import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:heartbeat/screens/couple_link_screen.dart';
import 'package:heartbeat/screens/login_screen.dart';
import 'package:heartbeat/screens/onboarding_screen.dart';
import 'package:heartbeat/screens/signup_screen.dart';
import 'screens/splash_screen.dart';

void main() {
  runApp(const HeartbeatApp());
}

final _router = GoRouter(
  initialLocation: '/splash',
  routes: [
    GoRoute(
      path: '/splash',
      builder: (context, state) => const SplashScreen(),
    ),
    GoRoute(
      path: '/onboarding',
      builder: (context, state) => const OnboardingScreen(),
    ),
    GoRoute(
      path: '/login',
      builder: (context, state) => const LoginScreen(),
    ),
    GoRoute(
      path: '/signup',
      builder: (context, state) => const SignupScreen(),
    ),
    GoRoute(
      path: '/couple',
      builder: (context, state) => const CoupleLinkScreen(),
    )
  ],
);

class HeartbeatApp extends StatelessWidget {
  const HeartbeatApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      debugShowCheckedModeBanner: false,
      theme: ThemeData.light().copyWith(
        textTheme: ThemeData.light().textTheme.apply(
          fontFamily: 'Poppins',
        ),
        scaffoldBackgroundColor: const Color(0xFFFEEAE6),
      ),
      routerConfig: _router,
    );
  }
}
