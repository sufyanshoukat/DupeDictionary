import 'package:dupe_dictionary_app/constants/app_colors.dart';
import 'package:dupe_dictionary_app/constants/app_images.dart';
import 'package:dupe_dictionary_app/constants/app_sizes.dart';
import 'package:dupe_dictionary_app/view/widget/common_image_view_widget.dart';
import 'package:dupe_dictionary_app/view/widget/fragrance_card.dart';
import 'package:dupe_dictionary_app/view/widget/my_round_button.dart';
import 'package:dupe_dictionary_app/view/widget/my_text_widget.dart';
import 'package:flutter/material.dart';

class Description extends StatefulWidget {
  const Description({super.key});

  @override
  State<Description> createState() => _DescriptionState();
}

class _DescriptionState extends State<Description> {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: AppSizes.VERTICAL,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: AppSizes.HORIZONTAL,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                MyText(
                  text: "La Vie Est Belle",
                  size: 16,
                  weight: FontWeight.w700,
                ),
                MyText(
                  paddingTop: 2,
                  text: "by Lancôme",
                  size: 14,
                  color: kQuaternaryColor,
                  weight: FontWeight.w400,
                  paddingBottom: 12,
                ),
                MyText(
                  text:
                      "A radiant, sweet, and sophisticated scent, this dupe captures the essence of La Vie Est Belle—blending fruity brightness with creamy florals and a warm, elegant base. It’s a joyful and feminine fragrance that feels both luxurious and comforting, perfect for everyday glamour or special evenings.",
                  size: 14,
                  weight: FontWeight.w400,
                  lineHeight: 1.5,
                  paddingBottom: 12,
                ),
              ],
            ),
          ),

          // Price
          Container(
            padding: EdgeInsets.symmetric(vertical: 12, horizontal: 20),
            decoration: onlyBorderDecoration(),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                MyText(text: "Price", size: 14, weight: FontWeight.w500),
                Row(
                  children: [
                    MyText(
                      paddingRight: 10,
                      text: "\$35.00",
                      size: 16,
                      color: kSecondaryColor,
                      weight: FontWeight.w500,
                    ),
                    MyText(
                      text: "\$45.00",
                      size: 12,
                      decoration: TextDecoration.lineThrough,
                      weight: FontWeight.w400,
                      color: kQuaternaryColor,
                    ),
                  ],
                ),
              ],
            ),
          ),
          // Similarity Match
          Container(
            padding: EdgeInsets.symmetric(vertical: 12, horizontal: 20),
            decoration: onlyBorderDecoration(),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                MyText(
                  text: "Similarity Match",
                  size: 14,
                  weight: FontWeight.w500,
                ),
                Row(
                  children: [
                    CommonImageView(
                      height: 16,
                      width: 16,
                      imagePath: Assets.imagesGreenArrowImage,
                    ),
                    MyText(
                      paddingLeft: 8,
                      text: "4.7",
                      size: 14,
                      weight: FontWeight.w400,
                      color: kQuaternaryColor,
                    ),
                  ],
                ),
              ],
            ),
          ), // Scent Profile
          Container(
            padding: EdgeInsets.symmetric(vertical: 12, horizontal: 20),
            decoration: onlyBorderDecoration(isBottomBorder: true),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                MyText(
                  text: "Scent Profile",
                  size: 14,
                  weight: FontWeight.w500,
                ),
                Row(
                  children: [
                    MyText(
                      paddingLeft: 8,
                      text: "Sweet, Warm, Floral",
                      size: 14,
                      weight: FontWeight.w400,
                      color: kQuaternaryColor,
                    ),
                  ],
                ),
              ],
            ),
          ),

          // Seller Profile Details
          Padding(
            padding: AppSizes.HORIZONTAL,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                MyText(
                  paddingTop: 20,
                  paddingBottom: 16,
                  text: "Seller",
                  size: 16,
                  weight: FontWeight.w700,
                ),

                Row(
                  children: [
                    CommonImageView(
                      height: 62,
                      width: 62,
                      imagePath: Assets.imagesProfileImage,
                      radius: 12,
                    ),
                    SizedBox(width: 12),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        MyText(
                          text: "Sufyan",
                          size: 14,
                          weight: FontWeight.w700,
                        ),
                        MyText(
                          text: "sufyan08008@gmail.com",
                          size: 12,
                          weight: FontWeight.w400,
                          color: kQuaternaryColor,
                        ),
                      ],
                    ),
                    Spacer(),

                    MyRoundButton(
                      onTap: () {},
                      isRounded: true,
                      child: CommonImageView(
                        svgPath: Assets.imagesChatSellerIcon,
                      ),
                    ),
                  ],
                ),
                // SizedBox(height: 40),
              ],
            ),
          ),

          MyText(
            paddingLeft: 20,
            paddingTop: 20,
            paddingBottom: 8,
            text: "Trending Picks",
            size: 16,
            weight: FontWeight.w700,
          ),

          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            physics: BouncingScrollPhysics(),
            child: Row(
              children: List.generate(8, (index) {
                List<Map<String, String>> items = [
                  {
                    'image': Assets.imagesF1,
                    'title': 'Heavenly',
                    'rating': '5.0',
                    'brandName': 'By J.',
                    'cPrice': "\$350",
                    'oPrice': "\$400",
                  },
                  {
                    'image': Assets.imagesF2,
                    'title': 'La Vie Est Belle',
                    'rating': '5.0',
                    'brandName': 'By J.',
                    'cPrice': "\$750",
                    'oPrice': "\$900",
                  },
                  {
                    'image': Assets.imagesF3,
                    'title': 'Jannan',
                    'rating': '4.0',
                    'brandName': 'By BjP',
                    'cPrice': "\$250",
                    'oPrice': "\$500",
                  },
                  {
                    'image': Assets.imagesF4,
                    'title': 'BlueLady',
                    'rating': '4.8',
                    'brandName': 'By kdot',
                    'cPrice': "\$330",
                    'oPrice': "\$480",
                  },
                  {
                    'image': Assets.imagesF1,
                    'title': 'Heavenly',
                    'rating': '5.0',
                    'brandName': 'By J.',
                    'cPrice': "\$350",
                    'oPrice': "\$400",
                  },
                  {
                    'image': Assets.imagesF2,
                    'title': 'La Vie Est Belle',
                    'rating': '5.0',
                    'brandName': 'By J.',
                    'cPrice': "\$750",
                    'oPrice': "\$900",
                  },
                  {
                    'image': Assets.imagesF3,
                    'title': 'Jannan',
                    'rating': '4.0',
                    'brandName': 'By BjP',
                    'cPrice': "\$250",
                    'oPrice': "\$500",
                  },
                  {
                    'image': Assets.imagesF4,
                    'title': 'BlueLady',
                    'rating': '4.8',
                    'brandName': 'By kdot',
                    'cPrice': "\$330",
                    'oPrice': "\$480",
                  },
                ];
                return Padding(
                  padding: EdgeInsets.only(left: (index == 0) ? 20 : 10),
                  child: FragranceCard(
                    image: items[index]['image'],
                    title: items[index]['title'],
                    rating: items[index]['rating'],
                    brandName: items[index]['brandName'],
                    currentPrice: items[index]['cPrice'],
                    beforePrice: items[index]['oPrice'],
                    onTap: () {
                      // Get.to(() => PerfumeDetailsScreen());
                    },
                  ),
                );
              }),
            ),
          ),

          SizedBox(height: 20),
        ],
      ),
    );
  }
}

BoxDecoration onlyBorderDecoration({bool isBottomBorder = false}) {
  return BoxDecoration(
    border: Border(
      top: BorderSide(color: kBorderGreyColor),
      bottom:
          (isBottomBorder)
              ? BorderSide(color: kBorderGreyColor)
              : BorderSide.none,
    ),
  );
}
