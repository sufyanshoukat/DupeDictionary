import 'package:dupe_dictionary_app/constants/app_colors.dart';
import 'package:dupe_dictionary_app/constants/app_images.dart';
import 'package:dupe_dictionary_app/constants/app_sizes.dart';
import 'package:dupe_dictionary_app/constants/app_styling.dart';
import 'package:dupe_dictionary_app/controller/price_range_controller.dart';
import 'package:dupe_dictionary_app/controller/sort_controller.dart';
import 'package:dupe_dictionary_app/view/screens/home/detail_page.dart';
import 'package:dupe_dictionary_app/view/widget/common_image_view_widget.dart';
import 'package:dupe_dictionary_app/view/widget/fragrance_card.dart';
import 'package:dupe_dictionary_app/view/widget/general_appbar.dart';
import 'package:dupe_dictionary_app/view/widget/ios_bottom_padding.dart';
import 'package:dupe_dictionary_app/view/widget/my_button.dart';
import 'package:dupe_dictionary_app/view/widget/my_round_button.dart';
import 'package:dupe_dictionary_app/view/widget/my_text_field_widget.dart';
import 'package:dupe_dictionary_app/view/widget/my_text_widget.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class Home extends StatefulWidget {
  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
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
                          const FilterBottomSheet(),
                          isScrollControlled: true,
                          backgroundColor: Colors.transparent,
                        );
                      },
                      child: CommonImageView(svgPath: Assets.imagesFilterIcon),
                    ),
                  ],
                ),
              ),
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                physics: BouncingScrollPhysics(),
                child: Row(
                  children: List.generate(4, (index) {
                    List<String> images = [
                      Assets.imagesP1,
                      Assets.imagesP3,
                      Assets.imagesP4,
                      Assets.imagesP1,
                    ];
                    return Padding(
                      padding: EdgeInsets.only(
                        right: 10,
                        left: (index == 0) ? 20 : 0,
                      ),
                      child: CommonImageView(
                        height: 150,
                        width: Get.width / 1.5,
                        radius: 12,
                        imagePath: images[index],
                      ),
                    );
                  }),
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
                child: SeeAllButton(title: "Categories", onTap: () {}),
              ),

              Padding(
                padding: AppSizes.HORIZONTAL,
                child: SizedBox(
                  child: GridView.builder(
                    itemCount: 8,
                    physics: NeverScrollableScrollPhysics(),
                    shrinkWrap: true,
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      mainAxisSpacing: 5,
                      crossAxisSpacing: 5,
                      mainAxisExtent: 230,
                    ),
                    itemBuilder: (BuildContext context, index) {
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
                      return FragranceCard(
                        image: items[index]['image'],
                        title: items[index]['title'],
                        rating: items[index]['rating'],
                        brandName: items[index]['brandName'],
                        currentPrice: items[index]['cPrice'],
                        beforePrice: items[index]['oPrice'],
                        onTap: () {
                          Get.to(() => PerfumeDetailsScreen());
                        },
                      );
                    },
                  ),
                ),
              ),
            ],
          ),
        ),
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

// filter_bottom_sheet

class FilterBottomSheet extends StatelessWidget {
  const FilterBottomSheet({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
      decoration: AppStyling().bottomSheetStyle(),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Grey drag bar
          Container(
            width: 40,
            height: 5,
            margin: const EdgeInsets.only(bottom: 20),
            decoration: BoxDecoration(
              color: Colors.grey.shade300,
              borderRadius: BorderRadius.circular(10),
            ),
          ),

          // Header with "Filters" and "Clear all"
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              MyText(text: 'Filters', size: 20, weight: FontWeight.w700),
              MyText(
                text: 'Clear all',
                size: 14,
                color: Colors.red,
                weight: FontWeight.w500,
                onTap: () {
                  // Clear filter logic here
                },
              ),
            ],
          ),
          const SizedBox(height: 24),

