import 'dart:async';
import 'package:dupe_dictionary_app/constants/app_colors.dart';
import 'package:dupe_dictionary_app/view/screens/launch/on_boarding.dart';
import 'package:dupe_dictionary_app/view/widget/my_text_widget.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class SplashScreen extends StatefulWidget {
  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    splashScreenHandler();
  }

  void splashScreenHandler() {
    Timer(
      Duration(seconds: 2),
      () => Get.offAll(
        () =>
            // OnBoarding()
            // AddPerfumeScreenOne(),
            // SavedPage(),
            // UserProfileScreen(),
            // ClubeHousePage(),
            // NavBar(),
            OnBoarding(),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            MyText(
              paddingBottom: 10,
              textAlign: TextAlign.center,
              text: 'DupeDictionary',
              size: 36,
              weight: FontWeight.w700,
              color: kSecondaryColor,
            ),
            Container(width: 200, height: 2, color: kSecondaryColor),
          ],
        ),
      ),
    );
  }
}
