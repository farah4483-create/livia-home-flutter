
import 'package:flutter/material.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:provider/provider.dart';

import 'firebase_options.dart';
import 'pages/splash_page.dart';

import 'providers/product_provider.dart';
import 'providers/auth_provider.dart';
import 'providers/settings_provider.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await EasyLocalization.ensureInitialized();

  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  runApp(
    EasyLocalization(
      supportedLocales: const [
        Locale('en'),
        Locale('ar'),
      ],
      path: 'assets/translations',
      fallbackLocale: const Locale('en'),

      child: MultiProvider(
        providers: [
          ChangeNotifierProvider(
            create: (_) => ProductProvider(),
          ),

          ChangeNotifierProvider(
            create: (_) => AuthProvider(),
          ),

          ChangeNotifierProvider(
            create: (_) => SettingsProvider(),
          ),
        ],

        child: const MyApp(),
      ),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final settings = context.watch<SettingsProvider>();

    return MaterialApp(
      debugShowCheckedModeBanner: false,

      title: 'LIVIA HOME',

      locale: context.locale,

      supportedLocales: context.supportedLocales,

      localizationsDelegates:
      context.localizationDelegates,

      themeMode: settings.themeMode,

      theme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: Colors.pink,
        brightness: Brightness.light,
      ),

      darkTheme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: Colors.pink,
        brightness: Brightness.dark,
      ),

      home: SplashPage(
        onThemeChanged: settings.changeTheme,
        isDark: settings.isDark,
      ),
    );
  }
}
