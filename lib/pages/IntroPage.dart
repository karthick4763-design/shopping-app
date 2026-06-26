import 'package:flutter/material.dart';
import 'package:unknown/Components/Navigationbars.dart';
import 'dart:async';

import 'package:unknown/theme/app_theme.dart';
import 'package:unknown/theme/app_text_style.dart';
import 'package:unknown/utils/responsive.dart';

class IntroPage extends StatefulWidget {
  const IntroPage({super.key});

  @override
  State<IntroPage> createState() => _IntroPageState();
}

class _IntroPageState extends State<IntroPage> {
  @override
  void initState() {
    super.initState();

    Timer(
      const Duration(seconds: 3),
      () {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(
            builder: (context) => Navigationbars(),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.background,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Padding(
              padding: const EdgeInsets.all(2.0),
              child: Image.asset(
                'lib/images/one.png',
                height: Responsive.h(context) * 0.68,
              ),
            ),
            Text(
              "Wear Your Instinct",
              style: AppTextStyle.heading,
            ),
            SizedBox(
              height: Responsive.mediumSpace(context),
            ),
            GestureDetector(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => Navigationbars(),
                  ),
                );
              },
              child: Container(
                width: Responsive.w(context) * 0.2,
                height: Responsive.h(context) * 0.04,
                decoration: BoxDecoration(
                  color: Colors.black,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Center(
                  child: Text(
                    "Shop Now",
                    style: AppTextStyle.button,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}