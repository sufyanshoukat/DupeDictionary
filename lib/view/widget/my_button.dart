import 'package:dupe_dictionary_app/constants/app_colors.dart';
import 'package:dupe_dictionary_app/view/widget/common_image_view_widget.dart';
import 'package:dupe_dictionary_app/view/widget/my_text_widget.dart';
import 'package:flutter/material.dart';

// ignore: must_be_immutable
class MyButton extends StatelessWidget {
  MyButton({
    required this.onTap,
    required this.buttonText,
    this.height = 48,
    this.backgroundColor = kSecondaryColor,
    this.fontColor = kPrimaryColor,
    this.fontSize = 16,
    this.outlineColor = kTransperentColor,
    this.radius = 40,
    this.svgIcon,
    this.svgIconColor,
    this.haveSvg = false,
    this.mBottom = 0,
    this.mTop = 0,
    this.iconSize,
    this.fontWeight = FontWeight.w500,
  });

  final String buttonText;
  final VoidCallback onTap;
  final double? height;
  final double radius;
  final double fontSize;
  final Color outlineColor;
  final Color backgroundColor, fontColor;
  final Color? svgIconColor;
  final String? svgIcon;
  final bool haveSvg;
  final double? iconSize;
  final double mTop, mBottom;
  final FontWeight fontWeight;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(top: mTop, bottom: mBottom),
      height: height,
      decoration: BoxDecoration(
        color: backgroundColor,
        border: Border.all(color: outlineColor),
        // boxShadow: [
        //   BoxShadow(
        //     offset: Offset(0, 4),
        //     color: kPrimaryColor.withOpacity(0.25),
        //     blurRadius: 15,
        //     spreadRadius: 0,
        //   ),
        // ],
        borderRadius: BorderRadius.circular(radius),
      ),
      child: Material(
        color: kTransperentColor,
        child: InkWell(
          onTap: onTap,
          splashColor: kPrimaryColor.withOpacity(0.1),
          highlightColor: kTertiaryColor.withOpacity(0.1),
          borderRadius: BorderRadius.circular(10),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              (haveSvg == true)
                  ? CommonImageView(
                    svgPath: svgIcon,
                    //svgIconColor: svgIconColor,
                    // height: iconSize,
                    // width: iconSize,
                  )
                  : SizedBox(),
              MyText(
                paddingLeft: (haveSvg == true) ? 10 : 0,
                text: buttonText,
                size: fontSize,
                color: fontColor,
                weight: fontWeight,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
