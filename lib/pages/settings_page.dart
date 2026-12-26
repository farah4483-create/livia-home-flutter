
import 'package:flutter/material.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:provider/provider.dart';

import '../providers/auth_provider.dart';
import '../providers/settings_provider.dart';

import 'login_page.dart';

class SettingsPage extends StatelessWidget {
  final Function(bool) onThemeChanged;
  final bool isDark;

  const SettingsPage({
    super.key,
    required this.onThemeChanged,
    required this.isDark,
  });

  static const Color olive = Color(0xFF78866B);
  static const Color beige = Color(0xFFF7F3EC);

  Future<void> logout(BuildContext context) async {
    final auth = context.read<AuthProvider>();
    final settings = context.read<SettingsProvider>();

    if (auth.isLoading) return;

    final isArabic =
        context.locale.languageCode == 'ar';

    try {
      await auth.logout();

      if (!context.mounted) return;

      Navigator.of(context).pushAndRemoveUntil(
        MaterialPageRoute(
          builder: (_) => LoginPage(
            onThemeChanged: settings.changeTheme,
            isDark: settings.isDark,
          ),
        ),
            (route) => false,
      );
    } catch (e) {
      if (!context.mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            isArabic
                ? 'تعذر تسجيل الخروج، حاول مرة أخرى'
                : 'Logout failed. Please try again.',
          ),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final auth = context.watch<AuthProvider>();
    final settings = context.watch<SettingsProvider>();

    final isDark = settings.isDark;
    final isLoading = auth.isLoading;
    final user = auth.user;

    final isArabic =
        context.locale.languageCode == 'ar';

    final cardColor = isDark
        ? const Color(0xFF30342E)
        : Colors.white;

    return PopScope(
      canPop: !isLoading,

      child: Scaffold(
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

              // LIVIA HOME LOGO

              Center(
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(25),

                  child: Image.asset(
                    'assets/images/livia_logo.png.jpeg',
                    width: 100,
                    height: 100,
                    fit: BoxFit.contain,

                    errorBuilder:
                        (context, error, stackTrace) {
                      return const Icon(
                        Icons.home_outlined,
                        size: 80,
                        color: olive,
                      );
                    },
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

              // ACCOUNT SECTION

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
                        (isArabic
                            ? 'حسابي'
                            : 'My Account'),
                  ),

                  subtitle: Text(user?.email ?? ''),
                ),
              ),

              const SizedBox(height: 30),

              // APPEARANCE SECTION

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
                  value: settings.isDark,

                  onChanged: isLoading
                      ? null
                      : settings.changeTheme,

                  activeThumbColor: olive,

                  secondary: Icon(
                    isDark
                        ? Icons.dark_mode_outlined
                        : Icons.light_mode_outlined,
                    color: olive,
                  ),

                  title: Text('dark_mode'.tr()),

                  subtitle: Text(
                    'dark_mode_subtitle'.tr(),
                  ),
                ),
              ),

              const SizedBox(height: 30),

              // LANGUAGE SECTION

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
                    if (value != null && !isLoading) {
                      await settings.changeLanguage(
                        context,
                        value,
                      );
                    }
                  },

                  child: Column(
                    children: [
                      RadioListTile<String>(
                        enabled: !isLoading,

                        title: const Text('English'),

                        secondary: const Icon(
                          Icons.language,
                          color: olive,
                        ),

                        value: 'en',
                      ),

                      const Divider(height: 1),

                      RadioListTile<String>(
                        enabled: !isLoading,

                        title: const Text('العربية'),

                        secondary: const Icon(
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

              // LOGOUT BUTTON

              SizedBox(
                height: 55,

                child: OutlinedButton.icon(
                  onPressed: isLoading
                      ? null
                      : () => logout(context),

                  icon: isLoading
                      ? const SizedBox(
                    width: 20,
                    height: 20,

                    child: CircularProgressIndicator(
                      strokeWidth: 2,
                      color: olive,
                    ),
                  )
                      : const Icon(Icons.logout_rounded),

                  label: Text(
                    isLoading
                        ? isArabic
                        ? 'جاري تسجيل الخروج...'
                        : 'Logging out...'
                        : isArabic
                        ? 'تسجيل الخروج'
                        : 'Logout',
                  ),

                  style: OutlinedButton.styleFrom(
                    foregroundColor:
                    const Color(0xFFB94A48),

                    side: const BorderSide(
                      color: Color(0xFFB94A48),
                    ),

                    shape: RoundedRectangleBorder(
                      borderRadius:
                      BorderRadius.circular(15),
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
      ),
    );
  }
}
