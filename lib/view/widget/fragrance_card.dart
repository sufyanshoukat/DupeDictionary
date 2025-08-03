import 'package:dupe_dictionary_app/constants/app_colors.dart';
import 'package:dupe_dictionary_app/constants/app_images.dart';
import 'package:dupe_dictionary_app/constants/app_styling.dart';
import 'package:dupe_dictionary_app/view/widget/common_image_view_widget.dart';
import 'package:dupe_dictionary_app/view/widget/my_text_widget.dart';
import 'package:flutter/material.dart';
import 'package:like_button/like_button.dart';

class FragranceCard extends StatelessWidget {
  String? image, title, brandName, currentPrice, beforePrice, rating;
  VoidCallback? onTap;
  FragranceCard({
    super.key,
    this.image,
    this.title,
    this.brandName,
    this.currentPrice,
    this.beforePrice,
    this.rating,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        InkWell(
          onTap: onTap,
          child: Container(
            height: 140,
            width: 164,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(8),
                topRight: Radius.circular(8),
              ),
              image: DecorationImage(
                image: AssetImage(image ?? Assets.imagesF1),
                fit: BoxFit.cover,
              ),
            ),
            child: Column(
              children: [
                // Rating Cards
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 8, vertical: 8),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Container(
                        padding: EdgeInsets.symmetric(
                          horizontal: 5,
                          vertical: 5,
                        ),
                        decoration: AppStyling().myDecoration(
                          color: kPrimaryColor,
                          radius: 100,
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            CommonImageView(
                              height: 13,
                              width: 13,
                              imagePath: Assets.imagesGreenArrowImage,
                            ),
                            MyText(
                              paddingLeft: 4,
                              text: rating ?? "5.0",
                              size: 11,
                              weight: FontWeight.w500,
                            ),
                          ],
                        ),
                      ),
                      // Like Button
                      Container(
                        // height: 24,
                        // width: 24,
                        padding: EdgeInsets.only(left: 3, bottom: 3, top: 3),
                        decoration: AppStyling().myDecoration(
                          color: kPrimaryColor,
                          radius: 100,
                        ),
                        child: LikeButton(
                          size: 20,
                          padding: EdgeInsets.zero,
                          circleColor: const CircleColor(
                            start: Color(0xff00ddff),
                            end: Color(0xff0099cc),
                          ),
                          bubblesColor: const BubblesColor(
                            dotPrimaryColor: Colors.pink,
                            dotSecondaryColor: Colors.white,
                          ),
                          likeBuilder: (bool isLiked) {
                            return Icon(
                              Icons.favorite,
                              color:
                                  isLiked
                                      ? Colors.red
                                      : Colors.grey.withOpacity(0.5),
                              size: 16,
                            );
                          },
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),

        // Price
        MyText(
          paddingTop: 8,
          paddingLeft: 8,
          text: title ?? "Heavenly",
          size: 14,
          weight: FontWeight.w500,
        ),
        MyText(
          paddingLeft: 8,
          paddingBottom: 8,
          text: brandName ?? "By J.",
          size: 12,
          weight: FontWeight.w400,
          color: kQuaternaryColor,
        ),
        Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            MyText(
              paddingLeft: 8,
              text: currentPrice ?? "\$35.00",
              size: 14,
              weight: FontWeight.w500,
              color: kSecondaryColor,
            ),
            MyText(
              paddingLeft: 4,
              text: beforePrice ?? "\$45.00",
              size: 12,
              weight: FontWeight.w400,
              color: kQuaternaryColor,
              decoration: TextDecoration.lineThrough,
            ),
          ],
        ),
      ],
    );
  }
}
