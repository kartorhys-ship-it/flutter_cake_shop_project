import 'dart:async';

import 'package:flutter/material.dart';

import 'app_theme.dart';
import 'cake_shop_list_ui.dart';

class SplashScreenUI extends StatefulWidget {
  const SplashScreenUI({super.key});

  @override
  State<SplashScreenUI> createState() => _SplashScreenUIState();
}

class _SplashScreenUIState extends State<SplashScreenUI> {
  late final Timer _timer;

  @override
  void initState() {
    super.initState();
    _timer = Timer(const Duration(seconds: 2), () {
      if (!mounted) return;
      Navigator.of(context).pushReplacement(
        MaterialPageRoute<void>(builder: (_) => const CakeShopListUI()),
      );
    });
  }

  @override
  void dispose() {
    _timer.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        fit: StackFit.expand,
        children: [
          Image.asset('assets/images/bg_welcome.png', fit: BoxFit.cover),
          SafeArea(
            child: Align(
              alignment: const Alignment(0, -.64),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Text(
                    appName,
                    style: TextStyle(
                      fontSize: 38,
                      fontWeight: FontWeight.w600,
                      color: Color(0xFFC50000),
                    ),
                  ),
                  const Text(
                    'CAKE CALL FAST',
                    style: TextStyle(fontSize: 24, color: Color(0xFFB62837)),
                  ),
                  const SizedBox(height: 14),
                  SizedBox.square(
                    dimension: 40,
                    child: CircularProgressIndicator(
                      color: Colors.blueGrey.shade900,
                      semanticsLabel: 'กำลังโหลดรายการร้านเค้ก',
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SafeArea(
            child: Align(
              alignment: Alignment.bottomCenter,
              child: Padding(
                padding: EdgeInsets.fromLTRB(16, 0, 16, 16),
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.all(Radius.circular(8)),
                  ),
                  child: Padding(
                    padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                    child: Text(
                      'Created by Chadil Bumrungpong\nStudent ID: 6819110013',
                      textAlign: TextAlign.center,
                      style: TextStyle(fontSize: 14, color: Color(0xFF272127)),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
