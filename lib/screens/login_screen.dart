import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart'; // Assurez-vous que GoRouter est configuré
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter_animate/flutter_animate.dart';
// import 'signup_screen.dart'; // Si vous n'utilisez pas GoRouter pour cela

// --- Réutiliser les constantes de thème définies précédemment ---
// (AppColors, AppTextStyles)
// Si elles ne sont pas dans ce fichier, importez-les.
// Pour l'exemple, je vais les redéfinir ici de manière concise.

class AppColors {
  static const Color primaryPink = Color(0xFFEC5C8B); // Rose du PRD
  static const Color accentPink = Color(0xFFF06292); // Un autre rose
  static const Color background = Color(0xFFFFF4F2); // Rose très clair/crème du PRD
  static const Color textFieldFill = Colors.white;
  static const Color textPrimary = Color(0xFF333333); // Plus sombre que black54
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

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  bool _obscureText = true;
  bool _isLoading = false;

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _togglePasswordVisibility() {
    setState(() {
      _obscureText = !_obscureText;
    });
  }

  Future<void> _login() async {
    if (_formKey.currentState?.validate() ?? false) {
      setState(() => _isLoading = true);
      // Simuler un appel réseau
      await Future.delayed(const Duration(seconds: 2));
      // Logique de connexion ici
      // Exemple: context.go('/home'); ou afficher une erreur
      print('Email: ${_emailController.text}');
      print('Password: ${_passwordController.text}');
      setState(() => _isLoading = false);

      // Pour l'instant, naviguons vers une page placeholder ou home
      // context.go('/dashboard'); // Si vous avez une route dashboard
    }
  }

  void _navigateToSignUp() {
    // Utiliser GoRouter si configuré, sinon MaterialPageRoute
    context.go('/signup');
    // Navigator.push(
    //   context,
    //   MaterialPageRoute(builder: (_) => const SignupScreen()),
    // );
  }

  void _navigateToPasswordRecovery() {
    // context.go('/forgot-password');
    print('Forgot password tapped');
  }

  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 28.0),
          child: ConstrainedBox(
            constraints: BoxConstraints(minHeight: screenHeight - MediaQuery.of(context).padding.top - MediaQuery.of(context).padding.bottom),
            child: IntrinsicHeight( // Pour que le Column prenne la hauteur minimale nécessaire
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 60),
                    _buildHeader(),
                    const SizedBox(height: 40),
                    _buildEmailField(),
                    const SizedBox(height: 20),
                    _buildPasswordField(),
                    const SizedBox(height: 15),
                    _buildForgotPasswordButton(),
                    const Spacer(), // Pousse le contenu suivant vers le bas
                    _buildLoginButton(),
                    const SizedBox(height: 20),
                    _buildSignUpPrompt(),
                    const SizedBox(height: 30), // Espace en bas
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
          'Connexion',
          style: AppTextStyles.headline1,
        ),
        const SizedBox(height: 12),
        Text(
          'Heureux de vous revoir 💖',
          style: AppTextStyles.subtitle1,
        ),
      ],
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
        if (!RegExp(r"^[a-zA-Z0-9.]+@[a-zA-Z0-9]+\.[a-zA-Z]+").hasMatch(value)) {
          return 'Veuillez entrer un email valide';
        }
        return null;
      },
    );
  }

  Widget _buildPasswordField() {
    return TextFormField(
      controller: _passwordController,
      obscureText: _obscureText,
      style: AppTextStyles.inputTextStyle,
      decoration: _inputDecoration(
        hintText: 'Mot de passe',
        prefixIcon: Icons.lock_outline,
        suffixIcon: IconButton(
          icon: Icon(
            _obscureText ? Icons.visibility_off_outlined : Icons.visibility_outlined,
            color: AppColors.textSecondary,
          ),
          onPressed: _togglePasswordVisibility,
        ),
      ),
      validator: (value) {
        if (value == null || value.isEmpty) {
          return 'Veuillez entrer votre mot de passe';
        }
        // Vous pouvez ajouter d'autres validations (longueur minimale, etc.)
        return null;
      },
    );
  }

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
        borderSide: BorderSide.none, // Pas de bordure par défaut
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: BorderSide(color: AppColors.background.withOpacity(0.5), width: 1.0), // Bordure subtile
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: BorderSide(color: AppColors.primaryPink, width: 1.5), // Bordure focus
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

  Widget _buildForgotPasswordButton() {
    return Align(
      alignment: Alignment.centerRight,
      child: TextButton(
        onPressed: _navigateToPasswordRecovery,
        style: TextButton.styleFrom(padding: const EdgeInsets.symmetric(vertical: 8.0)),
        child: Text(
          'Mot de passe oublié ?',
          style: AppTextStyles.linkText.copyWith(fontSize: 14),
        ),
      ),
    );
  }

  Widget _buildLoginButton() {
    return ElevatedButton(
      onPressed: _isLoading ? null : () { context.go('/couple'); },
      style: ElevatedButton.styleFrom(
        backgroundColor: AppColors.primaryPink,
        disabledBackgroundColor: AppColors.primaryPink.withOpacity(0.7),
        minimumSize: const Size(double.infinity, 56), // Bonne hauteur cliquable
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
          : Text('Se connecter', style: AppTextStyles.buttonText),
    );
  }

  Widget _buildSignUpPrompt() {
    return Center(
      child: TextButton(
        onPressed: _navigateToSignUp,
        style: TextButton.styleFrom(
          padding: const EdgeInsets.symmetric(vertical: 12.0),
        ),
        child: Text.rich(
          TextSpan(
            text: "Vous n'avez pas encore de compte ? ",
            style: AppTextStyles.subtitle1.copyWith(fontSize: 15, color: AppColors.textSecondary),
            children: [
              TextSpan(
                text: 'Inscription',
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

