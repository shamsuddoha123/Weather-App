import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'home_view.dart';
import '../utils/app_theme.dart';

class SplashView extends StatelessWidget {
  const SplashView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        decoration: const BoxDecoration(
          gradient: AppTheme.darkGradient, // Start with a professional dark look
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Spacer(),
            // Logo Animation
            const Icon(
              Icons.cloud_queue_rounded,
              size: 100,
              color: Colors.white,
            )
                .animate()
                .fade(duration: 800.ms)
                .scale(delay: 400.ms, duration: 600.ms, curve: Curves.elasticOut),
            
            const SizedBox(height: 20),
            
            // App Name Animation
            const Text(
              'SkyCast',
              style: TextStyle(
                fontSize: 42,
                fontWeight: FontWeight.bold,
                color: Colors.white,
                letterSpacing: 2,
              ),
            )
                .animate()
                .fade(delay: 800.ms, duration: 600.ms)
                .slideY(begin: 0.5, end: 0, curve: Curves.easeOut),
            
            const Text(
              'Your Premium Weather Companion',
              style: TextStyle(
                fontSize: 16,
                color: Colors.white70,
              ),
            )
                .animate()
                .fade(delay: 1000.ms, duration: 600.ms),
            
            const Spacer(),
            
            // Get Started Button
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 60),
              child: ElevatedButton(
                onPressed: () {
                  Navigator.of(context).pushReplacement(
                    MaterialPageRoute(builder: (context) => const HomeView()),
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.white,
                  foregroundColor: AppTheme.primaryBlue,
                  minimumSize: const Size(double.infinity, 56),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20),
                  ),
                  elevation: 0,
                ),
                child: const Text(
                  'Get Started',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
              ).animate().fade(delay: 1500.ms, duration: 800.ms).slideY(begin: 1, end: 0),
            ),
          ],
        ),
      ),
    );
  }
}
