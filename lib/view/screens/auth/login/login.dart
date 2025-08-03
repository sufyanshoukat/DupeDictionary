import 'package:dupe_dictionary_app/constants/app_colors.dart';
import 'package:dupe_dictionary_app/constants/app_images.dart';
import 'package:dupe_dictionary_app/constants/app_sizes.dart';
import 'package:dupe_dictionary_app/view/screens/auth/register/register.dart';
import 'package:dupe_dictionary_app/view/screens/my_nav_bar/my_nav_bar.dart';
import 'package:dupe_dictionary_app/view/widget/checkbox_widget.dart';
import 'package:dupe_dictionary_app/view/widget/common_image_view_widget.dart';
import 'package:dupe_dictionary_app/view/widget/my_button.dart';
import 'package:dupe_dictionary_app/view/widget/my_text_field_widget.dart';
import 'package:dupe_dictionary_app/view/widget/my_text_widget.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';

class Login extends StatefulWidget {
  @override
  State<Login> createState() => _LoginState();
}

class _LoginState extends State<Login> {
  bool checkBoxValue = false;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: AppSizes.DEFAULT,
        child: SafeArea(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              MyText(text: "Welcome Back", size: 24, weight: FontWeight.w700),
              MyText(
                paddingBottom: 24,
                paddingTop: 8,
                text:
                    "Enjoy your personalized Hamilton Club experience with easy access to exclusive services anytime.",
                size: 14,
                weight: FontWeight.w400,
                color: kQuaternaryColor,
              ),
              MyTextField(
                labelText: 'Email Address',
                hintText: 'example@domain.com',
                marginBottom: 16.0,
              ),
              PasswordTextField(
                hint: "Must have at least 6 characters",
                onTap: () {},
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      CheckBoxWidget(
                        isChecked: checkBoxValue,
                        onChanged: (v) {
                          (checkBoxValue)
                              ? checkBoxValue = false
                              : checkBoxValue = true;

                          setState(() {});
                        },
                      ),

                      MyText(
                        paddingTop: 12,
                        text: "Remember me",
                        size: 14,
                        weight: FontWeight.w400,
                        color: kQuaternaryColor,
                      ),
                    ],
                  ),
                  MyText(
                    paddingTop: 12,
                    text: "Forgot password?",
                    size: 14,
                    weight: FontWeight.w400,
                    color: kTertiaryColor,
                  ),
                ],
              ),
              Spacer(),

              MyButton(
                onTap: () {
                  Get.offAll(() => MyNavBar());
                },
                buttonText: "Login",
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
                    text: "Don’t have an account?",
                    size: 14,
                    weight: FontWeight.w400,
                    color: kQuaternaryColor,
                  ),
                  MyText(
                    onTap: () {
                      Get.to(() => Register());
                    },
                    paddingLeft: 7,
                    text: "Sign Up",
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
    );
  }
}

// ignore: must_be_immutable
class PasswordTextField extends StatelessWidget {
  String? hint, lebel;

  TextEditingController? controller;
  bool isObSecure;
  VoidCallback? onTap;
  PasswordTextField({
    super.key,
    this.hint,
    this.lebel,
    this.controller,
    this.isObSecure = true,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return MyTextField(
      isObSecure: isObSecure,
      controller: controller,

      labelText: lebel ?? 'Password',
      hintText: hint ?? 'Password',
      suffix: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          InkWell(
            onTap: onTap,
            child: CommonImageView(svgPath: Assets.imagesEye),
          ),
        ],
      ),
      marginBottom: 16.0,
    );
  }
}