          // List of filter items
          ...['Sort', 'Categories', 'Price Range', 'Similarity Score']
              .map(
                (title) => Column(
                  children: [
                    Container(
                      padding: EdgeInsets.all(12),
                      decoration: AppStyling().myDecoration(
                        color: kCardsColor,
                        radius: 0,
                        borderColor: kTransperentColor,
                      ),
                      child: InkWell(
                        onTap: () {
                          switch (title) {
                            case 'Sort':
                              Get.back();
                              Get.bottomSheet(
                                SortBottomSheet(),
                                isScrollControlled: true,
                                backgroundColor: Colors.transparent,
                              );

                              break;
                            case 'Categories':
                              Get.back();
                              Get.bottomSheet(
                                CategoriesSheet(),
                                isScrollControlled: true,
                                backgroundColor: Colors.transparent,
                              );
                              break;
                            case 'Price Range':
                              Get.back();

                              Get.bottomSheet(
                                PriceRangeBottomSheet(),
                                isScrollControlled: true,
                                backgroundColor: Colors.transparent,
                              );

                              break;
                            case 'Similarity Score':
                              Get.back();
                              Get.bottomSheet(
                                SimilarityScoreBottomSheet(),
                                isScrollControlled: true,
                                backgroundColor: Colors.transparent,
                              );

                              break;
                          }
                        },
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            MyText(
                              text: title,
                              size: 14,
                              weight: FontWeight.w500,
                            ),
                            CommonImageView(
                              svgPath: Assets.imagesForwardArrowIcon,
                            ),
                          ],
                        ),
                      ),
                    ),

                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 12),
                      child: Divider(height: 1, color: kBorderGreyColor),
                    ),
                  ],
                ),
              )
              .toList(),

          const SizedBox(height: 24),

          // Apply Changes Button
          MyButton(
            onTap: () {
              Get.back();
            },
            buttonText: "Apply changes",
            backgroundColor: kSecondaryColor,
            mTop: 10,
            mBottom: 10,
          ),
          IOSBottomPadding(),
        ],
      ),
    );
  }
}

class SortBottomSheet extends StatelessWidget {
  final List<String> options = [
    'Relevance',
    'Price: Low to High',
    'Price: High to Low',
    'Newest Arrivals',
  ];

  SortBottomSheet({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(SortController());

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(30)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Grey drag bar
          Container(
            width: 40,
            height: 5,
            margin: const EdgeInsets.only(bottom: 20),
            decoration: BoxDecoration(
              color: Colors.grey.shade300,
              borderRadius: BorderRadius.circular(10),
            ),
          ),

          // Header with Sort and Reset
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              MyText(text: 'Sort', size: 20, weight: FontWeight.w700),
              MyText(
                text: 'Reset',
                size: 14,
                color: Colors.red,
                weight: FontWeight.w500,
                onTap: () => controller.reset(),
              ),
            ],
          ),
          const SizedBox(height: 20),

          // Radio Options
          ...options.map((option) {
            return Obx(() {
              bool selected = controller.selectedOption.value == option;
              return Column(
                children: [
                  Container(
                    padding: EdgeInsets.all(12),
                    decoration: AppStyling().myDecoration(
                      color: kCardsColor,
                      radius: 0,
                      borderColor: kTransperentColor,
                    ),
                    child: InkWell(
                      onTap: () => controller.select(option),
                      child: Row(
                        children: [
                          Icon(
                            selected
                                ? Icons.radio_button_checked
                                : Icons.radio_button_off,
                            color: selected ? Colors.purple : Colors.grey,
                          ),
                          MyText(
                            paddingLeft: 12,
                            text: option,
                            size: 14,
                            color: selected ? kTertiaryColor : kQuaternaryColor,
                            weight:
                                selected ? FontWeight.w500 : FontWeight.w400,
                          ),
                        ],
                      ),
                    ),
                  ),
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 12),
                    child: Divider(height: 1, color: kBorderGreyColor),
                  ),
                ],
              );
            });
          }).toList(),

          const SizedBox(height: 24),

          // Apply Changes Button
          MyButton(
            onTap: () {
              Get.back();
            },
            buttonText: "Apply changes",
            backgroundColor: kSecondaryColor,
            fontColor: Colors.white,
            mTop: 10,
            mBottom: 10,
          ),
          IOSBottomPadding(),
        ],
      ),
    );
  }
}

class CategoriesSheet extends StatelessWidget {
  CategoriesSheet({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
      decoration: const BoxDecoration(
        color: kPrimaryColor,
        borderRadius: BorderRadius.vertical(top: Radius.circular(30)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Grey drag bar
          Container(
            width: 40,
            height: 5,
            margin: const EdgeInsets.only(bottom: 20),
            decoration: BoxDecoration(
              color: Colors.grey.shade300,
              borderRadius: BorderRadius.circular(10),
            ),
          ),

          // Header with Sort and Reset
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              MyText(text: 'Categories', size: 20, weight: FontWeight.w700),
              MyText(
                text: 'Reset',
                size: 14,
                color: Colors.red,
                weight: FontWeight.w500,
                onTap: () {},
              ),
            ],
          ),
          const SizedBox(height: 20),

          MyTextField(hintText: 'Seach categories', hintSize: 14),

          const SizedBox(height: 24),

          MyButton(
            onTap: () {
              Get.back();
            },
            buttonText: "Apply changes",
            backgroundColor: kSecondaryColor,
            fontColor: Colors.white,
            mTop: 10,
            mBottom: 10,
          ),
          IOSBottomPadding(),
        ],
      ),
    );
  }
}

class SimilarityScoreBottomSheet extends StatelessWidget {
  final List<String> options = [
    '4.5 and above',
    '4.0 to 4.5',
    '3.5 to 4.0',
    '3.5 and below',
  ];

