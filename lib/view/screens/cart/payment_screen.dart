import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:dupe_dictionary_app/constants/app_colors.dart';
import 'package:dupe_dictionary_app/constants/app_images.dart';
import 'package:dupe_dictionary_app/constants/app_sizes.dart';
import 'package:dupe_dictionary_app/constants/app_styling.dart';
import 'package:dupe_dictionary_app/view/widget/checkbox_widget.dart';
import 'package:dupe_dictionary_app/view/widget/common_image_view_widget.dart';
import 'package:dupe_dictionary_app/view/widget/custom_dialog_widget.dart';
import 'package:dupe_dictionary_app/view/widget/general_appbar.dart';
import 'package:dupe_dictionary_app/view/widget/ios_bottom_padding.dart';
import 'package:dupe_dictionary_app/view/widget/my_button.dart';
import 'package:dupe_dictionary_app/view/widget/my_round_button.dart';
import 'package:dupe_dictionary_app/view/widget/my_text_field_widget.dart';
import 'package:dupe_dictionary_app/view/widget/my_text_widget.dart';
import 'package:dupe_dictionary_app/view/widget/successfull_dialog_widget.dart';
import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';

class PaymentScreen extends StatefulWidget {
  PaymentScreen({Key? key}) : super(key: key);

  @override
  State<PaymentScreen> createState() => _PaymentScreenState();
}

