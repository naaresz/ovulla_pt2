import 'package:flutter/material.dart';
import 'package:ovulla/features/auth/presentation/screens/auth_routes.dart';
import 'package:ovulla/features/main_shell/presentation/screens/main_shell_screen.dart';
import 'package:ovulla/features/onboarding/presentation/screens/mode_selection_screen.dart';
import 'package:ovulla/features/onboarding/presentation/screens/questionnaire_screen.dart';
import 'package:ovulla/features/onboarding/presentation/screens/splash_screen.dart';
import 'package:ovulla/features/onboarding/presentation/screens/welcome_screen.dart';

void main() {
  runApp(Ovulla());
}

class Ovulla extends StatefulWidget {
  @override
  State<Ovulla> createState() => _OvullaState();
}

class _OvullaState extends State<Ovulla> {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      //home: const WelcomeScreen(),
      onGenerateRoute: authRoute,
      routes: {
        "/": (context) => SplashScreen(),
        "welcome": (context) => const WelcomeScreen(),
        "mode-selection": (context) => ModeSelectionScreen(),
        "/questionnaire": (context) => QuestionnaireScreen(),
        '/home-siklus': (context) => MainShellScreen(),
        '/home-promil': (context) => MainShellScreen(),
        '/home-cegah': (context) => MainShellScreen(),
      },
      initialRoute: "/",
    );
  }
}
