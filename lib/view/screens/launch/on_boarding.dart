import 'package:dupe_dictionary_app/constants/app_images.dart';
import 'package:dupe_dictionary_app/constants/app_sizes.dart';
import 'package:dupe_dictionary_app/view/screens/auth/login/login.dart';
import 'package:dupe_dictionary_app/view/widget/common_image_view_widget.dart';
import 'package:dupe_dictionary_app/view/widget/ios_bottom_padding.dart';
import 'package:dupe_dictionary_app/view/widget/my_button.dart';
import 'package:dupe_dictionary_app/view/widget/my_text_widget.dart';
import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/get_navigation.dart';

class OnBoarding extends StatefulWidget {
  const OnBoarding({super.key});

  @override
  State<OnBoarding> createState() => _OnBoardingState();
}

class _OnBoardingState extends State<OnBoarding> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: EdgeInsets.only(bottom: 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: CommonImageView(
                width: Get.width,
                imagePath: Assets.imagesOnbordingImageDeo,
                fit: BoxFit.cover,
              ),
            ),
            // Spacer(),
            Padding(
              padding: AppSizes.HORIZONTAL,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  MyText(
                    paddingTop: 10,
                    paddingBottom: 8,
                    text: "Luxury, Made Affordable for All.",
                    size: 20,
                    weight: FontWeight.w700,
                  ),
                  MyText(
                    paddingBottom: 20,
                    text:
                        "With Dupe Dictionary, finding the perfect dupe has never been easier. Search, compare, and discover everything from affordable alternatives to hard-to-find classics — all in one place. Because smelling good shouldn’t be exclusive.",
                    size: 14,
                    weight: FontWeight.w400,
                  ),
                  MyButton(
                    onTap: () {
                      Get.offAll(() => Login());
                    },
                    buttonText: "Get Started",
                  ),
                  IOSBottomPadding(),
                ],
              ),
            ),
            // SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}