class _PaymentScreenState extends State<PaymentScreen> {
  bool checkBoxValue = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: MyAppBar(title: "Your Cart"),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Top Bar with item count and total
            Container(
              padding: EdgeInsets.symmetric(vertical: 11, horizontal: 16.0),
              color: kSecondaryColor.withValues(alpha: 0.1),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  MyText(
                    text: '3 items',
                    size: 12,
                    color: kSecondaryColor,
                    weight: FontWeight.w500,
                  ),
                  MyText(text: ' • ', size: 14, color: kSecondaryColor),
                  MyText(
                    text: 'Total \$113.79',
                    size: 12,
                    color: kSecondaryColor,
                    weight: FontWeight.w500,
                  ),
                ],
              ),
            ),

            Padding(
              padding: AppSizes.DEFAULT,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  MyText(
                    text: "Shipping Address",
                    size: 16,
                    weight: FontWeight.w700,
                    paddingBottom: 12,
                  ),

                  MyTextField(
                    isReadOnly: true,
                    hintText: "Add Address",
                    hintSize: 14,
                    hintWeight: FontWeight.w500,
                    hintColor: kBlackColor,
                    fillColor: kQuaternaryColor.withValues(alpha: 0.2),
                    prefix: SizedBox(
                      width: 50,
                      child: Center(
                        child: CommonImageView(
                          svgPath: Assets.imagesCarShippingImage,
                        ),
                      ),
                    ),
                    suffix: SizedBox(
                      width: 50,
                      child: Center(
                        child: CommonImageView(
                          svgPath: Assets.imagesForwardArrowIcon,
                        ),
                      ),
                    ),
                    onTap: () {
                      Get.bottomSheet(
                        isDismissible: true,
                        isScrollControlled: true,
                        Container(
                          height: Get.height * 0.8,
                          decoration: AppStyling().bottomSheetStyle(),
                          child: AddAddressScreen(),
                        ),
                      );

                      // Get.bottomSheet(
                      //   Container(
                      //     decoration: AppStyling().bottomSheetStyle(),
                      //     child: AddressBottomSheet(),
                      //   ),
                      //  );
                    },
                  ),

                  MyText(
                    paddingTop: 40,
                    text: "Payment",
                    size: 16,
                    weight: FontWeight.w700,
                    paddingBottom: 12,
                  ),

                  // MyText(
                  //   text: "Name on Card",
                  //   size: 14,
                  //   weight: FontWeight.w500,
                  //   paddingBottom: 8,
                  // ),
                  MyTextField(
                    labelText: "Name on Card",
                    labelSize: 16,
                    hintText: "John Doe",
                    isObSecure: false,
                    hintColor: kBlackColor, // Make hint text black
                    strokColor: kBorderGreyColor,
                    marginBottom: 16,
                  ),

                  MyTextField(
                    labelText: "Card Number",
                    labelSize: 16,
                    hintText: "------",
                    isObSecure: false,
                    fillColor: kTertiaryColor.withOpacity(0.1),
                    strokColor: kTertiaryColor,
                    suffix: Icon(Icons.check_circle, color: kTertiaryColor),
                    hintColor: kTertiaryColor,
                    hintWeight: FontWeight.w400,
                    marginBottom: 16,
                  ),

                  Row(
                    children: [
                      Expanded(
                        child: MyTextField(
                          labelText: "Expiry Date",
                          labelSize: 16,
                          hintText: "02/29",
                          isObSecure: false,
                          suffix: SizedBox(
                            width: 40,
                            child: Center(
                              child: CommonImageView(
                                svgPath: Assets.imagesCalendar,
                              ),
                            ),
                          ),
                          strokColor: kBorderGreyColor,
                        ),
                      ),
                      SizedBox(width: 20),
                      Expanded(
                        child: MyTextField(
                          labelText: "Expiry Date",
                          labelSize: 16,
                          hintText: "112",
                          isObSecure: true,
                          strokColor: kBorderGreyColor,
                        ),
                      ),
                    ],
                  ),

                  RoundCheckBoxWidget(
                    isChecked: checkBoxValue,
                    onChanged: (v) {
                      (checkBoxValue)
                          ? checkBoxValue = false
                          : checkBoxValue = true;

                      setState(() {});
                    },
                    label: "Save this card",
                  ),
                ],
              ),
            ),

            MyText(
              text: "3 Items",
              size: 16,
              weight: FontWeight.w700,
              paddingTop: 40,
              paddingBottom: 12,
              paddingLeft: 20,
            ),
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: List.generate(
                  4,
                  (index) => Padding(
                    padding: EdgeInsets.only(left: (index == 0) ? 20 : 10),
                    child: _buildItemCard(
                      imagePath: Assets.imagesP4, // Placeholder image
                      title: "La Vie Est Belle",
                      subtitle: "by Lanoline",
                      price: "\$ 35.00",
                      oldPrice: "\$ 46.69",
                    ),
                  ),
                ),
              ),
            ),
            SizedBox(height: 25),
            Padding(
              padding: AppSizes.HORIZONTAL,
              child: Column(
                children: [
                  _buildOrderSummaryRow("Order Number", "466516823"),
                  _buildOrderSummaryRow("Order Date", "Feb 14, 2025"),

                  Padding(
                    padding: EdgeInsets.symmetric(vertical: 12),
                    child: Divider(
                      thickness: 1,
                      color: kQuaternaryColor.withValues(alpha: 0.2),
                    ),
                  ),

                  _buildOrderSummaryRow("Order Total", "\$ 113.79"),
                  _buildOrderSummaryRow("Service Charges", "\$ 8.50"),

                  Padding(
                    padding: EdgeInsets.symmetric(vertical: 12),
                    child: Divider(
                      thickness: 1,
                      color: kQuaternaryColor.withValues(alpha: 0.2),
                    ),
                  ),

                  _buildOrderSummaryRow(
                    "Total Amount",
                    "\$ 122.99",
                    isBold: true,
                    fontSize: 18,
                  ),
                ],
              ),
            ),

            SizedBox(height: 30),
          ],
        ),
      ),
      bottomNavigationBar: Padding(
        padding: EdgeInsets.only(left: 20, right: 20, bottom: 20, top: 2),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            MyButton(
              mTop: 10,
              mBottom: 10,
              onTap: () {
                Get.dialog(
                  CustomDialog(
                    child: SuccessfullDialog(
                      title: 'Payment Successful!',
                      congratsText:
                          'Thanks for your purchase! A confirmation email with tracking details will be sent soon.',
                      btnText: 'Continue shopping',
                      onTap: () {
                        Get.back();
                      },
                    ),
                  ),
                );
              },
              buttonText: "Pay Now| \$122.99",
            ),
            Wrap(
              alignment: WrapAlignment.center,
              children: [
                MyText(
                  text: "Your payment is secure and encrypted via",
                  size: 12,
                  weight: FontWeight.w400,
                  color: kQuaternaryColor,
                ),
                MyText(
                  paddingLeft: 5,
                  text: "Strip",
                  size: 12,
                  weight: FontWeight.w500,
                  color: kTertiaryColor,
                ),
              ],
            ),
            IOSBottomPadding(),
          ],
        ),
      ),
    );
  }

  Widget _buildItemCard({
    required String imagePath,
    required String title,
    required String subtitle,
    required String price,
    String? oldPrice,
  }) {
    return Container(
      padding: EdgeInsets.symmetric(vertical: 8, horizontal: 8),
      width: 231, // Fixed width for the item card
      decoration: AppStyling().myDecoration(
        borderColor: kBorderGreyColor,
        color: kTransperentColor,
      ),
      child: Row(
        children: [
          CommonImageView(
            radius: 6,
            imagePath: imagePath,
            height: 90,
            width: 90,
            fit: BoxFit.cover,
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              MyText(
                text: title,
                size: 14,
                weight: FontWeight.w500,
                maxLines: 1,
                textOverflow: TextOverflow.ellipsis,
                paddingBottom: 2,
                paddingLeft: 12,
              ),
              MyText(
                text: subtitle,
                size: 12,
                color: kQuaternaryColor,
                paddingBottom: 5,
                paddingLeft: 12,
              ),
              Padding(
                padding: EdgeInsets.only(left: 12),
                child: Row(
                  children: [
                    MyText(
                      text: price,
                      size: 14,
                      weight: FontWeight.bold,
                      color: kSecondaryColor, // Example: green for price
                    ),
                    if (oldPrice != null) ...[
                      SizedBox(width: 5),
                      MyText(
                        text: oldPrice,
                        size: 12,
                        color: kQuaternaryColor,
                        decoration: TextDecoration.lineThrough,
                      ),
                    ],
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildOrderSummaryRow(
    String label,
    String value, {
    bool isBold = false,
    double fontSize = 16,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 5.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          MyText(
            text: label,
            size: fontSize,
            weight: isBold ? FontWeight.w500 : FontWeight.w400,
            color: isBold ? kBlackColor : kQuaternaryColor,
          ),
          MyText(
            text: value,
            size: fontSize,
            weight: isBold ? FontWeight.w500 : FontWeight.w400,
            color: isBold ? kBlackColor : kQuaternaryColor,
          ),
        ],
      ),
    );
  }
}

// ------------------ Adress Bottom Sheet ---------------------

class AddAddressScreen extends StatefulWidget {
  const AddAddressScreen({Key? key}) : super(key: key);

  @override
  State<AddAddressScreen> createState() => _AddAddressScreenState();
}

class _AddAddressScreenState extends State<AddAddressScreen> {
  String? selectedCity;
  String? selectedCountry;
  String? selectedStateRegion;
  String? selectedZipCode;

  final List<String> cities = ['Berlin', 'Munich', 'Hamburg'];
  final List<String> countries = ['Germany', 'France', 'Spain'];
  final List<String> statesRegions = ['Bavaria', 'Berlin', 'Hesse'];
  final List<String> zipCodes = ['80331', '10115', '20095'];

  String selectedLabel = 'Home'; // Default selected label

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: EdgeInsets.all(20.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Align(
            alignment: Alignment.center,
            child: Container(
              margin: EdgeInsets.only(top: 0, bottom: 10),
              height: 5,
              width: 60,
              decoration: AppStyling().myDecoration(
                color: kBorderGreyColor,
                radius: 100,
              ),
            ),
          ),
          MyText(
            text: "Add Address",
            size: 20,
            weight: FontWeight.w700,
            paddingBottom: 16,
          ),
          MyTextField(
            labelText: "Address",
            hintText: "Leibnizstraße 16, Wohnheim 6, No: 8X",
            marginBottom: 10,
            suffix: Icon(Icons.location_on_outlined, color: kQuaternaryColor),
            strokColor: kBorderGreyColor,
            hintColor: kQuaternaryColor, // Match hint color from image
          ),
          Padding(
            padding: const EdgeInsets.only(bottom: 25.0),
            child: InkWell(
              onTap: () {},
              child: Row(
                children: [
                  Icon(Icons.add, color: kTertiaryColor),
                  MyText(
                    paddingLeft: 7,
                    text: "Street Address 2 (Optional)",
                    size: 12,
                    weight: FontWeight.w400,
                    color: kTertiaryColor,
                  ),
                ],
              ),
            ),
          ),
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    MyText(
                      text: "City",
                      size: 16,
                      weight: FontWeight.w500,
                      paddingBottom: 8,
                    ),
                    _buildCustomDropdown(
                      hint: "Berlin",
                      value: selectedCity,
                      items: cities,
                      onChanged: (value) {
                        setState(() {
                          selectedCity = value;
                        });
                      },
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 20),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    MyText(
                      text: "Country",
                      size: 16,
                      weight: FontWeight.w500,
                      paddingBottom: 8,
                    ),
                    _buildCustomDropdown(
                      hint: "Germany",
                      value: selectedCountry,
                      items: countries,
                      onChanged: (value) {
                        setState(() {
                          selectedCountry = value;
                        });
                      },
                    ),
                  ],
                ),
              ),
            ],
          ),
          SizedBox(height: 20),
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    MyText(
                      text: "State/Region",
                      size: 16,
                      weight: FontWeight.w500,
                      paddingBottom: 8,
                    ),
                    _buildCustomDropdown(
                      hint: "Bavaria",
                      value: selectedStateRegion,
                      items: statesRegions,
                      onChanged: (value) {
                        setState(() {
                          selectedStateRegion = value;
                        });
                      },
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 20),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    MyText(
                      text: "ZIP Code",
                      size: 16,
                      weight: FontWeight.w500,
                      paddingBottom: 8,
                    ),
                    _buildCustomDropdown(
                      hint: "80331",
                      value: selectedZipCode,
                      items: zipCodes,
                      onChanged: (value) {
                        setState(() {
                          selectedZipCode = value;
                        });
                      },
                    ),
                  ],
                ),
              ),
            ],
          ),

          MyText(
            paddingTop: 16,
            text: "Label",
            size: 16,
            weight: FontWeight.bold,
            paddingBottom: 8,
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: List.generate(4, (index) {
              List<String> items = ['Home', 'Office', "Partner", 'Other'];
              return _buildLabelChip('${items[index]}');
            }),
          ),
          SizedBox(height: 36),
          MyButton(onTap: () {}, buttonText: "Apply Changes"),
          SizedBox(height: 36),
        ],
      ),
    );
  }

  Widget _buildCustomDropdown({
    required String hint,
    required String? value,
    required List<String> items,
    required ValueChanged<String?> onChanged,
  }) {
    return Container(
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
    );
  }

  Widget _buildLabelChip(String labelText) {
    bool isSelected = selectedLabel == labelText;
    return GestureDetector(
      onTap: () {
        setState(() {
          selectedLabel = labelText;
        });
      },
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 13, vertical: 13),
        decoration: BoxDecoration(
          color:
              isSelected
                  ? kSecondaryColor.withOpacity(0.1) // Light purple
                  : Colors.white, // White
          borderRadius: BorderRadius.circular(100),
          border: Border.all(
            color: isSelected ? kSecondaryColor : kBorderGreyColor,
            width: 1,
          ),
        ),
        child: MyText(
          text: labelText,
          size: 14,
          weight: isSelected ? FontWeight.w500 : FontWeight.w400,
          color: isSelected ? kSecondaryColor : kQuaternaryColor,
        ),
      ),
    );
  }
}

