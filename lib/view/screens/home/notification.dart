import 'package:dupe_dictionary_app/constants/app_colors.dart';
import 'package:dupe_dictionary_app/constants/app_images.dart';
import 'package:dupe_dictionary_app/constants/app_sizes.dart';
import 'package:dupe_dictionary_app/constants/app_styling.dart';
import 'package:dupe_dictionary_app/view/widget/common_image_view_widget.dart';
import 'package:dupe_dictionary_app/view/widget/general_appbar.dart';
import 'package:dupe_dictionary_app/view/widget/my_text_widget.dart';
import 'package:flutter/material.dart';

class NotificationPage extends StatefulWidget {
  const NotificationPage({super.key});

  @override
  State<NotificationPage> createState() => _NotificationPageState();
}

class _NotificationPageState extends State<NotificationPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: MyAppBar(title: "Notifications"),
      body: Padding(
        padding: AppSizes.DEFAULT,
        child: SingleChildScrollView(
          physics: BouncingScrollPhysics(),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              MyText(
                paddingTop: 10,
                paddingBottom: 16,
                text: "Today",
                size: 16,
                weight: FontWeight.w700,
              ),

              ...List.generate(4, (index) => _NotificationCard()),

              MyText(
                paddingTop: 16,
                paddingBottom: 16,
                text: "Yesterday",
                size: 16,
                weight: FontWeight.w700,
              ),

              ...List.generate(2, (index) => _NotificationCard()),
            ],
          ),
        ),
      ),
    );
  }
}

class _NotificationCard extends StatelessWidget {
  String? title, time;
  _NotificationCard({super.key, this.time, this.title});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(bottom: 2),
      decoration: BoxDecoration(
        border: Border(
          bottom: BorderSide(
            color: kQuaternaryColor.withValues(alpha: 0.1),
            width: 1,
          ),
        ),
      ),
      child: Container(
        padding: EdgeInsets.all(8),
        decoration: AppStyling().myDecoration(
          color: kCardsColor,
          radius: 0,
          borderColor: kTransperentColor,
        ),

        child: Row(
          children: [
            CommonImageView(svgPath: Assets.imagesNotificationBellWithBkIcon),
            SizedBox(width: 8),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                MyText(
                  text: title ?? "Lorem ipsum dolor sit amet.",
                  size: 14,
                  weight: FontWeight.w500,
                ),
                MyText(
                  text: time ?? "Just now",
                  size: 12,
                  weight: FontWeight.w400,
                  color: kQuaternaryColor,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
