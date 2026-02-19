import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:go_router/go_router.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> with TickerProviderStateMixin {
  @override
  void initState() {
    Future.delayed(1.seconds, () {
      context.go('/onboarding'); // Redirige vers l'onboarding après 1 seconde
    });
  }

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;

    return Scaffold(
      backgroundColor: const Color(0xFFDF4F5), // Couleur pastel douce
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // LOGO animé
            Image.asset(
              'assets/heartbeat.jpg', // Chemin vers mon logo
              width: width * 0.35,
            ).animate()
            .fadeIn(duration: 1.seconds)
            .scale(duration: 1.seconds)
            .then(delay: 0.2.seconds) // Enchainement de l'animation
            .shake(duration: 800.ms),

            const SizedBox(height: 30),

            // Texte animé
            Text(
              'Heartbeat',
              style: GoogleFonts.pacifico(
                fontSize: 42,
                color: const Color(0xFFEC9EC4), // Rose doux
                fontWeight: FontWeight.w500,
              ),
            ).animate().fadeIn(delay: 800.ms).slideY(begin: 1, duration: 3.seconds),

            const SizedBox(height: 16),

            // Slogan doux
            Text(
              'Une émotion à chaque battement 💗',
              textAlign: TextAlign.center,
              style: GoogleFonts.inter(
                fontSize: 16,
                color: Colors.black54,
              ),
            ).animate().fadeIn(delay: 1.2.seconds).slideY(begin: 1, duration: 1.seconds)

          ],
        ),
      ),
    );
  }
}