  SimilarityScoreBottomSheet({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(SortController());

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(30)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Grey drag bar
          Container(
            width: 40,
            height: 5,
            margin: const EdgeInsets.only(bottom: 20),
            decoration: BoxDecoration(
              color: Colors.grey.shade300,
              borderRadius: BorderRadius.circular(10),
            ),
          ),

          // Header with Sort and Reset
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              MyText(
                text: 'Similarity Score',
                size: 20,
                weight: FontWeight.w700,
              ),
              MyText(
                text: 'Reset',
                size: 14,
                color: Colors.red,
                weight: FontWeight.w500,
                onTap: () => controller.reset(),
              ),
            ],
          ),
          const SizedBox(height: 20),

          // Radio Options
          ...options.map((option) {
            return Obx(() {
              bool selected = controller.selectedOption.value == option;
              return Column(
                children: [
                  Container(
                    padding: EdgeInsets.all(12),
                    decoration: AppStyling().myDecoration(
                      color: kCardsColor,
                      radius: 0,
                      borderColor: kTransperentColor,
                    ),
                    child: InkWell(
                      onTap: () => controller.select(option),
                      child: Row(
                        children: [
                          Icon(
                            selected
                                ? Icons.check_circle
                                : Icons.radio_button_off,
                            color:
                                selected ? Colors.purple : Colors.grey.shade300,
                          ),
                          MyText(
                            paddingLeft: 12,
                            text: option,
                            size: 14,
                            color: selected ? kTertiaryColor : kQuaternaryColor,
                            weight:
                                selected ? FontWeight.w500 : FontWeight.w400,
                          ),
                        ],
                      ),
                    ),
                  ),
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 12),
                    child: Divider(height: 1, color: kBorderGreyColor),
                  ),
                ],
              );
            });
          }).toList(),

          const SizedBox(height: 24),

          // Apply Changes Button
          MyButton(
            onTap: () {
              Get.back();
            },
            buttonText: "Apply changes",
            backgroundColor: kSecondaryColor,
            fontColor: Colors.white,
            mTop: 10,
            mBottom: 10,
          ),
          IOSBottomPadding(),
        ],
      ),
    );
  }
}

class PriceRangeBottomSheet extends StatelessWidget {
  PriceRangeBottomSheet({super.key});

  final controller = Get.put(PriceRangeController());

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(30)),
      ),
      child: Obx(
        () => Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Grey drag bar
            Container(
              width: 40,
              height: 5,
              margin: const EdgeInsets.only(bottom: 20),
              decoration: BoxDecoration(
                color: Colors.grey.shade300,
                borderRadius: BorderRadius.circular(10),
              ),
            ),

            // Header
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                MyText(
                  text: 'Price Range',
                  size: 24,
                  weight: FontWeight.bold,
                  color: Colors.black,
                ),
                MyText(
                  text: 'Reset',
                  size: 14,
                  color: Colors.red,
                  weight: FontWeight.w500,
                  onTap: () => controller.reset(),
                ),
              ],
            ),
            const SizedBox(height: 24),

            // Price tags above slider
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 6,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(color: Colors.grey.shade300),
                  ),
                  child: MyText(
                    text: "\$${controller.min.value.toInt()}",
                    size: 14,
                    weight: FontWeight.w500,
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 6,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(color: Colors.grey.shade300),
                  ),
                  child: MyText(
                    text: "\$${controller.max.value.toInt()}",
                    size: 14,
                    weight: FontWeight.w500,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),

            // Slider
            RangeSlider(
              values: RangeValues(controller.min.value, controller.max.value),
              min: 0,
              max: 500,
              divisions: 100,
              activeColor: kTertiaryColor,
              inactiveColor: kTertiaryColor.withOpacity(0.2),
              onChanged: controller.updateSlider,
            ),
            const SizedBox(height: 12),

            // Text Fields
            Row(
              children: [
                Expanded(
                  child: MyTextField(
                    labelText: 'Min Price',
                    controller: controller.minController,
                    keyboardType: TextInputType.number,
                    suffix: SizedBox(
                      width: 30,

                      child: Center(
                        child: CommonImageView(
                          svgPath: Assets.imagesDollarIconV2,
                        ),
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                MyText(text: "–", size: 18),
                const SizedBox(width: 10),
                Expanded(
                  child: MyTextField(
                    labelText: 'Max Price',
                    controller: controller.maxController,
                    keyboardType: TextInputType.number,
                    suffix: SizedBox(
                      width: 30,

                      child: Center(
                        child: CommonImageView(
                          svgPath: Assets.imagesDollarIconV2,
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 16),

            // Button
            MyButton(
              onTap: () {
                // Apply logic here
                Get.back();
              },
              buttonText: "Apply changes",
              backgroundColor: kSecondaryColor,
              fontColor: Colors.white,
            ),
            IOSBottomPadding(),
          ],
        ),
      ),
    );
  }
}
