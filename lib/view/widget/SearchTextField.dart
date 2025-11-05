import 'package:dupe_dictionary_app/constants/app_colors.dart';
import 'package:dupe_dictionary_app/view/widget/common_image_view_widget.dart';
import 'package:dupe_dictionary_app/view/widget/custom_textfield.dart';
import 'package:flutter/material.dart';

class SearchTextField extends StatelessWidget {
  TextEditingController? controller = TextEditingController();
  String? hint, svgIcon;
  Color backgroundColor, borderColor, hintFontColor;

  SearchTextField({
    super.key,
    this.backgroundColor = kPrimaryColor,
    this.borderColor = kTransperentColor,
    this.hint,
    this.controller,
    this.hintFontColor = kPrimaryColor,
    this.svgIcon,
  });

  @override
  Widget build(BuildContext context) {
    return CustomTextField(
      controller: controller,
      havePrefixIcon: true,
      preffixWidget: CommonImageView(svgPath: svgIcon),
      hintText: hint ?? "Search for Students...",
      hintTextFontColor: hintFontColor,
      hintTextFontSize: 12,
      outlineBorderColor: borderColor,
      backgroundColor: backgroundColor,
    );
  }
}
