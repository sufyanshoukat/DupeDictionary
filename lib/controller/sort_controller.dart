// controllers/sort_controller.dart
import 'package:get/get.dart';

class SortController extends GetxController {
  final selectedOption = 'Relevance'.obs;

  void select(String option) {
    selectedOption.value = option;
  }

  void reset() {
    selectedOption.value = 'Relevance';
  }
}
