import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

import '../constants/app_colors.dart';
import '../services/session_service.dart';
import '../widgets/app_logo.dart';
import 'auth/register_screen.dart';
import 'main_navigation_screen.dart';

class SplashScreen extends StatefulWidget {
  static const String routeName = '/';

  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  final SessionService _sessionService = SessionService();

  @override
  void initState() {
    super.initState();
    _handleSession();
  }

  Future<void> _handleSession() async {
    await Future.delayed(const Duration(seconds: 3));
    if (!mounted) return;

    final localSession = await _sessionService.isLoggedIn();
    final firebaseUser = FirebaseAuth.instance.currentUser;
    final targetRoute = localSession && firebaseUser != null
        ? MainNavigationScreen.routeName
        : RegisterScreen.routeName;

    if (!mounted) return;
    Navigator.pushReplacementNamed(context, targetRoute);
  }

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      backgroundColor: AppColors.light,
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            AppLogo(size: 104),
            SizedBox(height: 34),
            CircularProgressIndicator(),
          ],
        ),
      ),
    );
  }
}
