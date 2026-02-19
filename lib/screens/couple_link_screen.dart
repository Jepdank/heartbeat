import 'package:flutter/material.dart';
import 'package:flutter/services.dart'; // Pour Clipboard
import 'package:share_plus/share_plus.dart';
// import 'package:fluttertoast/fluttertoast.dart'; // Remplacé par SnackBar
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter_animate/flutter_animate.dart';

// --- Réutiliser les constantes de thème ---
class AppColors {
  static const Color primaryPink = Color(0xFFDA6584); // Adapté de votre code
  static const Color accentPink = Color(0xFFF06292);
  static const Color background = Color(0xFFFDF6F9); // Adapté de votre code
  static const Color cardBackground = Colors.white;
  static const Color textPrimary = Color(0xFF333333);
  static const Color textSecondary = Color(0xFF757575);
  static const Color white = Colors.white;
  static const Color successGreen = Color(0xFF4CAF50); // Un vert standard
  static const Color errorRed = Color(0xFFF44336); // Un rouge standard
}

class AppTextStyles {
  static TextStyle headline1 = GoogleFonts.poppins(
    fontSize: 26,
    fontWeight: FontWeight.bold,
    color: AppColors.primaryPink,
  );

  static TextStyle subtitle1 = GoogleFonts.poppins(
    fontSize: 16,
    color: AppColors.textPrimary.withOpacity(0.85),
    height: 1.5, // Pour une meilleure lisibilité des paragraphes
  );

  static TextStyle bodyText1 = GoogleFonts.poppins(
    fontSize: 16,
    fontWeight: FontWeight.w500,
    color: AppColors.textPrimary,
  );

  static TextStyle codeText = GoogleFonts.poppins(
    fontSize: 28,
    fontWeight: FontWeight.bold,
    color: AppColors.primaryPink,
    letterSpacing: 2.0, // Plus d'espacement pour la lisibilité du code
  );

  static TextStyle buttonText = GoogleFonts.poppins(
    fontSize: 16,
    fontWeight: FontWeight.w600,
    color: AppColors.white,
  );

  static TextStyle linkText = GoogleFonts.poppins(
    color: AppColors.textSecondary,
    fontSize: 15,
    fontWeight: FontWeight.w500,
  );

  static TextStyle inputHintStyle = GoogleFonts.poppins(
    color: AppColors.textSecondary.withOpacity(0.7),
  );

  static TextStyle inputTextStyle = GoogleFonts.poppins(
    color: AppColors.textPrimary,
    letterSpacing: 1.0, // Pour les codes
  );
}
// --- Fin des constantes de thème ---

class CoupleLinkScreen extends StatefulWidget {
  const CoupleLinkScreen({super.key});

  @override
  State<CoupleLinkScreen> createState() => _CoupleLinkScreenState();
}

class _CoupleLinkScreenState extends State<CoupleLinkScreen> {
  final TextEditingController _codeController = TextEditingController();
  // TODO: Remplacer par une logique dynamique de génération/récupération de code
  final String _generatedCode = "HEART-BEAT-4U"; // Code plus "brandé"
  bool _isLoadingSubmitCode = false;

  @override
  void dispose() {
    _codeController.dispose();
    super.dispose();
  }

  void _shareInvitation() {
    final link = "https://heartbeat.app/invite?code=$_generatedCode"; // Votre lien d'invitation
    Share.share(
      "Hey 💖 Rejoins-moi sur Heartbeat pour renforcer notre lien ! Utilise ce code ou clique sur le lien : $_generatedCode\nLien : $link",
      subject: "Invitation Heartbeat de la part de [Votre Nom/Prénom si connu]",
    );
    _showFeedbackSnackbar("Lien d'invitation prêt à être partagé !", isError: false);
  }

  void _copyCodeToClipboard() {
    Clipboard.setData(ClipboardData(text: _generatedCode));
    _showFeedbackSnackbar("Code copié dans le presse-papiers !", isError: false);
  }

