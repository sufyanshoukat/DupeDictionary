import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:dupe_dictionary_app/constants/app_colors.dart';
import 'package:dupe_dictionary_app/constants/app_sizes.dart';
import 'package:dupe_dictionary_app/view/screens/add_perfume/add_perfume_screen_two.dart';
import 'package:dupe_dictionary_app/view/widget/general_appbar.dart';
import 'package:dupe_dictionary_app/view/widget/ios_bottom_padding.dart';
import 'package:dupe_dictionary_app/view/widget/my_button.dart';
import 'package:dupe_dictionary_app/view/widget/my_text_field_widget.dart';
import 'package:dupe_dictionary_app/view/widget/my_text_widget.dart';
import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/get_navigation.dart';

class AddPerfumeScreenOne extends StatefulWidget {
  const AddPerfumeScreenOne({Key? key}) : super(key: key);

  @override
  State<AddPerfumeScreenOne> createState() => _AddPerfumeScreenOneState();
}

class _AddPerfumeScreenOneState extends State<AddPerfumeScreenOne> {
  String? selectedBrand;
  final List<String> brands = ['Maison de Luxe', 'Dior', 'Chanel', 'Gucci'];
  final List<String> scentProfiles = [
    'Floral',
    'Sweet',
    'Spicy',
    'Earthy',
    'Musky',
    'Amber',
  ];
  Set<String> selectedScentProfiles = {'Floral', 'Earthy', 'Musky'};
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: MyAppBar(title: "Add Perfume"),
      body: SingleChildScrollView(
        physics: BouncingScrollPhysics(),
        padding: AppSizes.DEFAULT,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            MyTextField(
              labelText: "Perfume Title",
              hintText: "e.g. Velvet Bloom Intense",
              marginBottom: 20,
              strokColor: kBorderGreyColor,
            ),
            MyText(
              text: "Brand",
              size: 16,
              weight: FontWeight.w500,
              paddingBottom: 8,
            ),
            _buildCustomDropdown(
              hint: "e.g. Maison de Luxe",
              value: selectedBrand,
              items: brands,
              onChanged: (value) {
                setState(() {
                  selectedBrand = value;
                });
              },
              marginBottom: 20,
            ),

            MyTextField2(
              labelText: "Description",
              labelSize: 16,
              hintText: "Describe the fragrance and who it's perfect for...",
              maxLines: 5,
              marginBottom: 20,
            ),

            MyTextField(
              labelText: "Similarity Match",
              hintText: "e.g. 92%",
              marginBottom: 20,
              strokColor: kBorderGreyColor,
              hintColor: kQuaternaryColor,
            ),

            MyTextField(
              labelText: "Price",
              hintText: "e.g. \$49.99",
              marginBottom: 20,
              strokColor: kBorderGreyColor,
              hintColor: kQuaternaryColor,
              keyboardType: TextInputType.number,
            ),
            MyText(
              text: "Scent Profile",
              size: 16,
              weight: FontWeight.w500,
              paddingBottom: 15,
            ),
            GridView.builder(
              shrinkWrap:
                  true, // Important: Makes GridView only take needed height
              physics:
                  const NeverScrollableScrollPhysics(), // Important: Disables GridView's own scrolling
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2, // 2 items horizontally
                crossAxisSpacing: 10.0, // horizontal space between chips
                mainAxisSpacing: 10.0, // vertical space between chips
                childAspectRatio: 3.0, // Adjust this as needed for chip height
              ),
              itemCount: scentProfiles.length,
              itemBuilder: (context, index) {
                final scent = scentProfiles[index];
                return _buildScentProfileChip(scent);
              },
            ),
          ],
        ),
      ),
      bottomNavigationBar: Padding(
        padding: AppSizes.DEFAULT,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            MyButton(
              onTap: () {
                Get.to(() => AddPerfumeScreenTwo());
              },
              buttonText: "Next",
            ),
            IOSBottomPadding(),
          ],
        ),
      ),
    );
  }

  Widget _buildCustomDropdown({
    required String hint,
    required String? value,
    required List<String> items,
    required ValueChanged<String?> onChanged,
    double marginBottom = 0.0,
  }) {
    return Padding(
      padding: EdgeInsets.only(bottom: marginBottom),
      child: Container(
        decoration: BoxDecoration(
          color: kPrimaryColor, // White background
          borderRadius: BorderRadius.circular(100), // Rounded corners
          border: Border.all(
            color: kBorderGreyColor, // Border color
            width: 1,
          ),
        ),
        child: DropdownButtonHideUnderline(
          child: DropdownButton2<String>(
            isExpanded: true,
            hint: MyText(
              text: hint,
              size: 14,
              color: kQuaternaryColor, // Hint text color
              weight: FontWeight.w400,
            ),
            items:
                items
                    .map(
                      (item) => DropdownMenuItem<String>(
                        value: item,
                        child: MyText(
                          text: item,
                          size: 14,
                          color: kBlackColor, // Item text color
                          weight: FontWeight.w400,
                        ),
                      ),
                    )
                    .toList(),
            value: value,
            onChanged: onChanged,
            iconStyleData: IconStyleData(
              icon: Icon(Icons.keyboard_arrow_down, color: kQuaternaryColor),
              iconSize: 24,
            ),
            buttonStyleData: ButtonStyleData(
              height: 50,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              width: double.infinity,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(100),
                border: Border.all(color: kBorderGreyColor),
                color: kPrimaryColor,
              ),
            ),
            menuItemStyleData: const MenuItemStyleData(height: 40),
            dropdownStyleData: DropdownStyleData(
              maxHeight: 200,
              width: 160,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(14),
                color: kPrimaryColor,
              ),
              offset: const Offset(-5, 0),
              scrollbarTheme: ScrollbarThemeData(
                radius: const Radius.circular(40),
                thickness: MaterialStateProperty.all<double>(6),
                thumbVisibility: MaterialStateProperty.all<bool>(true),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildScentProfileChip(String scent) {
    bool isSelected = selectedScentProfiles.contains(scent);
    return GestureDetector(
      onTap: () {
        setState(() {
          if (isSelected) {
            selectedScentProfiles.remove(scent);
          } else {
            selectedScentProfiles.add(scent);
          }
        });
      },
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
        decoration: BoxDecoration(
          color:
              isSelected
                  ? kTertiaryColor.withValues(alpha: 0.1) // Light purple
                  : Colors.white, // White
          borderRadius: BorderRadius.circular(100),
          border: Border.all(
            color: isSelected ? kTertiaryColor : kBorderGreyColor,
            width: 1,
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min, // To make the row take minimum space
          children: [
            (isSelected)
                ? Icon(Icons.check_circle, color: kTertiaryColor, size: 16)
                : Icon(
                  Icons.circle_outlined,
                  color: kBorderGreyColor,
                  size: 16,
                ),
            if (isSelected) const SizedBox(width: 5),
            MyText(
              paddingLeft: 6,
              text: scent,
              size: 14,
              weight: FontWeight.w400,
              color: isSelected ? kTertiaryColor : kQuaternaryColor,
            ),
          ],
        ),
      ),
    );
  }
}
