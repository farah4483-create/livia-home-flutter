
import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';

import '../widgets/app_button.dart';
import '../widgets/app_text_field.dart';
import 'signup_page.dart';
import 'home_page.dart';

class LoginPage extends StatefulWidget {
  final Function(bool) onThemeChanged;
  final bool isDark;

  const LoginPage({
    super.key,
    required this.onThemeChanged,
    required this.isDark,
  });

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  static const Color olive = Color(0xFF78866B);
  static const Color beige = Color(0xFFF7F3EC);
  static const Color dark = Color(0xFF3D3935);

  static Future<void>? googleInitialization;

  bool isLoading = false;

  bool get isArabic => context.locale.languageCode == 'ar';

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  void showMessage(String message) {
    if (!mounted) return;

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: olive,
      ),
    );
  }

  void openHome() {
    if (!mounted) return;

    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (_) => HomePage(
          onThemeChanged: widget.onThemeChanged,
          isDark: widget.isDark,
        ),
      ),
    );
  }

  void openSignUp() {
    if (isLoading) return;

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => SignupPage(
          onThemeChanged: widget.onThemeChanged,
          isDark: widget.isDark,
        ),
      ),
    );
  }

  Future<void> loginWithEmail() async {
    if (isLoading) return;

    final email = emailController.text.trim();
    final password = passwordController.text;

    if (email.isEmpty || password.isEmpty) {
      showMessage(
        isArabic
            ? 'الرجاء إدخال البريد الإلكتروني وكلمة المرور'
            : 'Please enter your email and password',
      );
      return;
    }

    setState(() => isLoading = true);

    try {
      await FirebaseAuth.instance.signInWithEmailAndPassword(
        email: email,
        password: password,
      );

      openHome();
    } on FirebaseAuthException catch (e) {
      if (!mounted) return;

      String message;

      switch (e.code) {
        case 'invalid-email':
          message = isArabic
              ? 'البريد الإلكتروني غير صحيح'
              : 'Invalid email address';
          break;

        case 'user-not-found':
        case 'wrong-password':
        case 'invalid-credential':
          message = isArabic
              ? 'البريد الإلكتروني أو كلمة المرور غير صحيحة'
              : 'Incorrect email or password';
          break;

        case 'network-request-failed':
          message = isArabic
              ? 'تحققي من الاتصال بالإنترنت'
              : 'Check your internet connection';
          break;

        default:
          message = e.message ?? 'Login failed';
      }

      showMessage(message);
    } catch (e) {
      showMessage(e.toString());
    } finally {
      if (mounted) {
        setState(() => isLoading = false);
      }
    }
  }

  Future<void> loginWithGoogle() async {
    if (isLoading) return;

    setState(() => isLoading = true);

    try {
      if (kIsWeb) {
        final provider = GoogleAuthProvider();

        await FirebaseAuth.instance.signInWithPopup(
          provider,
        );
      } else {
        final googleSignIn = GoogleSignIn.instance;

        googleInitialization ??= googleSignIn.initialize();

        await googleInitialization;

        final GoogleSignInAccount googleUser =
        await googleSignIn.authenticate();

        final googleAuth = googleUser.authentication;

        final credential = GoogleAuthProvider.credential(
          idToken: googleAuth.idToken,
        );

        await FirebaseAuth.instance.signInWithCredential(
          credential,
        );
      }

      openHome();
    } on GoogleSignInException catch (e) {
      if (e.code != GoogleSignInExceptionCode.canceled) {
        showMessage(e.toString());
      }
    } on FirebaseAuthException catch (e) {
      showMessage(e.message ?? 'Google login failed');
    } catch (e) {
      showMessage(e.toString());
    } finally {
      if (mounted) {
        setState(() => isLoading = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final isDarkTheme =
        Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      backgroundColor:
      isDarkTheme ? const Color(0xFF20231F) : beige,

      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(
            horizontal: 28,
            vertical: 30,
          ),

          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 35),

              Center(
                child: Container(
                  width: 110,
                  height: 110,
                  padding: const EdgeInsets.all(7),
                  decoration: BoxDecoration(
                    color: beige,
                    borderRadius: BorderRadius.circular(26),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withValues(
                          alpha: 0.08,
                        ),
                        blurRadius: 18,
                        offset: const Offset(0, 8),
                      ),
                    ],
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(20),
                    child: Image.asset(
                      'assets/images/livia_logo.png.jpeg',
                      width: 96,
                      height: 96,
                      fit: BoxFit.contain,
                      errorBuilder: (context, error, stackTrace) {
                        return const Icon(
                          Icons.home_outlined,
                          size: 48,
                          color: olive,
                        );
                      },
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 20),

              Center(
                child: Text(
                  'LIVIA HOME',
                  style: TextStyle(
                    fontSize: 25,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 4,
                    color: isDarkTheme ? Colors.white : dark,
                  ),
                ),
              ),

              const SizedBox(height: 48),

              Text(
                'welcome_back'.tr(),
                style: TextStyle(
                  fontSize: 30,
                  fontWeight: FontWeight.bold,
                  color: isDarkTheme ? Colors.white : dark,
                ),
              ),

              const SizedBox(height: 8),

              Text(
                'login_subtitle'.tr(),
                style: TextStyle(
                  fontSize: 15,
                  color: isDarkTheme
                      ? Colors.white70
                      : const Color(0xFF8A8279),
                ),
              ),

              const SizedBox(height: 35),

              AppTextField(
                label: 'email'.tr(),
                hint: 'email_hint'.tr(),
                icon: Icons.mail_outline,
                controller: emailController,
                keyboardType: TextInputType.emailAddress,
              ),

              const SizedBox(height: 22),

              AppTextField(
                label: 'password'.tr(),
                hint: 'password_hint'.tr(),
                icon: Icons.lock_outline,
                controller: passwordController,
                isPassword: true,
              ),

              const SizedBox(height: 35),

              if (isLoading)
                const Center(
                  child: CircularProgressIndicator(
                    color: olive,
                  ),
                )
              else
                AppButton(
                  text: 'login'.tr(),
                  icon: Icons.arrow_forward_rounded,
                  onPressed: loginWithEmail,
                ),

              const SizedBox(height: 25),

              Row(
                children: [
                  const Expanded(child: Divider()),
                  Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 15,
                    ),
                    child: Text(
                      isArabic ? 'أو' : 'OR',
                      style: const TextStyle(color: olive),
                    ),
                  ),
                  const Expanded(child: Divider()),
                ],
              ),

              const SizedBox(height: 20),

              SizedBox(
                width: double.infinity,
                height: 55,
                child: OutlinedButton(
                  onPressed: isLoading ? null : loginWithGoogle,
                  style: OutlinedButton.styleFrom(
                    backgroundColor: isDarkTheme
                        ? const Color(0xFF2C302A)
                        : Colors.white,
                    foregroundColor:
                    isDarkTheme ? Colors.white : dark,
                    side: const BorderSide(color: olive),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(15),
                    ),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Text(
                        'G',
                        style: TextStyle(
                          fontSize: 25,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF4285F4),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Flexible(
                        child: Text(
                          isArabic
                              ? 'المتابعة باستخدام Google'
                              : 'Continue with Google',
                          style: const TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 30),

              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Flexible(
                    child: Text(
                      'no_account'.tr(),
                      style: TextStyle(
                        color: isDarkTheme
                            ? Colors.white70
                            : const Color(0xFF8A8279),
                      ),
                    ),
                  ),
                  TextButton(
                    onPressed: isLoading ? null : openSignUp,
                    child: Text(
                      'signup'.tr(),
                      style: const TextStyle(
                        color: olive,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 25),

              Center(
                child: Text(
                  'ELEVATE YOUR EVERYDAY',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 10,
                    letterSpacing: 2,
                    color: isDarkTheme
                        ? Colors.white54
                        : const Color(0xFFB0A79C),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
