import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

import '../../constants/app_colors.dart';
import '../../services/auth_service.dart';
import '../../widgets/app_logo.dart';
import '../../widgets/custom_text_field.dart';
import '../../widgets/primary_button.dart';
import '../welcome_screen.dart';
import 'login_screen.dart';

class RegisterScreen extends StatefulWidget {
  static const String routeName = '/register';

  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  final AuthService _authService = AuthService();

  bool _isLoading = false;

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  Future<void> _register() async {
    FocusScope.of(context).unfocus();

    if (!(_formKey.currentState?.validate() ?? false)) {
      return;
    }

    setState(() {
      _isLoading = true;
    });

    try {
      await _authService.register(
        name: _nameController.text.trim(),
        email: _emailController.text.trim(),
        password: _passwordController.text.trim(),
      );

      if (!mounted) return;

      _showMessage(
        'Registrasi berhasil.',
        isError: false,
      );

      Navigator.pushReplacementNamed(
        context,
        WelcomeScreen.routeName,
      );
    } on FirebaseAuthException catch (error) {
      debugPrint('FIREBASE AUTH ERROR CODE: ${error.code}');
      debugPrint('FIREBASE AUTH ERROR MESSAGE: ${error.message}');

      _showMessage(
        _getFirebaseAuthErrorMessage(error),
      );
    } on FirebaseException catch (error) {
      debugPrint('FIREBASE ERROR CODE: ${error.code}');
      debugPrint('FIREBASE ERROR MESSAGE: ${error.message}');

      _showMessage(
        'Firebase Error: ${error.code}. ${error.message ?? 'Terjadi kesalahan pada Firebase.'}',
      );
    } catch (error) {
      debugPrint('GENERAL REGISTER ERROR: $error');

      _showMessage(
        'Error detail: $error',
      );
    } finally {
      if (mounted) {
        setState(() {
          _isLoading = false;
        });
      }
    }
  }

  String _getFirebaseAuthErrorMessage(FirebaseAuthException error) {
    switch (error.code) {
      case 'email-already-in-use':
        return 'Email ini sudah pernah digunakan. Silakan login atau gunakan email lain.';
      case 'invalid-email':
        return 'Format email tidak valid.';
      case 'operation-not-allowed':
        return 'Metode Email/Password belum diaktifkan di Firebase Authentication.';
      case 'weak-password':
        return 'Password terlalu lemah. Gunakan minimal 6 karakter.';
      case 'network-request-failed':
        return 'Koneksi internet bermasalah. Periksa jaringan lalu coba lagi.';
      default:
        return 'Auth Error: ${error.code}. ${error.message ?? 'Registrasi gagal.'}';
    }
  }

  void _showMessage(
    String message, {
    bool isError = true,
  }) {
    if (!mounted) return;

    ScaffoldMessenger.of(context).clearSnackBars();

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: isError ? Colors.red : Colors.green,
        duration: const Duration(seconds: 6),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.light,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const SizedBox(height: 24),

                const Center(
                  child: AppLogo(size: 88),
                ),

                const SizedBox(height: 34),

                const Text(
                  'Buat Akun Baru',
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.w900,
                    color: AppColors.dark,
                  ),
                ),

                const SizedBox(height: 8),

                const Text(
                  'Daftar untuk membaca berita luar angkasa terbaru.',
                  style: TextStyle(
                    color: AppColors.muted,
                    fontSize: 14,
                  ),
                ),

                const SizedBox(height: 24),

                CustomTextField(
                  controller: _nameController,
                  label: 'Nama',
                  icon: Icons.person_rounded,
                  validator: (value) {
                    final name = value?.trim() ?? '';

                    if (name.isEmpty) {
                      return 'Nama wajib diisi.';
                    }

                    if (name.length < 3) {
                      return 'Nama minimal 3 karakter.';
                    }

                    return null;
                  },
                ),

                const SizedBox(height: 14),

                CustomTextField(
                  controller: _emailController,
                  label: 'Email',
                  icon: Icons.email_rounded,
                  keyboardType: TextInputType.emailAddress,
                  validator: (value) {
                    final email = value?.trim() ?? '';

                    if (email.isEmpty) {
                      return 'Email wajib diisi.';
                    }

                    final emailRegex = RegExp(
                      r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$',
                    );

                    if (!emailRegex.hasMatch(email)) {
                      return 'Email tidak valid.';
                    }

                    return null;
                  },
                ),

                const SizedBox(height: 14),

                CustomTextField(
                  controller: _passwordController,
                  label: 'Password',
                  icon: Icons.lock_rounded,
                  obscureText: true,
                  validator: (value) {
                    final password = value ?? '';

                    if (password.isEmpty) {
                      return 'Password wajib diisi.';
                    }

                    if (password.length < 6) {
                      return 'Password minimal 6 karakter.';
                    }

                    return null;
                  },
                ),

                const SizedBox(height: 24),

                PrimaryButton(
                  label: 'Daftar',
                  icon: Icons.person_add_alt_1_rounded,
                  isLoading: _isLoading,
                  onPressed: _isLoading ? null : _register,
                ),

                const SizedBox(height: 12),

                TextButton(
                  onPressed: _isLoading
                      ? null
                      : () {
                          Navigator.pushReplacementNamed(
                            context,
                            LoginScreen.routeName,
                          );
                        },
                  child: const Text(
                    'Apakah sudah punya akun? Login',
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}