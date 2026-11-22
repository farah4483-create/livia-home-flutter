
import 'package:flutter/material.dart';
import 'package:easy_localization/easy_localization.dart';

import '../widgets/app_button.dart';
import '../widgets/app_text_field.dart';
import 'home_page.dart';

class SignupPage extends StatefulWidget {
  final Function(bool) onThemeChanged;
  final bool isDark;

  const SignupPage({
    super.key,
    required this.onThemeChanged,
    required this.isDark,
  });

  @override
  State<SignupPage> createState() => _SignupPageState();
}

class _SignupPageState extends State<SignupPage> {
  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final confirmPasswordController = TextEditingController();

  static const Color olive = Color(0xFF78866B);
  static const Color beige = Color(0xFFF7F3EC);
  static const Color dark = Color(0xFF3D3935);

  @override
  void dispose() {
    nameController.dispose();
    emailController.dispose();
    passwordController.dispose();
    confirmPasswordController.dispose();
    super.dispose();
  }

  void createAccount() {
    // UI only: no real account is created.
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

  @override
  Widget build(BuildContext context) {
    final isDarkTheme =
        Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: isDarkTheme ? null : beige,
      appBar: AppBar(
        backgroundColor: isDarkTheme ? null : beige,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_rounded),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(
            horizontal: 28,
            vertical: 20,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Container(
                  width: 72,
                  height: 72,
                  decoration: BoxDecoration(
                    color: olive,
                    borderRadius: BorderRadius.circular(22),
                  ),
                  child: const Icon(
                    Icons.home_outlined,
                    size: 38,
                    color: Colors.white,
                  ),
                ),
              ),

              const SizedBox(height: 18),

              const Center(
                child: Text(
                  'LIVIA HOME',
                  style: TextStyle(
                    fontSize: 23,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 4,
                  ),
                ),
              ),

              const SizedBox(height: 35),

              Text(
                'create_account'.tr(),
                style: TextStyle(
                  fontSize: 29,
                  fontWeight: FontWeight.bold,
                  color: isDarkTheme ? Colors.white : dark,
                ),
              ),

              const SizedBox(height: 8),

              Text(
                'signup_subtitle'.tr(),
                style: TextStyle(
                  fontSize: 15,
                  color: isDarkTheme
                      ? Colors.white70
                      : const Color(0xFF8A8279),
                ),
              ),

              const SizedBox(height: 30),

              AppTextField(
                label: 'full_name'.tr(),
                hint: 'name_hint'.tr(),
                icon: Icons.person_outline,
                controller: nameController,
              ),

              const SizedBox(height: 18),

              AppTextField(
                label: 'email'.tr(),
                hint: 'email_hint'.tr(),
                icon: Icons.mail_outline,
                controller: emailController,
                keyboardType: TextInputType.emailAddress,
              ),

              const SizedBox(height: 18),

              AppTextField(
                label: 'password'.tr(),
                hint: 'password_hint'.tr(),
                icon: Icons.lock_outline,
                controller: passwordController,
                isPassword: true,
              ),

              const SizedBox(height: 18),

              AppTextField(
                label: 'confirm_password'.tr(),
                hint: 'confirm_password_hint'.tr(),
                icon: Icons.lock_reset_outlined,
                controller: confirmPasswordController,
                isPassword: true,
              ),

              const SizedBox(height: 30),

              AppButton(
                text: 'create_account'.tr(),
                icon: Icons.arrow_forward_rounded,
                onPressed: createAccount,
              ),

              const SizedBox(height: 25),

              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    'already_account'.tr(),
                    style: TextStyle(
                      color: isDarkTheme
                          ? Colors.white70
                          : const Color(0xFF8A8279),
                    ),
                  ),
                  TextButton(
                    onPressed: () => Navigator.pop(context),
                    child: Text(
                      'login'.tr(),
                      style: const TextStyle(
                        color: olive,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 25),
            ],
          ),
        ),
      ),
    );
  }
}