  Future<void> _submitCode() async {
    final inputCode = _codeController.text.trim().toUpperCase(); // Normaliser l'entrée
    if (inputCode.isEmpty) {
      _showFeedbackSnackbar("Veuillez entrer un code.", isError: true);
      return;
    }

    setState(() => _isLoadingSubmitCode = true);
    await Future.delayed(const Duration(seconds: 1)); // Simuler la validation

    // TODO: Implémenter la vraie logique de validation du code avec le backend
    if (inputCode == _generatedCode || inputCode == "COUPLE-8932") { // Accepter l'ancien format pour démo
      _showFeedbackSnackbar("✅ Code accepté ! Vous êtes maintenant connectés.", isError: false);
      // TODO: Enregistrer l'union en base de données
      // TODO: Naviguer vers l'écran principal de l'application (Dashboard)
      // context.go('/dashboard');
    } else {
      _showFeedbackSnackbar("❌ Code invalide. Veuillez vérifier et réessayer.", isError: true);
    }
    setState(() => _isLoadingSubmitCode = false);
  }

  void _skipForNow() {
    _showFeedbackSnackbar("Vous pourrez lier votre partenaire plus tard depuis les paramètres 💫", isError: false, durationSeconds: 3);
    // TODO: Naviguer vers l'accueil ou dashboard solo
    // context.go('/dashboard?mode=solo'); ou similaire
  }

