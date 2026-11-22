
import 'package:flutter/material.dart';
import 'package:easy_localization/easy_localization.dart';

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

  @override
  Widget build(BuildContext context) {
    final isDark =
        Theme.of(context).brightness == Brightness.dark;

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
              child: Container(
                width: 85,
                height: 85,
                decoration: BoxDecoration(
                  color: olive,
                  borderRadius: BorderRadius.circular(25),
                ),
                child: const Icon(
                  Icons.home_outlined,
                  color: Colors.white,
                  size: 45,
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

            const SizedBox(height: 40),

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
              color: isDark
                  ? const Color(0xFF30342E)
                  : Colors.white,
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
              color: isDark
                  ? const Color(0xFF30342E)
                  : Colors.white,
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

            const SizedBox(height: 40),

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
