
import 'package:flutter/material.dart';
import 'package:easy_localization/easy_localization.dart';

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

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  void openHome() {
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

              // LIVIA HOME LOGO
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
                    color: isDarkTheme
                        ? Colors.white
                        : dark,
                  ),
                ),
              ),

              const SizedBox(height: 48),

              Text(
                'welcome_back'.tr(),
                style: TextStyle(
                  fontSize: 30,
                  fontWeight: FontWeight.bold,
                  color: isDarkTheme
                      ? Colors.white
                      : dark,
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

              AppButton(
                text: 'login'.tr(),
                icon: Icons.arrow_forward_rounded,
                onPressed: openHome,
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
                    onPressed: openSignUp,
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