  void _showFeedbackSnackbar(String message, {required bool isError, int durationSeconds = 2}) {
    if (!mounted) return;
    ScaffoldMessenger.of(context).removeCurrentSnackBar(); // Enlever les snackbars précédentes
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message, style: AppTextStyles.buttonText.copyWith(fontSize: 14)),
        backgroundColor: isError ? AppColors.errorRed : AppColors.successGreen,
        behavior: SnackBarBehavior.floating, // Look plus moderne
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
        margin: const EdgeInsets.all(12),
        duration: Duration(seconds: durationSeconds),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: Text('Lier les comptes', style: AppTextStyles.subtitle1.copyWith(color: AppColors.primaryPink, fontWeight: FontWeight.w600)),
        backgroundColor: AppColors.background,
        elevation: 0,
        centerTitle: true,
        // iconTheme: IconThemeData(color: AppColors.primaryPink), // Si bouton retour auto
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch, // Pour que les cartes prennent toute la largeur
            children: [
              _buildHeader(),
              const SizedBox(height: 30),
              _buildShareCodeSection().animate().fadeIn(delay: 200.ms, duration: 400.ms).slideY(begin: 0.1),
              const SizedBox(height: 30),
              _buildEnterCodeSection().animate().fadeIn(delay: 400.ms, duration: 400.ms).slideY(begin: 0.1),
              const SizedBox(height: 40),
              _buildSkipButton().animate().fadeIn(delay: 600.ms, duration: 400.ms),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Icon(Icons.favorite_border, color: AppColors.primaryPink, size: 48)
            .animate()
            .scale(delay: 100.ms, duration: 500.ms, curve: Curves.elasticOut),
        const SizedBox(height: 16),
        Text(
          "Connectez-vous à votre partenaire 💞",
          textAlign: TextAlign.center,
          style: AppTextStyles.headline1,
        ),
        const SizedBox(height: 12),
        Text(
          "Partagez des moments uniques et renforcez votre lien en connectant vos comptes Heartbeat.",
          textAlign: TextAlign.center,
          style: AppTextStyles.subtitle1.copyWith(fontSize: 15),
        ),
      ],
    ).animate().fadeIn(duration: 300.ms);
  }

  Widget _buildShareCodeSection() {
    return Card(
      elevation: 4.0,
      shadowColor: AppColors.primaryPink.withOpacity(0.15),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      color: AppColors.cardBackground,
      child: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          children: [
            Text(
              "Partagez ce code unique :",
              style: AppTextStyles.bodyText1.copyWith(color: AppColors.textSecondary),
            ),
            const SizedBox(height: 16),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
              decoration: BoxDecoration(
                  color: AppColors.primaryPink.withOpacity(0.05),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: AppColors.primaryPink.withOpacity(0.3))
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    _generatedCode,
                    style: AppTextStyles.codeText,
                  ),
                  IconButton(
                    icon: Icon(Icons.copy_rounded, color: AppColors.primaryPink.withOpacity(0.8), size: 20,),
                    onPressed: _copyCodeToClipboard,
                    tooltip: "Copier le code",
                  )
                ],
              ),
            ),
            const SizedBox(height: 20),
            ElevatedButton.icon(
              icon: const Icon(Icons.share_rounded, size: 20),
              label: Text("Partager le lien d'invitation", style: AppTextStyles.buttonText.copyWith(fontSize: 15)),
              onPressed: _shareInvitation,
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primaryPink,
                padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                elevation: 2,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildEnterCodeSection() {
    return Card(
      elevation: 4.0,
      shadowColor: AppColors.accentPink.withOpacity(0.15),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      color: AppColors.cardBackground,
      child: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          children: [
            Text(
              "Ou entrez le code reçu de votre partenaire 💌",
              textAlign: TextAlign.center,
              style: AppTextStyles.bodyText1.copyWith(color: AppColors.textSecondary),
            ),
            const SizedBox(height: 20),
            TextFormField(
              controller: _codeController,
              textAlign: TextAlign.center,
              style: AppTextStyles.inputTextStyle.copyWith(fontSize: 18, letterSpacing: 2.0),
              textCapitalization: TextCapitalization.characters, // Pour les codes
              decoration: _inputDecoration(
                hintText: "EX: HEART-CODE",
              ),
              // inputFormatters: [UpperCaseTextFormatter()], // Optionnel pour forcer majuscules
            ),
            const SizedBox(height: 20),
            ElevatedButton.icon(
              icon: _isLoadingSubmitCode
                  ? const SizedBox.shrink() // Pas d'icône si chargement
                  : const Icon(Icons.check_circle_outline_rounded, size: 20),
              label: _isLoadingSubmitCode
                  ? SizedBox(
                height: 20,
                width: 20,
                child: CircularProgressIndicator(
                  strokeWidth: 2.5,
                  valueColor: AlwaysStoppedAnimation<Color>(AppColors.white),
                ),
              )
                  : Text("Valider le code", style: AppTextStyles.buttonText.copyWith(fontSize: 15)),
              onPressed: _isLoadingSubmitCode ? null : _submitCode,
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.accentPink, // Couleur différente pour action secondaire
                disabledBackgroundColor: AppColors.accentPink.withOpacity(0.7),
                padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                elevation: 2,
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Input decoration (peut être partagée si vous avez un fichier de widgets communs)
  InputDecoration _inputDecoration({required String hintText}) {
    return InputDecoration(
      hintText: hintText,
      hintStyle: AppTextStyles.inputHintStyle,
      filled: true,
      fillColor: AppColors.background.withOpacity(0.7), // Léger contraste
      contentPadding: const EdgeInsets.symmetric(vertical: 16.0, horizontal: 15.0),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide.none,
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide(color: AppColors.primaryPink.withOpacity(0.2), width: 1.0),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide(color: AppColors.primaryPink, width: 1.5),
      ),
    );
  }

  Widget _buildSkipButton() {
    return Center(
      child: TextButton(
        onPressed: _skipForNow,
        style: TextButton.styleFrom(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
        ),
        child: Text(
          "Je le ferai plus tard",
          style: AppTextStyles.linkText,
        ),
      ),
    );
  }
}

// Optionnel: Formatteur pour mettre en majuscules
// class UpperCaseTextFormatter extends TextInputFormatter {
//   @override
//   TextEditingValue formatEditUpdate(TextEditingValue oldValue, TextEditingValue newValue) {
//     return TextEditingValue(
//       text: newValue.text.toUpperCase(),
//       selection: newValue.selection,
//     );
//   }
// }

