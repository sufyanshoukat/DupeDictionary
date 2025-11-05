import 'package:dupe_dictionary_app/constants/app_colors.dart';
import 'package:dupe_dictionary_app/constants/app_images.dart';
import 'package:dupe_dictionary_app/constants/app_sizes.dart';
import 'package:dupe_dictionary_app/constants/app_styling.dart';
import 'package:dupe_dictionary_app/view/screens/home/home.dart';
import 'package:dupe_dictionary_app/view/widget/common_image_view_widget.dart';
import 'package:dupe_dictionary_app/view/widget/general_appbar.dart';
import 'package:dupe_dictionary_app/view/widget/my_text_widget.dart';
import 'package:flutter/material.dart';
import 'package:like_button/like_button.dart';

class SavedPage extends StatefulWidget {
  const SavedPage({super.key});

  @override
  State<SavedPage> createState() => _SavedPageState();
}

class _SavedPageState extends State<SavedPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: HomeAppBar(title: "Saved"),
      body: SingleChildScrollView(
        physics: BouncingScrollPhysics(),
        child: Padding(
          padding: AppSizes.DEFAULT,
          child: Column(
            children: List.generate(3, (index) {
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
                padding: EdgeInsets.only(bottom: 8),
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
      ),
    );
  }
}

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
    return Container(
      decoration: AppStyling().myDecoration(
        color: kCardsColor,
        borderColor: kTransperentColor,
        radius: 12,
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          InkWell(
            onTap: onTap,
            child: Container(
              height: 100,
              width: 106,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(8),
                  bottomLeft: Radius.circular(8),
                ),
                image: DecorationImage(
                  image: AssetImage(image ?? Assets.imagesF2),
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
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),

          Expanded(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    MyText(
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
                      // mainAxisSize: MainAxisSize.min,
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
                ),
                //  Like Button
                LikeButton(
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
                          isLiked ? Colors.red : Colors.grey.withOpacity(0.5),
                      size: 18,
                    );
                  },
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
