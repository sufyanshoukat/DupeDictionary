import 'package:dupe_dictionary_app/constants/app_colors.dart';
import 'package:dupe_dictionary_app/constants/app_images.dart';
import 'package:dupe_dictionary_app/view/widget/common_image_view_widget.dart';
import 'package:dupe_dictionary_app/view/widget/my_button.dart';
import 'package:dupe_dictionary_app/view/widget/my_text_widget.dart';
import 'package:flutter/material.dart';

class SuccessfullDialog extends StatelessWidget {
  final String title, congratsText, btnText;
  final VoidCallback onTap;
  const SuccessfullDialog({
    super.key,
    required this.title,
    required this.congratsText,
    required this.btnText,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Container(
          margin: EdgeInsets.symmetric(horizontal: 10),
          padding: EdgeInsets.all(18),
          decoration: BoxDecoration(
            color: kPrimaryColor,
            borderRadius: BorderRadius.circular(24),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Center(
                child: CommonImageView(svgPath: Assets.imagesDone, height: 118),
              ),
              MyText(
                text: title,
                size: 18,
                weight: FontWeight.w700,
                textAlign: TextAlign.center,
                paddingTop: 16,
                paddingBottom: 8,
              ),
              MyText(
                text: congratsText,
                size: 12,
                weight: FontWeight.w500,
                color: kQuaternaryColor,
                lineHeight: 1.6,
                paddingBottom: 24,
                textAlign: TextAlign.center,
              ),
              MyButton(buttonText: btnText, onTap: onTap),
            ],
          ),
        ),
      ],
    );
  }
}
