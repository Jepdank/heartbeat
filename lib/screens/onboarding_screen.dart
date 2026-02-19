import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';
import 'package:flutter_animate/flutter_animate.dart'; // Pour les animations premium

// --- Thème et Constantes (Idéalement dans un fichier séparé) ---
class AppColors {
  static const Color primaryPink = Color(0xFFF06292); // Exemple de rose poudré (PRD)
  static const Color lightPink = Color(0xFFF8BBD0);
  static const Color background = Color(0xFFFFF8E1); // Crème (PRD)
  static const Color textPrimary = Color(0xFF424242);
  static const Color textSecondary = Color(0xFF757575);
  static const Color white = Colors.white;
}

// Pourrait être étendu dans un fichier de thème complet
class AppTextStyles {
  static TextStyle onboardingTitle = GoogleFonts.poppins(
    fontSize: 26,
    fontWeight: FontWeight.bold,
    color: AppColors.primaryPink,
  );

  static TextStyle onboardingSubtitle = GoogleFonts.poppins(
    fontSize: 16,
    color: AppColors.textSecondary,
  );

  static TextStyle buttonText = GoogleFonts.poppins(
    fontSize: 18,
    fontWeight: FontWeight.w600,
    color: AppColors.white,
  );
}

// --- Modèle de données pour les pages d'onboarding ---
class OnboardingPageData {
  final String imageAsset;
  final String title;
  final String subtitle;

  const OnboardingPageData({
    required this.imageAsset,
    required this.title,
    required this.subtitle,
  });
}

// --- Widgets ---
class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({Key? key}) : super(key: key);

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _pageController = PageController();
  bool _isLastPage = false;

  // Contenu des pages d'onboarding
  final List<OnboardingPageData> _onboardingPages = [
    const OnboardingPageData(
      imageAsset: 'assets/onboarding1.png', // Assurez-vous que les assets existent
      title: 'Partagez vos émotions',
      subtitle: 'Exprimez ce que vous ressentez à chaque instant.',
    ),
    const OnboardingPageData(
      imageAsset: 'assets/onboarding2.png',
      title: 'Créez des souvenirs',
      subtitle: 'Capturez les moments précieux en couple.',
    ),
    const OnboardingPageData(
      imageAsset: 'assets/onboarding3.png',
      title: 'Renforcez votre lien',
      subtitle: 'Relevez des défis et échangez au quotidien.',
    ),
  ];

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  void _onPageChanged(int index) {
    setState(() {
      _isLastPage = index == _onboardingPages.length - 1;
    });
  }

  void _navigateToNext() {
    if (_isLastPage) {
      // Naviguer vers l'écran de login/home selon votre flux
      // Votre PRD mentionne "Connexion ou création de compte" après l'onboarding
      context.go('/login'); // Ou '/auth' ou '/create-account'
    } else {
      _pageController.nextPage(
        duration: const Duration(milliseconds: 400), // Durée plus "douce"
        curve: Curves.easeInOutCubic, // Courbe d'animation plus "premium"
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    // S'assurer que le thème global est appliqué ou définir les couleurs ici
    // Pour l'instant, on utilise les couleurs définies plus haut.
    // Idéalement, ThemeData.light().copyWith(...) ou ThemeData.dark().copyWith(...)
    // serait configuré dans votre MaterialApp.

    return Scaffold(
      backgroundColor: AppColors.background, // Couleur de fond douce (PRD)
      body: SafeArea( // SafeArea pour éviter les intrusions de l'OS (encoches, etc.)
        child: Stack(
          children: [
            PageView.builder(
              controller: _pageController,
              onPageChanged: _onPageChanged,
              itemCount: _onboardingPages.length,
              itemBuilder: (context, index) {
                final pageData = _onboardingPages[index];
                return OnboardPage(
                  key: ValueKey('onboard_page_$index'), // Keys pour une reconstruction efficace
                  imageAsset: pageData.imageAsset,
                  title: pageData.title,
                  subtitle: pageData.subtitle,
                ).animate().fadeIn(duration: 600.ms, curve: Curves.easeOut); // Animation d'entrée
              },
            ),
            _buildPageIndicator(),
            _buildActionButton(),
          ],
        ),
      ),
    );
  }

  Widget _buildPageIndicator() {
    return Positioned(
      bottom: 100, // Ajusté pour plus d'espace
      left: 20,
      right: 20,
      child: Center(
        child: SmoothPageIndicator(
          controller: _pageController,
          count: _onboardingPages.length,
          effect: ExpandingDotsEffect(
            activeDotColor: AppColors.primaryPink,
            dotColor: AppColors.lightPink.withOpacity(0.5), // Plus subtil
            dotHeight: 10,
            dotWidth: 10,
            spacing: 8,
            expansionFactor: 3, // Facteur d'expansion pour un effet plus marqué
          ),
          onDotClicked: (index) {
            _pageController.animateToPage(
              index,
              duration: const Duration(milliseconds: 400),
              curve: Curves.easeInOutCubic,
            );
          },
        ),
      ),
    );
  }

  Widget _buildActionButton() {
    return Positioned(
      bottom: 30,
      left: 24, // Consistance dans les paddings
      right: 24,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.primaryPink,
          minimumSize: const Size(double.infinity, 56), // Hauteur standardisée
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16), // Bordures plus douces
          ),
          elevation: 5, // Légère ombre pour un effet "premium"
          shadowColor: AppColors.primaryPink.withOpacity(0.3),
        ),
        onPressed: _navigateToNext,
        child: Text(
          _isLastPage ? 'Commencer' : 'Suivant',
          style: AppTextStyles.buttonText,
        )
            .animate(target: _isLastPage ? 1 : 0) // Anime le texte si besoin
            .fadeIn(duration: 300.ms), // Simple fondu pour le changement de texte
      ),
    );
  }
}

class OnboardPage extends StatelessWidget {
  final String imageAsset;
  final String title;
  final String subtitle;

  const OnboardPage({
    Key? key,
    required this.imageAsset,
    required this.title,
    required this.subtitle,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 32.0), // Padding plus généreux
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          // Utilisation d'un Flexible pour mieux gérer l'espace de l'image
          Flexible(
            flex: 3, // Donne plus d'espace à l'image
            child: FractionallySizedBox(
              widthFactor: 0.8, // L'image prend 80% de la largeur disponible
              child: Image.asset(
                imageAsset,
                fit: BoxFit.contain,
              ).animate().slideY(begin: 0.1, end: 0, duration: 600.ms, curve: Curves.easeOutCubic),
            ),
          ),
          SizedBox(height: screenHeight * 0.05), // Espacement relatif
          Text(
            title,
            textAlign: TextAlign.center,
            style: AppTextStyles.onboardingTitle,
          ).animate().fadeIn(delay: 200.ms, duration: 600.ms).slideX(begin: -0.1, duration: 500.ms),
          const SizedBox(height: 16),
          Text(
            subtitle,
            textAlign: TextAlign.center,
            style: AppTextStyles.onboardingSubtitle,
          ).animate().fadeIn(delay: 400.ms, duration: 600.ms).slideX(begin: 0.1, duration: 500.ms),
          SizedBox(height: screenHeight * 0.05), // Espacement pour laisser de la place à l'indicateur/bouton
        ],
      ),
    );
  }
}
