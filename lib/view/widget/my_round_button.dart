import 'package:dupe_dictionary_app/constants/app_colors.dart';
import 'package:flutter/material.dart';

class MyRoundButton extends StatelessWidget {
  final double height, width, splashRadius;
  final Color color, splashColor, borderColor;
  final VoidCallback onTap;
  final Widget child;
  final double borderStroke;
  final bool isRounded;

  const MyRoundButton({
    super.key,
    this.height = 36,
    this.width = 36,
    this.color = kTransperentColor,
    required this.onTap,
    required this.child,
    this.splashColor = kTertiaryColor,
    this.splashRadius = 36,
    this.borderColor = kTextFieldFillColor,
    this.borderStroke = 1,
    this.isRounded = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: height,
      width: width,
      decoration: BoxDecoration(
        color: color,
        shape: (isRounded) ? BoxShape.circle : BoxShape.rectangle,
        borderRadius: (isRounded) ? null : BorderRadius.circular(8),
        border: Border.all(
          color: borderColor.withOpacity(0.5),
          width: borderStroke,
        ),
      ),
      child: Material(
        color: kTransperentColor,
        child: InkWell(
          onTap: onTap,
          radius: splashRadius,
          splashColor: splashColor.withOpacity(.1),
          borderRadius:
              (isRounded)
                  ? BorderRadius.circular(50)
                  : BorderRadius.circular(15),
          child: Center(child: child),
        ),
      ),
    );
  }
}
