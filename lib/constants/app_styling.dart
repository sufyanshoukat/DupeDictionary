import 'package:dupe_dictionary_app/constants/app_colors.dart';
import 'package:flutter/material.dart';

class AppStyling {
  BoxDecoration myDecoration({
    Color color = kQuaternaryColor,
    double radius = 10,
    Color borderColor = kBorderGreyColor,
    double thickness = 1,
  }) {
    return BoxDecoration(
      color: color,
      borderRadius: BorderRadius.circular(radius),
      border: Border.all(color: borderColor, width: thickness),
    );
  }

  BoxDecoration allFourSideRaius({
    Color color = kPrimaryColor,
    double topLeft = 20,
    double topRight = 20,
    double bottomLeft = 0,
    double bottomRight = 0,
    Color borderColor = kTransperentColor,
    double thickness = 1,
  }) {
    return BoxDecoration(
      color: color,
      borderRadius: BorderRadius.only(
        topLeft: Radius.circular(topLeft),
        topRight: Radius.circular(topRight),
        bottomLeft: Radius.circular(bottomLeft),
        bottomRight: Radius.circular(bottomRight),
      ),
      border: Border.all(color: borderColor, width: thickness),
    );
  }

  BoxDecoration myShadowDecoration({
    Color color = kSecondaryColor,
    double radius = 10,
    Color borderColor = kTransperentColor,
  }) {
    return BoxDecoration(
      color: color,
      borderRadius: BorderRadius.circular(radius),
      border: Border.all(color: borderColor),
      boxShadow: [
        BoxShadow(
          color: Colors.black.withOpacity(.2),
          spreadRadius: 1,
          blurRadius: 10,
        ),
      ],
    );
  }

  BoxDecoration bottomSheetStyle() {
    return const BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.vertical(top: Radius.circular(30)),
    );
  }

  // BoxDecoration textureBKImage() {
  //   return BoxDecoration(
  //     image: DecorationImage(
  //       image: AssetImage(Assets.imagesGreenTextureBackground),
  //       fit: BoxFit.cover,
  //     ),
  //   );
  // }
}
