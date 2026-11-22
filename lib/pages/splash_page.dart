
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

import 'onboarding_page.dart';

class SplashPage extends StatefulWidget {
  final Function(bool) onThemeChanged;
  final bool isDark;

  const SplashPage({
    super.key,
    required this.onThemeChanged,
    required this.isDark,
  });

  @override
  State<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends State<SplashPage> {
  static const Color olive = Color(0xFF78866B);
  static const Color cream = Color(0xFFF7F3EC);

  @override
  void initState() {
    super.initState();

    Future.delayed(const Duration(seconds: 3), () {
      if (!mounted) return;

      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (context) => OnboardingPage(
            onThemeChanged: widget.onThemeChanged,
            isDark: widget.isDark,
          ),
        ),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: olive,
      body: SafeArea(
        child: Stack(
          children: [
            Positioned(
              top: -100,
              right: -100,
              child: Container(
                width: 280,
                height: 280,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: Colors.white.withValues(alpha: 0.12),
                    width: 35,
                  ),
                ),
              ),
            ),

            Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    width: 150,
                    height: 150,
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: cream,
                      borderRadius: BorderRadius.circular(32),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withValues(alpha: 0.12),
                          blurRadius: 25,
                          offset: const Offset(0, 12),
                        ),
                      ],
                    ),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(24),
                      child: Image.asset(
                        'assets/images/livia_logo.png.jpeg',
                        fit: BoxFit.contain,
                        errorBuilder: (context, error, stackTrace) {
                          return const Icon(
                            Icons.home_outlined,
                            size: 65,
                            color: olive,
                          );
                        },
                      ),
                    ),
                  )
                      .animate()
                      .fadeIn(duration: 800.ms)
                      .scale(
                    begin: const Offset(0.75, 0.75),
                    end: const Offset(1, 1),
                    duration: 800.ms,
                    curve: Curves.easeOutBack,
                  ),

                  const SizedBox(height: 32),

                  const Text(
                    'LIVIA HOME',
                    style: TextStyle(
                      fontSize: 34,
                      fontWeight: FontWeight.w700,
                      letterSpacing: 5,
                      color: Colors.white,
                    ),
                  )
                      .animate()
                      .fadeIn(
                    delay: 400.ms,
                    duration: 800.ms,
                  ),

                  const SizedBox(height: 12),

                  const Text(
                    'ELEVATE YOUR EVERYDAY',
                    style: TextStyle(
                      fontSize: 11,
                      letterSpacing: 3,
                      color: Color(0xFFECE9DF),
                    ),
                  )
                      .animate()
                      .fadeIn(
                    delay: 700.ms,
                    duration: 700.ms,
                  ),
                ],
              ),
            ),

            const Positioned(
              bottom: 35,
              left: 0,
              right: 0,
              child: Center(
                child: CircularProgressIndicator(
                  color: cream,
                  strokeWidth: 2,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
