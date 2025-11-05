import 'package:dupe_dictionary_app/constants/app_colors.dart';
import 'package:dupe_dictionary_app/view/widget/my_text_widget.dart';
import 'package:flutter/material.dart';

class CheckBoxWidget extends StatelessWidget {
  final bool isChecked;
  final Function(bool?)? onChanged;
  final Color kborderColor;
  final bool haveCheckBoxTrue = false;

  CheckBoxWidget({
    super.key,
    this.isChecked = false,
    required this.onChanged,
    this.kborderColor = kBorderGreyColor,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 20,
      width: 20,
      child: Checkbox(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(5)),
        side: BorderSide(
          color:
              (isChecked == true)
                  ? kSecondaryColor
                  : const Color.fromARGB(255, 209, 210, 211),
        ),
        checkColor: Colors.white,
        activeColor: Colors.red,
        focusColor: Colors.amber,
        fillColor: MaterialStatePropertyAll(
          (isChecked == true) ? kSecondaryColor : kPrimaryColor,
        ),
        value: isChecked,
        onChanged: onChanged,
      ),
    );
  }
}

class RoundCheckBoxWidget extends StatelessWidget {
  final bool isChecked;
  final Function(bool?)? onChanged;
  final Color kborderColor;
  final String label;

  const RoundCheckBoxWidget({
    super.key,
    this.isChecked = false,
    required this.onChanged,
    this.kborderColor = kBorderGreyColor,
    this.label = "Circle CheckBox",
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        SizedBox(
          height: 20,
          width: 20,
          child: Checkbox(
            shape: const CircleBorder(), // <- Circular checkbox
            side: BorderSide(
              color:
                  isChecked
                      ? kTertiaryColor
                      : const Color.fromARGB(255, 209, 210, 211),
              width: 2,
            ),
            checkColor: Colors.white,
            activeColor: kTertiaryColor,
            fillColor: MaterialStateProperty.all(
              isChecked ? kTertiaryColor : kPrimaryColor,
            ),
            value: isChecked,
            onChanged: onChanged,
          ),
        ),

        MyText(
          paddingLeft: 8,
          text: label,
          size: 14,
          weight: FontWeight.w400,
          color: kQuaternaryColor,
        ),
      ],
    );
  }
}
