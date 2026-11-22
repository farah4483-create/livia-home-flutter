
import 'package:flutter/material.dart';
import 'package:introduction_screen/introduction_screen.dart';

import 'login_page.dart';

class OnboardingPage extends StatelessWidget {
  final Function(bool) onThemeChanged;
  final bool isDark;

  const OnboardingPage({
    super.key,
    required this.onThemeChanged,
    required this.isDark,
  });

  static const Color olive = Color(0xFF78866B);
  static const Color beige = Color(0xFFF7F3EC);
  static const Color dark = Color(0xFF3D3935);

  void openLogin(BuildContext context) {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (_) => LoginPage(
          onThemeChanged: onThemeChanged,
          isDark: isDark,
        ),
      ),
    );
  }

  Widget buildIllustration(
      IconData icon,
      Color background,
      Color iconColor,
      ) {
    return Center(
      child: Container(
        width: 245,
        height: 245,
        decoration: BoxDecoration(
          color: background,
          borderRadius: BorderRadius.circular(55),
        ),
        child: Icon(
          icon,
          size: 115,
          color: iconColor,
        ),
      ),
    );
  }

  PageDecoration pageDecoration() {
    return const PageDecoration(
      titleTextStyle: TextStyle(
        fontSize: 28,
        fontWeight: FontWeight.bold,
        color: dark,
      ),
      bodyTextStyle: TextStyle(
        fontSize: 16,
        height: 1.6,
        color: Color(0xFF80776E),
      ),
      imagePadding: EdgeInsets.only(top: 70),
      titlePadding: EdgeInsets.only(top: 30, bottom: 15),
      bodyPadding: EdgeInsets.symmetric(horizontal: 25),
      pageColor: beige,
      imageFlex: 3,
      bodyFlex: 2,
    );
  }

  @override
  Widget build(BuildContext context) {
    return IntroductionScreen(
      globalBackgroundColor: beige,

      pages: [
        PageViewModel(
          title: 'Welcome to Livia Home',
          body:
          'Discover elegant home essentials designed to make every space feel special.',
          image: buildIllustration(
            Icons.chair_alt_outlined,
            const Color(0xFFE5EBDD),
            olive,
          ),
          decoration: pageDecoration(),
        ),

        PageViewModel(
          title: 'Style Your Home',
          body:
          'Explore beautiful kitchenware, home decor and everyday essentials.',
          image: buildIllustration(
            Icons.kitchen_outlined,
            const Color(0xFFF0E1D1),
            const Color(0xFFB48B69),
          ),
          decoration: pageDecoration(),
        ),

        PageViewModel(
          title: 'Shop With Ease',
          body:
          'Find your favorite pieces and enjoy a simple, comfortable shopping experience.',
          image: buildIllustration(
            Icons.shopping_bag_outlined,
            const Color(0xFFE5EBDD),
            olive,
          ),
          decoration: pageDecoration(),
        ),
      ],

      showSkipButton: true,
      showNextButton: true,
      showDoneButton: true,

      skip: const Text(
        'Skip',
        style: TextStyle(
          color: dark,
          fontWeight: FontWeight.w500,
        ),
      ),

      next: const Icon(
        Icons.arrow_forward_rounded,
        color: olive,
      ),

      done: const Text(
        'Get Started',
        style: TextStyle(
          color: olive,
          fontWeight: FontWeight.bold,
        ),
      ),

      onSkip: () => openLogin(context),
      onDone: () => openLogin(context),

      dotsDecorator: DotsDecorator(
        size: const Size(8, 8),
        activeSize: const Size(24, 8),
        color: olive.withValues(alpha: 0.25),
        activeColor: olive,
        activeShape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10),
        ),
      ),

      controlsPadding: const EdgeInsets.all(20),
      curve: Curves.easeInOut,
    );
  }
}
