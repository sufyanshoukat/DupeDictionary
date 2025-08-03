import 'package:dupe_dictionary_app/constants/app_colors.dart';
import 'package:dupe_dictionary_app/constants/app_sizes.dart';
import 'package:dupe_dictionary_app/constants/app_styling.dart';
import 'package:dupe_dictionary_app/view/screens/home/home.dart';
import 'package:dupe_dictionary_app/view/widget/my_button.dart';
import 'package:dupe_dictionary_app/view/widget/my_text_widget.dart';
import 'package:flutter/material.dart';

class Reviews extends StatefulWidget {
  const Reviews({super.key});

  @override
  State<Reviews> createState() => _ReviewsState();
}

class _ReviewsState extends State<Reviews> {
  @override
  Widget build(BuildContext context) {
    return Column(children: [ReviewSummaryWidget()]);
  }
}

class ReviewSummaryWidget extends StatelessWidget {
  const ReviewSummaryWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: AppSizes.HORIZONTAL,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Overall Rating and Recommended Percentage
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      MyText(
                        paddingLeft: 4.5,
                        text: "4.5",
                        size: 20,
                        weight: FontWeight.w500,
                      ),
                      Icon(Icons.star, color: Colors.orange, size: 28),
                    ],
                  ),
                  MyText(
                    paddingBottom: 27,
                    text: "273 Reviews",
                    size: 12,
                    weight: FontWeight.w400,
                    color: kQuaternaryColor,
                  ),

                  MyText(text: "88%", size: 20, weight: FontWeight.w500),
                  MyText(
                    paddingBottom: 27,
                    text: "Recommended",
                    size: 12,
                    weight: FontWeight.w400,
                    color: kQuaternaryColor,
                  ),
                ],
              ),
              SizedBox(width: 20), // Spacer
              Expanded(
                child: Column(
                  children: [
                    _buildStarRatingBar(context, 5, 0.9), // 5 stars, 90% fill
                    _buildStarRatingBar(context, 4, 0.7), // 4 stars, 70% fill
                    _buildStarRatingBar(context, 3, 0.5), // 3 stars, 50% fill
                    _buildStarRatingBar(context, 2, 0.3), // 2 stars, 30% fill
                    _buildStarRatingBar(context, 1, 0.2), // 1 star, 20% fill
                  ],
                ),
              ),
            ],
          ),
          // Write Your Review Button
          SizedBox(height: 16),

          MyButton(
            onTap: () {},
            buttonText: "Write your review",
            backgroundColor: kPrimaryColor,
            outlineColor: kSecondaryColor,
            fontColor: kSecondaryColor,
          ),
          SizedBox(height: 25),

          // Top Reviews Section
          SeeAllButton(title: "Top Reviews", onTap: () {}),

          SizedBox(height: 8),

          // List of Reviews
          _buildReviewItem(
            context,
            'Maria F.',
            4.5,
            '11 April 2025',
            'Smells almost identical to the original! I wore it to brunch and got three compliments in two hours.',
          ),
          _buildReviewItem(
            context,
            'Sam P.',
            4.9,
            '25 March 2025',
            'I love how long it lasts, and it doesn\'t feel synthetic like some dunes. Totally worth it!',
          ),
          // You can add more review items here
        ],
      ),
    );
  }

  Widget _buildStarRatingBar(
    BuildContext context,
    int starCount,
    double fillPercentage,
  ) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4.0),
      child: Row(
        children: [
          MyText(
            paddingRight: 8,
            text: '$starCount',
            size: 14,
            weight: FontWeight.w400,
          ),

          Expanded(
            child: ClipRRect(
              borderRadius: BorderRadius.circular(5.0),
              child: LinearProgressIndicator(
                value: fillPercentage,
                backgroundColor: kSecondaryColor.withValues(alpha: 0.3),
                valueColor: AlwaysStoppedAnimation<Color>(kSecondaryColor),
                minHeight: 10,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildReviewItem(
    BuildContext context,
    String name,
    double rating,
    String date,
    String reviewText,
  ) {
    return Container(
      decoration: AppStyling().myDecoration(
        color: kCardsColor,
        borderColor: kTransperentColor,
      ),
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 12, vertical: 12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                MyText(text: name, size: 14, weight: FontWeight.w700),
                MyText(
                  text: date,
                  size: 12,
                  weight: FontWeight.w400,
                  color: kQuaternaryColor,
                ),
              ],
            ),
            SizedBox(height: 4),
            Row(
              children: [
                Icon(Icons.star, color: kSecondaryColor, size: 16),
                MyText(
                  paddingLeft: 5,
                  text: "$rating",
                  size: 12,
                  weight: FontWeight.w500,
                  color: kQuaternaryColor,
                ),
              ],
            ),
            MyText(
              paddingTop: 12,
              text: reviewText,
              size: 12,
              weight: FontWeight.w400,
              color: kQuaternaryColor,
            ),
          ],
        ),
      ),
    );
  }
}
