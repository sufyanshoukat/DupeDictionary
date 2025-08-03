import 'package:dupe_dictionary_app/constants/app_colors.dart';
import 'package:dupe_dictionary_app/view/widget/my_text_widget.dart';
import 'package:flutter/material.dart';

// ignore: must_be_immutable
class MyTextField extends StatefulWidget {
  MyTextField({
    Key? key,
    this.controller,
    this.hintText,
    this.labelText,
    this.onChanged,
    this.isObSecure = false,
    this.marginBottom = 16.0,
    this.maxLines = 1,
    this.labelSize,
    this.prefix,
    this.suffix,
    this.isReadOnly,
    this.onTap,
    this.validator,
    this.fillColor = Colors.white,
    this.strokColor = kBorderGreyColor,
    this.hintColor = kQuaternaryColor,
    this.hintWeight = FontWeight.w400,
    this.textInputAction = TextInputAction.next,
    this.keyboardType = TextInputType.text,
    this.hintSize,
  }) : super(key: key);

  String? labelText, hintText;
  TextEditingController? controller;
  ValueChanged<String>? onChanged;
  bool? isObSecure, isReadOnly;
  double? marginBottom;
  double? hintSize;
  int? maxLines;
  double? labelSize;
  Widget? prefix, suffix;
  final VoidCallback? onTap;
  String? Function(String?)? validator;
  Color? fillColor;
  Color? strokColor;
  Color? hintColor;
  FontWeight? hintWeight;
  TextInputAction textInputAction;
  TextInputType keyboardType;

  @override
  State<MyTextField> createState() => _MyTextFieldState();
}

class _MyTextFieldState extends State<MyTextField> {
  bool isFocused = false;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(bottom: widget.marginBottom!),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          if (widget.labelText != null)
            MyText(
              text: widget.labelText ?? '',
              size: widget.labelSize ?? 16,
              paddingBottom: 8,
              weight: FontWeight.w500,
            ),
          ClipRRect(
            borderRadius: BorderRadius.circular(100),
            child: Focus(
              onFocusChange: (focus) {
                setState(() {
                  isFocused = focus;
                });
              },
              child: TextFormField(
                keyboardType: widget.keyboardType,
                onTap: widget.onTap,
                validator: widget.validator,
                textAlignVertical:
                    widget.prefix != null || widget.suffix != null
                        ? TextAlignVertical.center
                        : null,
                cursorColor: isFocused ? kQuaternaryColor : kTertiaryColor,
                maxLines: widget.maxLines,
                readOnly: widget.isReadOnly ?? false,
                controller: widget.controller,
                onChanged: widget.onChanged,
                textInputAction: widget.textInputAction,
                obscureText: widget.isObSecure!,
                obscuringCharacter: '*',
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w400,
                  color: isFocused ? kSecondaryColor : kBlackColor,
                ),
                decoration: InputDecoration(
                  filled: true,
                  fillColor:
                      isFocused
                          ? kSecondaryColor.withOpacity(0.05)
                          : widget.fillColor,
                  prefixIcon: widget.prefix,
                  suffixIcon: widget.suffix,
                  contentPadding: EdgeInsets.symmetric(
                    horizontal: 15,
                    vertical: widget.maxLines! > 1 ? 15 : 0,
                  ),
                  hintText: widget.hintText,
                  hintStyle: TextStyle(
                    fontSize: widget.hintSize ?? 12,
                    color: widget.hintColor,
                    fontWeight: widget.hintWeight,
                  ),
                  border: InputBorder.none,
                  enabledBorder: OutlineInputBorder(
                    borderSide: BorderSide(
                      color:
                          isFocused
                              ? kSecondaryColor
                              : (widget.strokColor ?? Colors.black),
                      // kTextFieldBoarderColor,
                      width: 1,
                    ),
                    borderRadius: BorderRadius.circular(100),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderSide: BorderSide(
                      color:
                          isFocused
                              ? kSecondaryColor
                              : (widget.strokColor ?? Colors.black),
                      width: 1,
                    ),
                    borderRadius: BorderRadius.circular(100),
                  ),
                  errorBorder: InputBorder.none,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ignore: must_be_immutable
class MyTextField2 extends StatefulWidget {
  MyTextField2({
    Key? key,
    this.controller,
    this.hintText,
    this.labelText,
    this.onChanged,
    this.isObSecure = false,
    this.marginBottom = 16.0,
    this.maxLines = 1,
    this.labelSize,
    this.prefix,
    this.suffix,
    this.isReadOnly,
    this.onTap,
  }) : super(key: key);

  String? labelText, hintText;
  TextEditingController? controller;
  ValueChanged<String>? onChanged;
  bool? isObSecure, isReadOnly;
  double? marginBottom;
  int? maxLines;
  double? labelSize;
  Widget? prefix, suffix;
  final VoidCallback? onTap;

  @override
  State<MyTextField2> createState() => _MyTextField2State();
}

class _MyTextField2State extends State<MyTextField2> {
  bool isFocused = false;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(bottom: widget.marginBottom!),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          if (widget.labelText != null)
            MyText(
              text: widget.labelText ?? '',
              size: widget.labelSize ?? 12,
              paddingBottom: 6,
              weight: FontWeight.bold,
            ),
          ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: TextFormField(
              onTap: widget.onTap,
              textAlignVertical:
                  widget.prefix != null || widget.suffix != null
                      ? TextAlignVertical.center
                      : null,
              cursorColor: kTertiaryColor,
              maxLines: widget.maxLines,
              readOnly: widget.isReadOnly ?? false,
              controller: widget.controller,
              onChanged: widget.onChanged,
              textInputAction: TextInputAction.next,
              obscureText: widget.isObSecure!,
              obscuringCharacter: '*',
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w500,
                color: kTertiaryColor,
              ),
              decoration: InputDecoration(
                counterText: '',
                filled: true,
                fillColor: kPrimaryColor,
                prefixIcon: widget.prefix,
                suffixIcon: widget.suffix,
                contentPadding: EdgeInsets.symmetric(
                  horizontal: 15,
                  vertical: widget.maxLines! > 1 ? 15 : 0,
                ),
                hintText: widget.hintText,
                hintStyle: TextStyle(
                  fontSize: 14,
                  color: kQuaternaryColor,
                  fontWeight: FontWeight.w400,
                ),
                border: InputBorder.none,
                enabledBorder: OutlineInputBorder(
                  borderSide: BorderSide(color: kBorderGreyColor, width: 1),
                  borderRadius: BorderRadius.circular(8),
                ),
                focusedBorder: OutlineInputBorder(
                  borderSide: BorderSide(color: kSecondaryColor, width: 1),
                  borderRadius: BorderRadius.circular(8),
                ),
                errorBorder: InputBorder.none,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
