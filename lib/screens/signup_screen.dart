import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart'; // Si vous l'utilisez pour la navigation
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter_animate/flutter_animate.dart';

// --- Réutiliser les constantes de thème définies précédemment ---
// (AppColors, AppTextStyles)
// Assurez-vous qu'elles sont accessibles (importées ou définies ici)
class AppColors {
  static const Color primaryPink = Color(0xFFEC5C8B);
  static const Color accentPink = Color(0xFFF06292);
  static const Color background = Color(0xFFFFF4F2);
  static const Color textFieldFill = Colors.white;
  static const Color textPrimary = Color(0xFF333333);
  static const Color textSecondary = Color(0xFF757575);
  static const Color white = Colors.white;
  static const Color errorColor = Colors.redAccent;
}

class AppTextStyles {
  static TextStyle headline1 = GoogleFonts.poppins(
    fontSize: 32,
    fontWeight: FontWeight.w600,
    color: AppColors.primaryPink,
  );

  static TextStyle subtitle1 = GoogleFonts.poppins(
    fontSize: 16,
    color: AppColors.textPrimary,
  );

  static TextStyle buttonText = GoogleFonts.poppins(
    fontSize: 18,
    fontWeight: FontWeight.w600,
    color: AppColors.white,
  );

  static TextStyle linkText = GoogleFonts.poppins(
    color: AppColors.primaryPink,
    fontWeight: FontWeight.w500,
  );

  static TextStyle inputHintStyle = GoogleFonts.poppins(
    color: AppColors.textSecondary.withOpacity(0.7),
  );

  static TextStyle inputTextStyle = GoogleFonts.poppins(
    color: AppColors.textPrimary,
  );
}
// --- Fin des constantes de thème ---

class SignupScreen extends StatefulWidget {
  const SignupScreen({super.key});

  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
  final _formKey = GlobalKey<FormState>();
  final _fullNameController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();

  bool _obscurePassword = true;
  bool _obscureConfirmPassword = true;
  bool _isLoading = false;

