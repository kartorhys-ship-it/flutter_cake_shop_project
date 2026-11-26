import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import 'app_theme.dart';
import 'splash_screen_ui.dart';

void main() {
  GoogleFonts.config.allowRuntimeFetching = false;
  runApp(const CakeShopApp());
}

class CakeShopApp extends StatelessWidget {
  const CakeShopApp({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = ThemeData(
      colorScheme: ColorScheme.fromSeed(seedColor: appRed),
      scaffoldBackgroundColor: pageColor,
    );
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: appName,
      theme: theme.copyWith(
        textTheme: GoogleFonts.kanitTextTheme(theme.textTheme),
        appBarTheme: AppBarTheme(
          centerTitle: true,
          backgroundColor: appRed,
          foregroundColor: Colors.white,
          surfaceTintColor: Colors.transparent,
          titleTextStyle: GoogleFonts.kanit(fontSize: 23, color: Colors.white),
        ),
      ),
      home: const SplashScreenUI(),
    );
  }
}
