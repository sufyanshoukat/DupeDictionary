import 'package:dupe_dictionary_app/constants/app_colors.dart';
import 'package:dupe_dictionary_app/constants/app_images.dart';
import 'package:dupe_dictionary_app/constants/app_sizes.dart';
import 'package:dupe_dictionary_app/view/screens/auth/login/login.dart';
import 'package:dupe_dictionary_app/view/screens/home/home.dart';
import 'package:dupe_dictionary_app/view/screens/my_nav_bar/my_nav_bar.dart';
import 'package:dupe_dictionary_app/view/widget/checkbox_widget.dart';
import 'package:dupe_dictionary_app/view/widget/common_image_view_widget.dart';
import 'package:dupe_dictionary_app/view/widget/my_button.dart';
import 'package:dupe_dictionary_app/view/widget/my_text_field_widget.dart';
import 'package:dupe_dictionary_app/view/widget/my_text_widget.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class Register extends StatefulWidget {
  @override
  State<Register> createState() => _RegisterState();
}

class _RegisterState extends State<Register> {
  bool checkBoxValue = false;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: AppSizes.DEFAULT,
        child: SafeArea(
          child: SingleChildScrollView(
            physics: BouncingScrollPhysics(),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                MyText(
                  text: "Create Account!",
                  size: 24,
                  weight: FontWeight.w700,
                ),
                MyText(
                  paddingBottom: 24,
                  paddingTop: 8,
                  text:
                      "Create an account to discover affordable alternatives, save picks you love, and share your reviews.",
                  size: 14,
                  weight: FontWeight.w400,
                  color: kQuaternaryColor,
                ),
                MyTextField(
                  labelText: 'Full Name',
                  hintText: 'John Doe',
                  marginBottom: 16.0,
                ),
                MyTextField(
                  labelText: 'Email Address',
                  hintText: 'example@domain.com',
                  marginBottom: 16.0,
                ),

                MyTextField(
                  labelText: 'Date of Birth',
                  hintText: 'DD/MM/YYYY',
                  suffix: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      InkWell(
                        onTap: () {},
                        child: CommonImageView(svgPath: Assets.imagesCalendar),
                      ),
                    ],
                  ),
                  marginBottom: 16.0,
                ),
                PasswordTextField(
                  hint: "Must have at least 6 characters",
                  onTap: () {},
                ),

                RoundCheckBoxWidget(
                  isChecked: checkBoxValue,
                  onChanged: (v) {
                    (checkBoxValue)
                        ? checkBoxValue = false
                        : checkBoxValue = true;

                    setState(() {});
                  },
                  label: "I agree to the Terms and Conditions",
                ),

                MyButton(
                  mTop: 48,
                  onTap: () {
                    Get.offAll(() => MyNavBar());
                  },
                  buttonText: "Register",
                ),
                Padding(
                  padding: EdgeInsets.symmetric(vertical: 16),
                  child: CommonImageView(svgPath: Assets.imagesOrBarImage),
                ),
                MyButton(
                  onTap: () {
                    Get.offAll(() => MyNavBar());
                  },
                  buttonText: "Sign in with Google",
                  haveSvg: true,
                  svgIcon: Assets.imagesGoogleIcon,
                  fontColor: kBlackColor,
                  backgroundColor: kTransperentColor,
                  outlineColor: kQuaternaryColor.withValues(alpha: 0.5),
                ),
                MyButton(
                  mTop: 8,
                  mBottom: 15,
                  onTap: () {
                    Get.offAll(() => MyNavBar());
                  },
                  buttonText: "Sign in with Apple",
                  haveSvg: true,
                  svgIcon: Assets.imagesAppleIcon,
                  fontColor: kBlackColor,
                  backgroundColor: kTransperentColor,
                  outlineColor: kQuaternaryColor.withValues(alpha: 0.5),
                ),

                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    MyText(
                      text: "Already have an account?",
                      size: 14,
                      weight: FontWeight.w400,
                      color: kQuaternaryColor,
                    ),
                    MyText(
                      onTap: () {
                        Get.to(() => Login());
                      },
                      paddingLeft: 7,
                      text: "Sign In",
                      size: 14,
                      weight: FontWeight.w500,
                      color: kTertiaryColor,
                    ),
                  ],
                ),
                SizedBox(height: 15),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
