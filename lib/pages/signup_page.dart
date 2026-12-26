
import 'package:flutter/material.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:firebase_auth/firebase_auth.dart' hide AuthProvider;
import 'package:provider/provider.dart';

import '../providers/auth_provider.dart';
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

  bool get isLoading =>
      context.read<AuthProvider>().isLoading;

  @override
  void dispose() {
    nameController.dispose();
    emailController.dispose();
    passwordController.dispose();
    confirmPasswordController.dispose();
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

    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(
        builder: (_) => HomePage(
          onThemeChanged: widget.onThemeChanged,
          isDark: widget.isDark,
        ),
      ),
          (route) => false,
    );
  }

  Future<void> createAccount() async {
    if (isLoading) return;

    final ar = context.locale.languageCode == 'ar';

    final name = nameController.text.trim();
    final email = emailController.text.trim();
    final password = passwordController.text;
    final confirmPassword =
        confirmPasswordController.text;

    if (name.isEmpty ||
        email.isEmpty ||
        password.isEmpty ||
        confirmPassword.isEmpty) {
      showMessage(
        ar
            ? 'الرجاء تعبئة جميع الحقول'
            : 'Please fill in all fields',
      );
      return;
    }

    if (!RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$')
        .hasMatch(email)) {
      showMessage(
        ar
            ? 'البريد الإلكتروني غير صحيح'
            : 'Invalid email address',
      );
      return;
    }

    if (password.length < 6) {
      showMessage(
        ar
            ? 'كلمة المرور يجب أن تكون 6 أحرف على الأقل'
            : 'Password must be at least 6 characters',
      );
      return;
    }

    if (password != confirmPassword) {
      showMessage(
        ar
            ? 'كلمتا المرور غير متطابقتين'
            : 'Passwords do not match',
      );
      return;
    }

    try {
      await context.read<AuthProvider>().createAccount(
        name,
        email,
        password,
      );

      if (!mounted) return;

      showMessage(
        ar
            ? 'تم إنشاء الحساب بنجاح'
            : 'Account created successfully',
      );

      openHome();

    } on FirebaseAuthException catch (e) {
      if (!mounted) return;

      String message;

      switch (e.code) {
        case 'email-already-in-use':
          message = ar
              ? 'البريد الإلكتروني مستخدم بالفعل'
              : 'Email is already registered';
          break;

        case 'invalid-email':
          message = ar
              ? 'البريد الإلكتروني غير صحيح'
              : 'Invalid email address';
          break;

        case 'weak-password':
          message = ar
              ? 'كلمة المرور ضعيفة'
              : 'Password is too weak';
          break;

        case 'network-request-failed':
          message = ar
              ? 'تحققي من الاتصال بالإنترنت'
              : 'Check your internet connection';
          break;

        case 'operation-not-allowed':
          message = ar
              ? 'التسجيل بالبريد الإلكتروني غير مفعل'
              : 'Email registration is not enabled';
          break;

        default:
          message = ar
              ? 'تعذر إكمال التسجيل، حاولي مجدداً'
              : 'Unable to complete registration. Try again.';
      }

      showMessage(message);

    } catch (e) {
      if (!mounted) return;

      showMessage(
        ar
            ? 'حدث خطأ غير متوقع'
            : 'An unexpected error occurred',
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final isLoading =
        context.watch<AuthProvider>().isLoading;

    final isDarkTheme =
        Theme.of(context).brightness == Brightness.dark;

    final ar = context.locale.languageCode == 'ar';

    return PopScope(
      canPop: !isLoading,
      child: Scaffold(
        backgroundColor:
        isDarkTheme ? const Color(0xFF20231F) : beige,

        appBar: AppBar(
          backgroundColor:
          isDarkTheme ? const Color(0xFF20231F) : beige,

          elevation: 0,

          leading: IconButton(
            icon: const Icon(Icons.arrow_back_rounded),

            onPressed: isLoading
                ? null
                : () => Navigator.pop(context),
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

                // LIVIA HOME LOGO

                Center(
                  child: Container(
                    width: 100,
                    height: 100,
                    padding: const EdgeInsets.all(7),

                    decoration: BoxDecoration(
                      color: beige,
                      borderRadius: BorderRadius.circular(24),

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
                      borderRadius: BorderRadius.circular(18),

                      child: Image.asset(
                        'assets/images/livia_logo.png.jpeg',
                        fit: BoxFit.contain,

                        errorBuilder:
                            (context, error, stackTrace) {
                          return const Icon(
                            Icons.home_outlined,
                            size: 42,
                            color: olive,
                          );
                        },
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 18),

                Center(
                  child: Text(
                    'LIVIA HOME',

                    style: TextStyle(
                      fontSize: 23,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 4,
                      color: isDarkTheme ? Colors.white : dark,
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

                // FULL NAME

                AppTextField(
                  label: 'full_name'.tr(),
                  hint: 'name_hint'.tr(),
                  icon: Icons.person_outline,
                  controller: nameController,
                ),

                const SizedBox(height: 18),

                // EMAIL

                AppTextField(
                  label: 'email'.tr(),
                  hint: 'email_hint'.tr(),
                  icon: Icons.mail_outline,
                  controller: emailController,
                  keyboardType: TextInputType.emailAddress,
                ),

                const SizedBox(height: 18),

                // PASSWORD

                AppTextField(
                  label: 'password'.tr(),
                  hint: 'password_hint'.tr(),
                  icon: Icons.lock_outline,
                  controller: passwordController,
                  isPassword: true,
                ),

                const SizedBox(height: 18),

                // CONFIRM PASSWORD

                AppTextField(
                  label: 'confirm_password'.tr(),
                  hint: 'confirm_password_hint'.tr(),
                  icon: Icons.lock_reset_outlined,
                  controller: confirmPasswordController,
                  isPassword: true,
                ),

                const SizedBox(height: 30),

                // CREATE ACCOUNT BUTTON

                if (isLoading)
                  const Center(
                    child: CircularProgressIndicator(
                      color: olive,
                    ),
                  )
                else
                  AppButton(
                    text: 'create_account'.tr(),
                    icon: Icons.arrow_forward_rounded,
                    onPressed: createAccount,
                  ),

                if (isLoading) ...[
                  const SizedBox(height: 12),

                  Center(
                    child: Text(
                      ar
                          ? 'جاري إنشاء الحساب...'
                          : 'Creating your account...',

                      style: const TextStyle(
                        color: olive,
                        fontSize: 14,
                      ),
                    ),
                  ),
                ],

                const SizedBox(height: 25),

                // LOGIN LINK

                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Flexible(
                      child: Text(
                        'already_account'.tr(),

                        style: TextStyle(
                          color: isDarkTheme
                              ? Colors.white70
                              : const Color(0xFF8A8279),
                        ),
                      ),
                    ),

                    TextButton(
                      onPressed: isLoading
                          ? null
                          : () => Navigator.pop(context),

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

                const SizedBox(height: 20),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
