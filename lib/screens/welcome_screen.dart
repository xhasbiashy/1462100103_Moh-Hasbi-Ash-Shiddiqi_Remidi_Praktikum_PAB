import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';

import '../constants/app_assets.dart';
import '../constants/app_colors.dart';
import '../widgets/primary_button.dart';
import 'main_navigation_screen.dart';

class WelcomeScreen extends StatelessWidget {
  static const String routeName = '/welcome';

  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            children: [
              Expanded(
                child: Center(
                  child: SingleChildScrollView(
                    child: Column(
                      children: [
                        ClipRRect(
                          borderRadius: BorderRadius.circular(28),
                          child: CachedNetworkImage(
                            imageUrl: AppAssets.welcomeImage,
                            height: 300,
                            width: double.infinity,
                            fit: BoxFit.cover,
                            placeholder: (_, __) => Container(
                              height: 300,
                              color: Colors.blueGrey.shade50,
                              child: const Center(child: CircularProgressIndicator()),
                            ),
                            errorWidget: (_, __, ___) => Container(
                              height: 300,
                              color: Colors.blueGrey.shade50,
                              child: const Icon(Icons.newspaper_rounded, size: 80),
                            ),
                          ),
                        ),
                        const SizedBox(height: 34),
                        const Text(
                          'Welcome to SpaceNews Core Application',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 28,
                            height: 1.15,
                            fontWeight: FontWeight.w900,
                            color: AppColors.dark,
                          ),
                        ),
                        const SizedBox(height: 12),
                        const Text(
                          'Portal berita internasional untuk mengikuti perkembangan teknologi antariksa, riset, misi, dan peluncuran terbaru.',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: AppColors.muted,
                            height: 1.5,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              PrimaryButton(
                label: 'Mulai Membaca',
                icon: Icons.rocket_launch_rounded,
                onPressed: () => Navigator.pushNamedAndRemoveUntil(
                  context,
                  MainNavigationScreen.routeName,
                  (route) => false,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