  @override
  void dispose() {
    _fullNameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  void _togglePasswordVisibility() {
    setState(() {
      _obscurePassword = !_obscurePassword;
    });
  }

  void _toggleConfirmPasswordVisibility() {
    setState(() {
      _obscureConfirmPassword = !_obscureConfirmPassword;
    });
  }

  Future<void> _signup() async {
    if (_formKey.currentState?.validate() ?? false) {
      setState(() => _isLoading = true);
      // Simuler un appel réseau pour l'inscription
      await Future.delayed(const Duration(seconds: 2));
      // Logique d'inscription ici
      print('Full Name: ${_fullNameController.text}');
      print('Email: ${_emailController.text}');
      print('Password: ${_passwordController.text}');
      // Idéalement, naviguer vers une page de vérification d'email ou le dashboard
      // context.go('/verify-email'); ou context.go('/dashboard');

      // Pour l'instant, on peut juste afficher un message et peut-être revenir au login
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Compte créé avec succès pour ${_emailController.text}!', style: AppTextStyles.inputTextStyle.copyWith(color: AppColors.white)), backgroundColor: AppColors.primaryPink),
        );
        // Optionnel: revenir à l'écran de connexion après un court délai
        Future.delayed(const Duration(seconds: 1), () {
          if (mounted) context.pop(); // Revenir à l'écran précédent (login)
        });
      }

      setState(() => _isLoading = false);
    }
  }

  void _navigateToLogin() {
    // Si GoRouter est utilisé pour la navigation entre Login/Signup,
    // context.go('/login') serait plus approprié si Signup n'est pas une page "au-dessus" de Login.
    // Sinon, context.pop() est correct.
    if (Navigator.canPop(context)) {
      context.pop();
    } else {
      context.go('/login'); // Fallback si on ne peut pas pop
    }
  }

  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;

    return Scaffold(
      backgroundColor: AppColors.background,
      // Ajout d'un AppBar pour le bouton retour, plus standard pour une page "interne"
      appBar: AppBar(
        backgroundColor: AppColors.background,
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.arrow_back_ios_new, color: AppColors.primaryPink),
          onPressed: _navigateToLogin, // Ou context.pop()
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 28.0),
          child: ConstrainedBox( // Assure que le contenu peut prendre au moins la hauteur de l'écran
            constraints: BoxConstraints(minHeight: screenHeight - kToolbarHeight - MediaQuery.of(context).padding.top - MediaQuery.of(context).padding.bottom),
            child: IntrinsicHeight(
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // SizedBox(height: 20), // Moins d'espace si AppBar est présent
                    _buildHeader(),
                    const SizedBox(height: 30),
                    _buildFullNameField(),
                    const SizedBox(height: 20),
                    _buildEmailField(),
                    const SizedBox(height: 20),
                    _buildPasswordField(),
                    const SizedBox(height: 20),
                    _buildConfirmPasswordField(),
                    const Spacer(), // Pousse les actions vers le bas
                    const SizedBox(height: 30),
                    _buildSignupButton(),
                    const SizedBox(height: 20),
                    _buildLoginPrompt(),
                    const SizedBox(height: 30),
                  ].animate(interval: 50.ms).fadeIn(duration: 300.ms).slideX(begin: -0.1, duration: 200.ms),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Créer un compte',
          style: AppTextStyles.headline1,
        ),
        const SizedBox(height: 12),
        Text(
          'Bienvenue dans Heartbeat 💞',
          style: AppTextStyles.subtitle1,
        ),
      ],
    );
  }

  Widget _buildFullNameField() {
    return TextFormField(
      controller: _fullNameController,
      keyboardType: TextInputType.name,
      textCapitalization: TextCapitalization.words,
      style: AppTextStyles.inputTextStyle,
      decoration: _inputDecoration(
        hintText: 'Nom complet',
        prefixIcon: Icons.person_outline,
      ),
      validator: (value) {
        if (value == null || value.isEmpty) {
          return 'Veuillez entrer votre nom complet';
        }
        if (value.length < 3) {
          return 'Le nom doit contenir au moins 3 caractères';
        }
        return null;
      },
    );
  }

  Widget _buildEmailField() {
    return TextFormField(
      controller: _emailController,
      keyboardType: TextInputType.emailAddress,
      style: AppTextStyles.inputTextStyle,
      decoration: _inputDecoration(
        hintText: 'Email',
        prefixIcon: Icons.email_outlined,
      ),
      validator: (value) {
        if (value == null || value.isEmpty) {
          return 'Veuillez entrer votre email';
        }
        if (!RegExp(r"^[a-zA-Z0-9.a-zA-Z0-9.!#$%&'*+/=?^_`{|}~-]+@[a-zA-Z0-9]+\.[a-zA-Z]+").hasMatch(value)) {
          return 'Veuillez entrer un email valide';
        }
        return null;
      },
    );
  }

  Widget _buildPasswordField() {
    return TextFormField(
      controller: _passwordController,
      obscureText: _obscurePassword,
      style: AppTextStyles.inputTextStyle,
      decoration: _inputDecoration(
        hintText: 'Mot de passe',
        prefixIcon: Icons.lock_outline,
        suffixIcon: IconButton(
          icon: Icon(
            _obscurePassword ? Icons.visibility_off_outlined : Icons.visibility_outlined,
            color: AppColors.textSecondary,
          ),
          onPressed: _togglePasswordVisibility,
        ),
      ),
      validator: (value) {
        if (value == null || value.isEmpty) {
          return 'Veuillez entrer un mot de passe';
        }
        if (value.length < 6) { // Exemple de règle
          return 'Le mot de passe doit contenir au moins 6 caractères';
        }
        // Vous pouvez ajouter des règles plus complexes (majuscule, chiffre, spécial)
        return null;
      },
    );
  }

  Widget _buildConfirmPasswordField() {
    return TextFormField(
      controller: _confirmPasswordController,
      obscureText: _obscureConfirmPassword,
      style: AppTextStyles.inputTextStyle,
      decoration: _inputDecoration(
        hintText: 'Confirmer le mot de passe',
        prefixIcon: Icons.lock_outline,
        suffixIcon: IconButton(
          icon: Icon(
            _obscureConfirmPassword ? Icons.visibility_off_outlined : Icons.visibility_outlined,
            color: AppColors.textSecondary,
          ),
          onPressed: _toggleConfirmPasswordVisibility,
        ),
      ),
      validator: (value) {
        if (value == null || value.isEmpty) {
          return 'Veuillez confirmer votre mot de passe';
        }
        if (value != _passwordController.text) {
          return 'Les mots de passe ne correspondent pas';
        }
        return null;
      },
    );
  }

  // Réutiliser la méthode _inputDecoration de LoginScreen (ou la définir ici si LoginScreen n'est pas importé)
  InputDecoration _inputDecoration({
    required String hintText,
    IconData? prefixIcon,
    Widget? suffixIcon,
  }) {
    return InputDecoration(
      hintText: hintText,
      hintStyle: AppTextStyles.inputHintStyle,
      prefixIcon: prefixIcon != null ? Icon(prefixIcon, color: AppColors.primaryPink.withOpacity(0.7)) : null,
      suffixIcon: suffixIcon,
      filled: true,
      fillColor: AppColors.textFieldFill,
      contentPadding: const EdgeInsets.symmetric(vertical: 18.0, horizontal: 15.0),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: BorderSide.none,
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: BorderSide(color: AppColors.background.withOpacity(0.5), width: 1.0),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: BorderSide(color: AppColors.primaryPink, width: 1.5),
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: const BorderSide(color: AppColors.errorColor, width: 1.0),
      ),
      focusedErrorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: const BorderSide(color: AppColors.errorColor, width: 1.5),
      ),
    );
  }


  Widget _buildSignupButton() {
    return ElevatedButton(
      onPressed: _isLoading ? null : _signup,
      style: ElevatedButton.styleFrom(
        backgroundColor: AppColors.primaryPink,
        disabledBackgroundColor: AppColors.primaryPink.withOpacity(0.7),
        minimumSize: const Size(double.infinity, 56),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(14),
        ),
        elevation: 3,
        shadowColor: AppColors.primaryPink.withOpacity(0.3),
      ),
      child: _isLoading
          ? const SizedBox(
        height: 24,
        width: 24,
        child: CircularProgressIndicator(
          strokeWidth: 3,
          valueColor: AlwaysStoppedAnimation<Color>(AppColors.white),
        ),
      )
          : Text("S'inscrire", style: AppTextStyles.buttonText),
    );
  }

  Widget _buildLoginPrompt() {
    return Center(
      child: TextButton(
        onPressed: _navigateToLogin,
        style: TextButton.styleFrom(
          padding: const EdgeInsets.symmetric(vertical: 12.0),
        ),
        child: Text.rich(
          TextSpan(
            text: "Déjà un compte ? ",
            style: AppTextStyles.subtitle1.copyWith(fontSize: 15, color: AppColors.textSecondary),
            children: [
              TextSpan(
                text: 'Connexion',
                style: AppTextStyles.linkText.copyWith(fontSize: 15),
              ),
            ],
          ),
          textAlign: TextAlign.center,
        ),
      ),
    );
  }
}
