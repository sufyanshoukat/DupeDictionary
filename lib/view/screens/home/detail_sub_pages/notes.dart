import 'package:dupe_dictionary_app/constants/app_colors.dart';
import 'package:dupe_dictionary_app/constants/app_images.dart';
import 'package:dupe_dictionary_app/view/screens/home/detail_sub_pages/description.dart';
import 'package:dupe_dictionary_app/view/widget/fragrance_card.dart';
import 'package:dupe_dictionary_app/view/widget/my_text_widget.dart';
import 'package:flutter/material.dart';

class Notes extends StatefulWidget {
  const Notes({super.key});

  @override
  State<Notes> createState() => _NotesState();
}

class _NotesState extends State<Notes> {
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          padding: EdgeInsets.symmetric(vertical: 12, horizontal: 20),
          decoration: onlyBorderDecoration(),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              MyText(text: "Top Notes", size: 14, weight: FontWeight.w500),
              Row(
                children: [
                  MyText(
                    paddingLeft: 8,
                    text: "Blackcurrant, Pear",
                    size: 12,
                    weight: FontWeight.w400,
                    color: kQuaternaryColor,
                  ),
                ],
              ),
            ],
          ),
        ),
        Container(
          padding: EdgeInsets.symmetric(vertical: 12, horizontal: 20),
          decoration: onlyBorderDecoration(),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              MyText(text: "Middle Notes", size: 14, weight: FontWeight.w500),
              Row(
                children: [
                  MyText(
                    paddingLeft: 8,
                    textOverflow: TextOverflow.ellipsis,
                    text: "Iris, Jasmine, Orange Blossom",
                    size: 12,
                    weight: FontWeight.w400,
                    color: kQuaternaryColor,
                  ),
                ],
              ),
            ],
          ),
        ),
        Container(
          padding: EdgeInsets.symmetric(vertical: 12, horizontal: 20),
          decoration: onlyBorderDecoration(isBottomBorder: true),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              MyText(text: "Base Notes", size: 14, weight: FontWeight.w500),
              Row(
                children: [
                  MyText(
                    maxLines: 1,
                    textOverflow: TextOverflow.ellipsis,
                    text: "Praline, Vanilla, Patchouli, Tonka Bean",
                    size: 12,
                    weight: FontWeight.w400,
                    color: kQuaternaryColor,
                  ),
                ],
              ),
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
    );
  }
}
