
import 'package:flutter/material.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:flutter/foundation.dart';

import 'login_page.dart';

class SettingsPage extends StatefulWidget {
  final Function(bool) onThemeChanged;
  final bool isDark;

  const SettingsPage({
    super.key,
    required this.onThemeChanged,
    required this.isDark,
  });

  @override
  State<SettingsPage> createState() => _SettingsPageState();
}

class _SettingsPageState extends State<SettingsPage> {
  static const Color olive = Color(0xFF78866B);
  static const Color beige = Color(0xFFF7F3EC);

  bool isLoading = false;

  Future<void> logout() async {
    if (isLoading) return;

    final isArabic = context.locale.languageCode == 'ar';

    setState(() => isLoading = true);

    try {
      final user = FirebaseAuth.instance.currentUser;

      final isGoogleUser = user?.providerData.any(
            (provider) => provider.providerId == 'google.com',
      ) ?? false;

      if (!kIsWeb && isGoogleUser) {
        await GoogleSignIn.instance.initialize();
        await GoogleSignIn.instance.signOut();
      }

      await FirebaseAuth.instance.signOut();

      if (!mounted) return;

      Navigator.of(context).pushAndRemoveUntil(
        MaterialPageRoute(
          builder: (_) => LoginPage(
            onThemeChanged: widget.onThemeChanged,
            isDark: Theme.of(context).brightness ==
                Brightness.dark,
          ),
        ),
            (route) => false,
      );
    } catch (e) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            isArabic
                ? 'تعذر تسجيل الخروج، حاول مرة أخرى'
                : 'Logout failed. Please try again.',
          ),
        ),
      );
    } finally {
      if (mounted) {
        setState(() => isLoading = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final isDark =
        Theme.of(context).brightness == Brightness.dark;

    final isArabic =
        context.locale.languageCode == 'ar';

    final cardColor = isDark
        ? const Color(0xFF30342E)
        : Colors.white;

    final user = FirebaseAuth.instance.currentUser;

    return Scaffold(
      backgroundColor:
      isDark ? const Color(0xFF20231F) : beige,

      appBar: AppBar(
        backgroundColor:
        isDark ? const Color(0xFF20231F) : beige,
        title: Text('settings'.tr()),
        centerTitle: true,
      ),

      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(22),
          children: [
            const SizedBox(height: 20),

            Center(
              child: ClipRRect(
                borderRadius: BorderRadius.circular(25),
                child: Image.asset(
                  'assets/images/livia_logo.png.jpeg',
                  width: 100,
                  height: 100,
                  fit: BoxFit.contain,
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
                  letterSpacing: 3,
                ),
              ),
            ),

            const SizedBox(height: 8),

            Center(
              child: Text(
                'settings_subtitle'.tr(),
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: isDark
                      ? Colors.white70
                      : Colors.black54,
                ),
              ),
            ),

            const SizedBox(height: 30),

            Text(
              isArabic ? 'الحساب' : 'Account',
              style: const TextStyle(
                color: olive,
                fontWeight: FontWeight.bold,
                fontSize: 16,
              ),
            ),

            const SizedBox(height: 12),

            Card(
              elevation: 0,
              color: cardColor,
              child: ListTile(
                leading: const Icon(
                  Icons.person_outline,
                  color: olive,
                ),
                title: Text(
                  user?.displayName ??
                      (isArabic ? 'حسابي' : 'My Account'),
                ),
                subtitle: Text(user?.email ?? ''),
              ),
            ),

            const SizedBox(height: 30),

            Text(
              'appearance'.tr(),
              style: const TextStyle(
                color: olive,
                fontWeight: FontWeight.bold,
                fontSize: 16,
              ),
            ),

            const SizedBox(height: 12),

            Card(
              elevation: 0,
              color: cardColor,
              child: SwitchListTile(
                value: isDark,
                onChanged: widget.onThemeChanged,
                activeThumbColor: olive,
                secondary: Icon(
                  isDark
                      ? Icons.dark_mode_outlined
                      : Icons.light_mode_outlined,
                  color: olive,
                ),
                title: Text('dark_mode'.tr()),
                subtitle: Text('dark_mode_subtitle'.tr()),
              ),
            ),

            const SizedBox(height: 30),

            Text(
              'language'.tr(),
              style: const TextStyle(
                color: olive,
                fontWeight: FontWeight.bold,
                fontSize: 16,
              ),
            ),

            const SizedBox(height: 12),

            Card(
              elevation: 0,
              color: cardColor,
              child: RadioGroup<String>(
                groupValue: context.locale.languageCode,
                onChanged: (value) async {
                  if (value != null) {
                    await context.setLocale(Locale(value));
                  }
                },
                child: const Column(
                  children: [
                    RadioListTile<String>(
                      title: Text('English'),
                      secondary: Icon(
                        Icons.language,
                        color: olive,
                      ),
                      value: 'en',
                    ),

                    Divider(height: 1),

                    RadioListTile<String>(
                      title: Text('العربية'),
                      secondary: Icon(
                        Icons.translate,
                        color: olive,
                      ),
                      value: 'ar',
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 30),

            SizedBox(
              height: 55,
              child: OutlinedButton.icon(
                onPressed: isLoading ? null : logout,
                icon: isLoading
                    ? const SizedBox(
                  width: 20,
                  height: 20,
                  child: CircularProgressIndicator(
                    strokeWidth: 2,
                  ),
                )
                    : const Icon(Icons.logout_rounded),
                label: Text(
                  isArabic ? 'تسجيل الخروج' : 'Logout',
                ),
                style: OutlinedButton.styleFrom(
                  foregroundColor: const Color(0xFFB94A48),
                  side: const BorderSide(
                    color: Color(0xFFB94A48),
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(15),
                  ),
                ),
              ),
            ),

            const SizedBox(height: 35),

            Center(
              child: Text(
                'LIVIA HOME • VERSION 1.0',
                style: TextStyle(
                  fontSize: 11,
                  letterSpacing: 1.5,
                  color: isDark
                      ? Colors.white54
                      : Colors.black45,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
