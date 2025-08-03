import 'package:dupe_dictionary_app/constants/app_colors.dart';
import 'package:dupe_dictionary_app/constants/app_images.dart';
import 'package:dupe_dictionary_app/constants/app_sizes.dart';
import 'package:dupe_dictionary_app/constants/app_styling.dart';
import 'package:dupe_dictionary_app/view/widget/common_image_view_widget.dart';
import 'package:dupe_dictionary_app/view/widget/general_appbar.dart';
import 'package:dupe_dictionary_app/view/widget/my_round_button.dart';
import 'package:dupe_dictionary_app/view/widget/my_text_widget.dart';
import 'package:flutter/material.dart';

class MyListingPage extends StatefulWidget {
  const MyListingPage({super.key});

  @override
  State<MyListingPage> createState() => _MyListingPageState();
}

class _MyListingPageState extends State<MyListingPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: MyAppBar(title: "My Listings"),
      body: Padding(
        padding: AppSizes.DEFAULT,
        child: Column(
          children: List.generate(3, (index) {
            return PerfumeListItem(
              assetImage: Assets.imagesC2,
              title: 'LosMin',
              subtitle: 'by j.',
            );
          }),
        ),
      ),
    );
  }
}

class PerfumeListItem extends StatelessWidget {
  final String assetImage;
  final String title;
  final String subtitle;
  final VoidCallback? onEdit;
  final VoidCallback? onDelete;

  const PerfumeListItem({
    Key? key,
    required this.assetImage,
    required this.title,
    required this.subtitle,
    this.onEdit,
    this.onDelete,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(bottom: 10),
      padding: EdgeInsets.symmetric(vertical: 12, horizontal: 12),
      decoration: AppStyling().myDecoration(
        color: kCardsColor,
        borderColor: kBorderGreyColor,
      ),
      child: Row(
        children: [
          CommonImageView(
            imagePath: assetImage,
            height: 64,
            width: 64,
            radius: 6,
            fit: BoxFit.cover,
          ),
          SizedBox(width: 12),
          // Title and Subtitle
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                MyText(
                  text: title,
                  size: 14,
                  weight: FontWeight.w700,
                  maxLines: 1,
                  textOverflow: TextOverflow.ellipsis,
                ),
                MyText(
                  text: subtitle,
                  size: 12,
                  color: kQuaternaryColor,
                  weight: FontWeight.w500,
                  maxLines: 1,
                  textOverflow: TextOverflow.ellipsis,
                  paddingTop: 5,
                ),
              ],
            ),
          ),

          // Action Buttons (Edit and Delete)
          MyRoundButton(
            isRounded: true,
            borderColor: kPrimaryColor,
            child: CommonImageView(svgPath: Assets.imagesEdit),
            onTap: () {},
          ),

          MyRoundButton(
            isRounded: true,
            borderColor: kPrimaryColor,
            child: CommonImageView(svgPath: Assets.imagesBinIcon),
            onTap: () {},
          ),
        ],
      ),
    );
  }
}
