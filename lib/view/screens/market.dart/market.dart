import 'package:dupe_dictionary_app/constants/app_colors.dart';
import 'package:dupe_dictionary_app/constants/app_images.dart';
import 'package:dupe_dictionary_app/constants/app_sizes.dart';
import 'package:dupe_dictionary_app/constants/app_styling.dart';
import 'package:dupe_dictionary_app/controller/price_range_controller.dart';
import 'package:dupe_dictionary_app/controller/sort_controller.dart';
import 'package:dupe_dictionary_app/view/screens/add_perfume/add_perfume_screen_one.dart';
import 'package:dupe_dictionary_app/view/screens/home/detail_page.dart';
import 'package:dupe_dictionary_app/view/screens/home/home.dart';
import 'package:dupe_dictionary_app/view/widget/common_image_view_widget.dart';
import 'package:dupe_dictionary_app/view/widget/fragrance_card.dart';
import 'package:dupe_dictionary_app/view/widget/general_appbar.dart';
import 'package:dupe_dictionary_app/view/widget/my_round_button.dart';
import 'package:dupe_dictionary_app/view/widget/my_text_field_widget.dart';
import 'package:dupe_dictionary_app/view/widget/my_text_widget.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class MarketPage extends StatefulWidget {
  @override
  State<MarketPage> createState() => _MarketPageState();
}

class _MarketPageState extends State<MarketPage> {
  int currentIndex = 0;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: HomeAppBar(title: 'Home'),
      body: Padding(
        padding: AppSizes.VERTICAL,
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: AppSizes.HORIZONTAL,
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: MyTextField(
                        hintText: 'Search for a fragrance or dupe…',
                        hintSize: 14,
                      ),
                    ),
                    SizedBox(width: 8),
                    MyRoundButton(
                      height: 48,
                      width: 48,
                      isRounded: true,
                      color: kTertiaryColor,
                      onTap: () {
                        Get.bottomSheet(
                          FilterBottomSheet(),
                          isScrollControlled: true,
                          backgroundColor: Colors.transparent,
                        );
                      },
                      child: CommonImageView(svgPath: Assets.imagesFilterIcon),
                    ),
                  ],
                ),
              ),

              Padding(
                padding: EdgeInsets.symmetric(vertical: 16, horizontal: 20),
                child: SeeAllButton(title: "Categories", onTap: () {}),
              ),

              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                physics: BouncingScrollPhysics(),
                child: Row(
                  children: List.generate(6, (index) {
                    List<Map<String, String>> items = [
                      {'image': Assets.imagesC1, 'text': "Floral"},
                      {'image': Assets.imagesC2, 'text': "Fresh"},
                      {'image': Assets.imagesC3, 'text': "Spicy"},
                      {'image': Assets.imagesC4, 'text': "Musky"},
                      {'image': Assets.imagesC5, 'text': "Citrus"},
                      {'image': Assets.imagesC6, 'text': "Jannan"},
                    ];
                    return Padding(
                      padding: EdgeInsets.only(
                        left: (index == 0) ? 20 : 0,
                        right: 16,
                      ),
                      child: _CategoriesCards(
                        image: "${items[index]['image']}",
                        title: "${items[index]['text']}",
                      ),
                    );
                  }),
                ),
              ),

              Padding(
                padding: EdgeInsets.only(
                  left: 20,
                  right: 20,
                  bottom: 8,
                  top: 28,
                ),
                child: SeeAllButton(title: "Featured Dupes", onTap: () {}),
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
                          Get.to(() => PerfumeDetailsScreen());
                        },
                      ),
                    );
                  }),
                ),
              ),

              Padding(
                padding: EdgeInsets.only(
                  left: 20,
                  right: 20,
                  bottom: 8,
                  top: 28,
                ),
                child: SeeAllButton(title: "Trending Picks", onTap: () {}),
              ),

              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                physics: BouncingScrollPhysics(),
                child: Row(
                  children: List.generate(8, (index) {
                    List<Map<String, String>> items = [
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
                          Get.to(() => PerfumeDetailsScreen());
                        },
                      ),
                    );
                  }),
                ),
              ),

              Padding(
                padding: EdgeInsets.only(
                  left: 20,
                  right: 20,
                  bottom: 8,
                  top: 28,
                ),
                child: SeeAllButton(title: "Newest Arrivals", onTap: () {}),
              ),

              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                physics: BouncingScrollPhysics(),
                child: Row(
                  children: List.generate(8, (index) {
                    List<Map<String, String>> items = [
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
                          Get.to(() => PerfumeDetailsScreen());
                        },
                      ),
                    );
                  }),
                ),
              ),
            ],
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Get.to(() => AddPerfumeScreenOne());
        },
        shape: CircleBorder(),
        backgroundColor: kTertiaryColor,
        child: Icon(Icons.add, color: kPrimaryColor),
      ),
    );
  }
}

class _CategoriesCards extends StatelessWidget {
  String image, title;
  _CategoriesCards({super.key, required this.image, required this.title});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        CommonImageView(radius: 100, height: 56, width: 56, imagePath: image),
        MyText(paddingTop: 8, text: title, size: 14, weight: FontWeight.w500),
      ],
    );
  }
}

class SeeAllButton extends StatelessWidget {
  String? title;
  VoidCallback? onTap;
  SeeAllButton({super.key, this.title, this.onTap});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        MyText(text: "$title", size: 16, weight: FontWeight.w700),
        MyText(
          onTap: onTap,
          paddingLeft: 10,
          text: "See all",
          size: 14,
          weight: FontWeight.w500,
          color: kTertiaryColor,
        ),
      ],
    );
  }
}
