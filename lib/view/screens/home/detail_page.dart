import 'package:dupe_dictionary_app/constants/app_colors.dart';
import 'package:dupe_dictionary_app/constants/app_images.dart';
import 'package:dupe_dictionary_app/constants/app_sizes.dart';
import 'package:dupe_dictionary_app/constants/app_styling.dart';
import 'package:dupe_dictionary_app/view/screens/cart/checkout_page.dart';
import 'package:dupe_dictionary_app/view/screens/home/detail_sub_pages/description.dart';
import 'package:dupe_dictionary_app/view/screens/home/detail_sub_pages/notes.dart';
import 'package:dupe_dictionary_app/view/screens/home/detail_sub_pages/reviews.dart';
import 'package:dupe_dictionary_app/view/widget/common_image_view_widget.dart';
import 'package:dupe_dictionary_app/view/widget/general_appbar.dart';
import 'package:dupe_dictionary_app/view/widget/ios_bottom_padding.dart';
import 'package:dupe_dictionary_app/view/widget/my_button.dart';
import 'package:dupe_dictionary_app/view/widget/my_text_widget.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class PerfumeDetailsScreen extends StatefulWidget {
  PerfumeDetailsScreen({super.key});

  @override
  State<PerfumeDetailsScreen> createState() => _PerfumeDetailsScreenState();
}

class _PerfumeDetailsScreenState extends State<PerfumeDetailsScreen> {
  int currentIndex = 0;
  List<String> title = ["Description", "Notes", "Reviews"];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: MyAppBar(title: "Perfume Details"),
      body: SingleChildScrollView(
        physics: BouncingScrollPhysics(),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Image
            Center(
              child: CommonImageView(
                imagePath: Assets.imagesP1,
                height: 273,
                radius: 0,
                fit: BoxFit.cover,
              ),
            ),

            SizedBox(height: 20),

            // Tab bar (Description, Notes, Reviews)
            Padding(
              padding: AppSizes.HORIZONTAL,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: List.generate(title.length, (index) {
                  return MyTabBar(
                    isSelected: (currentIndex == index) ? true : false,
                    title: title[index],
                    onTap: () {
                      currentIndex = index;
                      setState(() {});
                    },
                  );
                }),
              ),
            ),

            SizedBox(height: 20),

            (currentIndex == 0)
                ? Description()
                : (currentIndex == 1)
                ? Notes()
                : Reviews(),
          ],
        ),
      ),
      bottomNavigationBar: Padding(
        padding: EdgeInsets.only(left: 20, right: 20, bottom: 10, top: 3),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            MyButton(
              onTap: () {
                Get.to(() => CheckOutPage());
              },
              buttonText: "Add to cart",
            ),
            IOSBottomPadding(),
          ],
        ),
      ),
    );
  }
}

class MyTabBar extends StatelessWidget {
  bool isSelected;
  String title;
  VoidCallback onTap;
  MyTabBar({
    super.key,
    this.isSelected = false,
    required this.onTap,
    required this.title,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Column(
        children: [
          MyText(
            paddingBottom: 8,
            text: title,
            size: 14,
            weight: FontWeight.w500,
            color: (isSelected) ? kTertiaryColor : kQuaternaryColor,
          ),
          Container(
            height: 2,
            width: 100,
            decoration: AppStyling().myDecoration(
              color:
                  (isSelected)
                      ? kTertiaryColor
                      : kQuaternaryColor.withValues(alpha: 0.1),
              borderColor:
                  (isSelected)
                      ? kTertiaryColor
                      : kQuaternaryColor.withValues(alpha: 0.1),
              radius: 100,
            ),
          ),
        ],
      ),
    );
  }
}
