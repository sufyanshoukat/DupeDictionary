import 'package:dupe_dictionary_app/constants/app_colors.dart';
import 'package:dupe_dictionary_app/constants/app_images.dart';
import 'package:dupe_dictionary_app/view/screens/home/notification.dart';
import 'package:dupe_dictionary_app/view/widget/common_image_view_widget.dart';
import 'package:dupe_dictionary_app/view/widget/my_round_button.dart';
import 'package:dupe_dictionary_app/view/widget/my_text_widget.dart';
import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/get_navigation.dart';

class GeneralAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String? title;
  final Color? appBarColor, backIconColor;
  const GeneralAppBar({
    super.key,
    this.title,
    this.appBarColor,
    this.backIconColor,
  });

  Size get preferredSize => Size.fromHeight(kToolbarHeight);
  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: appBarColor ?? kSecondaryColor,
      surfaceTintColor: appBarColor ?? kSecondaryColor,
      automaticallyImplyLeading: false,
      leadingWidth: Get.width,
      leading: Row(
        children: [
          Column(
            children: [
              SizedBox(width: 10),
              MyRoundButton(
                onTap: () {
                  Get.back();
                },
                child: CommonImageView(
                  //svgPath: Assets.imagesBackIcon,
                  // svgColor: backIconColor,
                ),
              ),
            ],
          ),
          SizedBox(width: 20),
          MyText(
            text: '$title',
            size: 18,
            weight: FontWeight.w700,
            color: kPrimaryColor,
          ),
          SizedBox(width: 20),
        ],
      ),
    );
  }
}

class HomeAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String? title;
  final Color? appBarColor, backIconColor;

  const HomeAppBar({
    super.key,
    this.title,
    this.appBarColor,
    this.backIconColor,
  });

  Size get preferredSize =>
      MediaQuery.of(Get.context!).size.width < 600
          ? Size.fromHeight(kToolbarHeight)
          : Size.fromHeight(102);
  @override
  Widget build(BuildContext context) {
    return AppBar(
      toolbarHeight: MediaQuery.of(Get.context!).size.width < 600 ? 56 : 102,
      backgroundColor: appBarColor ?? kSecondaryColor,
      surfaceTintColor: appBarColor ?? kSecondaryColor,
      automaticallyImplyLeading: false,
      leadingWidth: 0,
      leading: Row(
        children: [
          // SizedBox(width: 20),
          // MyRoundButton(
          //   color: kPrimaryColor.withOpacity(0.1),
          //   onTap: onMenuTap,
          //   child: CommonImageView(svgPath: Assets.imagesMenuIcon),
          // ),
        ],
      ),
      centerTitle: false,
      title: MyText(
        text: "$title",
        size: 18,
        weight: FontWeight.w700,
        color: Colors.white,
      ),

      actions: [
        MyRoundButton(
          borderColor: kSecondaryColor,
          color: kPrimaryColor.withOpacity(0.1),
          onTap: () {
            Get.to(() => NotificationPage());
          },
          child: CommonImageView(svgPath: Assets.imagesBellIcon),
        ),

        SizedBox(width: 20),
      ],
    );
  }
}

class MyAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String? title;
  final Color? appBarColor;

  bool isBackNavigation;

  MyAppBar({
    super.key,
    this.title,
    this.appBarColor,
    this.isBackNavigation = true,
  });

  Size get preferredSize =>
      MediaQuery.of(Get.context!).size.width < 600
          ? Size.fromHeight(kToolbarHeight)
          : Size.fromHeight(102);
  @override
  Widget build(BuildContext context) {
    return AppBar(
      toolbarHeight: MediaQuery.of(Get.context!).size.width < 600 ? 56 : 102,
      backgroundColor: appBarColor ?? kSecondaryColor,
      surfaceTintColor: appBarColor ?? kSecondaryColor,
      automaticallyImplyLeading: true,
      leadingWidth: (isBackNavigation) ? 50 : 0,
      leading: Row(
        children: [
          if (isBackNavigation) SizedBox(width: 20),
          if (isBackNavigation)
            MyRoundButton(
              width: 30,
              color: kTransperentColor,
              borderColor: kSecondaryColor,
              onTap: () {
                Get.back();
              },
              child: Icon(Icons.arrow_back, color: kPrimaryColor),
            ),
        ],
      ),
      centerTitle: false,
      title: MyText(
        text: "$title",
        size: 18,
        weight: FontWeight.w700,
        color: Colors.white,
      ),

      actions: [
        // MyRoundButton(
        //   borderColor: kSecondaryColor,
        //   color: kPrimaryColor.withOpacity(0.1),
        //   onTap: () {
        //     Get.to(() => NotificationPage());
        //   },
        //   child: CommonImageView(svgPath: Assets.imagesBellIcon),
        // ),

        // SizedBox(width: 20),
      ],
    );
  }
}