// ------- Address bottom sheet --------

class Address {
  final String label;
  final String addressLine;

  Address({required this.label, required this.addressLine});
}

class AddressBottomSheet extends StatefulWidget {
  const AddressBottomSheet({Key? key}) : super(key: key);

  @override
  State<AddressBottomSheet> createState() => _AddressBottomSheetState();
}

class _AddressBottomSheetState extends State<AddressBottomSheet> {
  // Sample addresses
  final List<Address> addresses = [
    Address(label: "Home", addressLine: "Metropolitan Heights, Rivertown"),
    Address(
      label: "Work",
      addressLine: "1901 Thornridge Cir. Shiloh, Hawaii 81063",
    ),
  ];

  Address? _selectedAddress;

  @override
  void initState() {
    super.initState();

    if (addresses.isNotEmpty) {
      _selectedAddress = addresses.first;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: AppSizes.DEFAULT,
      child: Column(
        mainAxisSize: MainAxisSize.min, // Make column take minimum space
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Drag indicator
          Center(
            child: Container(
              width: 50,
              height: 5,
              decoration: AppStyling().myDecoration(color: kBorderGreyColor),
              margin: const EdgeInsets.only(bottom: 20),
            ),
          ),
          MyText(
            text: "My Addresses",
            size: 20,
            weight: FontWeight.w700,
            color: kBlackColor,
            paddingBottom: 16,
          ),
          // List of addresses
          ListView.builder(
            shrinkWrap: true, // Important for nested list views in column
            physics:
                const NeverScrollableScrollPhysics(), // Disable scrolling for this internal list view
            itemCount: addresses.length,
            itemBuilder: (context, index) {
              final address = addresses[index];
              return _buildAddressCard(address);
            },
          ),
          SizedBox(height: 36),
          // Apply changes button
          MyButton(onTap: () {}, buttonText: "Apply changes"),
        ],
      ),
    );
  }

  Widget _buildAddressCard(Address address) {
    bool isSelected = _selectedAddress == address;
    return GestureDetector(
      onTap: () {
        setState(() {
          _selectedAddress = address;
        });
      },
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.all(12),
        decoration: AppStyling().myDecoration(
          color: kPrimaryColor,
          borderColor: kBorderGreyColor,
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Radio<Address>(
              value: address,
              groupValue: _selectedAddress,
              onChanged: (Address? newAddress) {
                setState(() {
                  _selectedAddress = newAddress;
                });
              },
              activeColor: kSecondaryColor,
              materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
            ),
            const SizedBox(width: 5),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  MyText(
                    text: address.label,
                    size: 14,
                    weight: FontWeight.w500,
                  ),
                  MyText(
                    text: address.addressLine,
                    size: 12,
                    weight: FontWeight.w400,
                    color: kQuaternaryColor,
                  ),
                ],
              ),
            ),
            MyRoundButton(
              onTap: () {},
              child: CommonImageView(svgPath: Assets.imagesEdit),
            ),
          ],
        ),
      ),
    );
  }
}
