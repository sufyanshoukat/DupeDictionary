import 'package:dupe_dictionary_app/constants/app_colors.dart';
import 'package:dupe_dictionary_app/constants/app_fonts.dart';
import 'package:dupe_dictionary_app/view/widget/my_text_widget.dart';
import 'package:flutter/material.dart';

// ignore: must_be_immutable
class CustomTextField extends StatelessWidget {
  TextEditingController? controller = TextEditingController();
  final double radius;
  final double borderRadius;
  final Color borderColor;
  final double borderWidth;

  final Color focusedBorderColor;
  final double focusedBorderWidth;
  final Color outlineBorderColor;
  final double outlineBorderWidth;
  final String hintText;
  final double hintTextFontSize;
  final Color hintTextFontColor;
  final bool filled;
  final Color backgroundColor;
  final double contentPaddingLeft;
  final double contentPaddingRight;
  final double contentPaddingBottom;
  final double contentPaddingTop;
  final double left;
  final double right;
  final double top;
  final double bottom;

  final bool obscureText;
  final double iconScale;

  final bool havePrefixIcon;
  final bool haveSuffixIcon;

  final String? labelText;
  final bool haveTitleText;
  final Color lableColor;
  final Color txtColor;
  final bool enabled;
  final Widget? preffixWidget, suffixWidget;
  final GestureTapCallback? onSuffixTap;
  final VoidCallback? onTextFieldTap;
  final bool textFieldEnable, readOnly;
  final double height;

  //final bool needSvgInPrefix;

  CustomTextField({
    super.key,
    this.controller,
    this.radius = 10,
    this.enabled = true,
    this.suffixWidget,
    this.preffixWidget,
    this.onSuffixTap,
    this.borderRadius = 0,
    this.borderColor = kPrimaryColor,
    this.borderWidth = 0,
    this.focusedBorderColor = kTertiaryColor,
    this.focusedBorderWidth = 1,
    this.outlineBorderColor = kPrimaryColor,
    this.outlineBorderWidth = 1,
    this.hintText = 'Hint here',
    this.hintTextFontColor = kPrimaryColor,
    this.hintTextFontSize = 12,
    this.filled = true,
    this.backgroundColor = kPrimaryColor,
    this.contentPaddingLeft = 22,
    this.contentPaddingRight = 0,
    this.contentPaddingBottom = 0,
    this.contentPaddingTop = 0,
    this.left = 0,
    this.right = 0,
    this.top = 0,
    this.bottom = 0,
    this.haveSuffixIcon = false,
    this.obscureText = false,
    this.iconScale = 4,
    this.havePrefixIcon = false,
    this.labelText,
    this.haveTitleText = false,
    this.lableColor = kPrimaryColor,
    this.txtColor = kPrimaryColor,
    this.onTextFieldTap,
    this.textFieldEnable = true,
    this.readOnly = false,
    this.height = 45,
    //this.needSvgInPrefix = false,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(
        left: left,
        right: right,
        top: top,
        bottom: bottom,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          (haveTitleText == true)
              ? MyText(
                paddingBottom: 7,
                text: labelText ?? "lebel Text Here",
                size: 12,
                weight: FontWeight.w500,
                color: lableColor,
              )
              : SizedBox(),
          Container(
            height: height,
            child: TextFormField(
              obscureText: obscureText,
              readOnly: readOnly,
              enableInteractiveSelection: textFieldEnable,
              onTap: onTextFieldTap ?? null,
              cursorColor: kSecondaryColor,
              enabled: enabled,
              //onChanged: onChanged,
              style: TextStyle(color: txtColor),
              decoration: InputDecoration(
                prefixIcon:
                    (havePrefixIcon == false)
                        ? null
                        : Container(
                          width: 40,
                          child: Center(child: preffixWidget),
                        ),
                suffixIcon:
                    (haveSuffixIcon == false)
                        ? null
                        : Container(child: suffixWidget),
                filled: filled,
                fillColor: backgroundColor,
                hintText: hintText,
                hintStyle: TextStyle(
                  color: hintTextFontColor,
                  fontSize: hintTextFontSize,
                  fontWeight: FontWeight.w400,
                  fontFamily: AppFonts.SF_PRO_DISPLAY,
                ),
                border: outlineInputBorderDecoration(
                  r: borderRadius,
                  borderClr: borderColor,
                  width: borderRadius,
                ),
                focusedBorder: outlineInputBorderDecoration(
                  r: radius,
                  borderClr: focusedBorderColor,
                  width: focusedBorderWidth,
                ),
                enabledBorder: outlineInputBorderDecoration(
                  r: radius,
                  borderClr: outlineBorderColor,
                  width: outlineBorderWidth,
                ),
                disabledBorder: outlineInputBorderDecoration(
                  r: radius,
                  borderClr: outlineBorderColor,
                  width: outlineBorderWidth,
                ),
                contentPadding: EdgeInsets.only(
                  left: contentPaddingLeft,
                  bottom: contentPaddingBottom,
                  top: contentPaddingTop,
                  right: contentPaddingRight,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  OutlineInputBorder outlineInputBorderDecoration({
    double? r,
    Color? borderClr,
    double? width,
  }) {
    return OutlineInputBorder(
      borderRadius: BorderRadius.circular(r!),
      borderSide: BorderSide(color: borderClr!, width: width!),
    );
  }
}
