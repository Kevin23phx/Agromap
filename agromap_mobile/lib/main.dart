import 'package:flutter/material.dart';
import 'constants/colors.dart';
import 'screens/login_screen.dart';

void main() {
  runApp(const BurkindiAgroMapApp());
}

class BurkindiAgroMapApp extends StatelessWidget {
  const BurkindiAgroMapApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'BURKINDI AGRO MAP',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: AppColors.primaryDark,
          primary: AppColors.primaryDark,
          secondary: AppColors.accentOrange,
        ),
        useMaterial3: true,
        fontFamily: 'Inter',
        scaffoldBackgroundColor: AppColors.cream,
        appBarTheme: const AppBarTheme(
          backgroundColor: AppColors.white,
          foregroundColor: AppColors.textPrimary,
          elevation: 0,
        ),
      ),
      home: const LoginScreen(),
    );
  }
}
