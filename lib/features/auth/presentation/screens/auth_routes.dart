import 'package:flutter/material.dart';
import 'package:ovulla/features/auth/presentation/screens/login_screen.dart';
import 'package:ovulla/features/auth/presentation/screens/register_screen.dart';
import 'package:ovulla/features/auth/presentation/screens/forgot_password.dart';


/// Pasang di MaterialApp: onGenerateRoute: authRoute
Route<dynamic>? authRoute(RouteSettings settings) {
  final Widget? page = switch (settings.name) {
    'login' => const Login(),
    'register' => const Register(),
    'forgot-password' => const ForgotPassword(),
    _ => null,
  };
  if (page == null) return null;

  return PageRouteBuilder(
    settings: settings,
    transitionDuration: const Duration(milliseconds: 500),
    reverseTransitionDuration: const Duration(milliseconds: 350),
    pageBuilder: (_, _, _) => page,
    // Latar cepat menyatu, lalu card putihnya naik (diatur di AuthShell).
    transitionsBuilder: (_, animation, _, child) => FadeTransition(
      opacity: animation.drive(CurveTween(curve: const Interval(0, 0.35))),
      child: child,
    ),
  );
}