import 'package:flutter/material.dart';
import 'package:tesla_app/pages/HomePage.dart';
import 'package:tesla_app/pages/proposer_page.dart';
import 'SplashScreen.dart';
import 'OnboardingScreen.dart';
import 'signup_screen.dart';
import 'LoginPage.dart';

const Color kPrimaryColor = Color(0xFF5A2DCC);
const Color kLightViolet = Color(0xFFEDE7FF);

void main() {
  runApp(const TeslaApp());
}

class TeslaApp extends StatelessWidget {
  const TeslaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Tesla',
      theme: ThemeData(
        useMaterial3: true,
        fontFamily: 'Roboto',
        scaffoldBackgroundColor: Colors.white,
        colorScheme: ColorScheme.fromSeed(seedColor: kPrimaryColor),
      ),
      initialRoute: '/splash',
      routes: {
        '/splash': (context) => const SplashScreen(),
        '/onboarding': (context) => const OnboardingScreen(),
        '/signup': (context) => const SignupScreen(),
        '/login': (context) => const LoginPage(),
        '/home': (context) => const HomePage(),
        '/colis': (context) => const ColisPage(),
        '/profil': (context) => const ProposerServicePage(),



      },
    );
  }
}
