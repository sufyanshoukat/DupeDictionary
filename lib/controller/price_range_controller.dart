// controllers/price_range_controller.dart
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class PriceRangeController extends GetxController {
  RxDouble min = 20.0.obs;
  RxDouble max = 50.0.obs;

  final minController = TextEditingController(text: "20");
  final maxController = TextEditingController(text: "50");

  void updateSlider(RangeValues values) {
    min.value = values.start;
    max.value = values.end;

    minController.text = values.start.toInt().toString();
    maxController.text = values.end.toInt().toString();
  }

  void reset() {
    min.value = 20.0;
    max.value = 50.0;
    minController.text = "20";
    maxController.text = "50";
  }
}
