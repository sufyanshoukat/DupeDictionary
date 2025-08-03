import 'package:dupe_dictionary_app/constants/app_colors.dart';
import 'package:dupe_dictionary_app/constants/app_images.dart';
import 'package:dupe_dictionary_app/constants/app_sizes.dart';
import 'package:dupe_dictionary_app/constants/app_styling.dart';
import 'package:dupe_dictionary_app/view/widget/common_image_view_widget.dart';
import 'package:dupe_dictionary_app/view/widget/general_appbar.dart';
import 'package:dupe_dictionary_app/view/widget/ios_bottom_padding.dart';
import 'package:dupe_dictionary_app/view/widget/my_button.dart';
import 'package:dupe_dictionary_app/view/widget/my_text_field_widget.dart';
import 'package:dupe_dictionary_app/view/widget/my_text_widget.dart';
import 'package:flutter/material.dart';

class EditProfileScreen extends StatefulWidget {
  const EditProfileScreen({Key? key}) : super(key: key);

  @override
  State<EditProfileScreen> createState() => _EditProfileScreenState();
}

class _EditProfileScreenState extends State<EditProfileScreen> {
  final TextEditingController _fullNameController = TextEditingController(
    text: "John Doe",
  );
  final TextEditingController _emailController = TextEditingController(
    text: "example@domain.com",
  );
  final TextEditingController _dobController = TextEditingController(
    text: "DD/MM/YYYY",
  );

  String _profilePicFileName = "hdpicture1.jpeg";

  Future<void> _selectDate(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(1900),
      lastDate: DateTime(2101),
      builder: (BuildContext context, Widget? child) {
        return Theme(
          data: ThemeData.light().copyWith(
            colorScheme: ColorScheme.light(
              primary: kSecondaryColor, // Header background color
              onPrimary: Colors.white, // Header text color
              onSurface: kBlackColor, // Body text color
            ),
            textButtonTheme: TextButtonThemeData(
              style: TextButton.styleFrom(
                foregroundColor: kSecondaryColor, // Button text color
              ),
            ),
          ),
          child: child!,
        );
      },
    );
    if (picked != null) {
      setState(() {
        _dobController.text = "${picked.day}/${picked.month}/${picked.year}";
      });
    }
  }

  @override
  void dispose() {
    _fullNameController.dispose();
    _emailController.dispose();
    _dobController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kPrimaryColor, // Light grey background
      appBar: MyAppBar(title: "Edit Profile"),
      body: SingleChildScrollView(
        physics: BouncingScrollPhysics(),
        padding: AppSizes.DEFAULT,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            MyText(
              text: "Profile Picture",
              size: 16,
              weight: FontWeight.w500,
              paddingBottom: 8,
            ),
            Container(
              padding: const EdgeInsets.all(8),
              decoration: AppStyling().myDecoration(
                color: kCardsColor,
                borderColor: kBorderGreyColor,
              ),
              child: Row(
                children: [
                  CommonImageView(
                    imagePath: Assets.imagesProfileImage,
                    height: 64,
                    width: 64,
                    radius: 8,
                    fit: BoxFit.cover,
                  ),
                  SizedBox(width: 12),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      MyText(
                        text: _profilePicFileName,
                        size: 14,
                        weight: FontWeight.w500,
                      ),

                      MyText(
                        paddingTop: 3,
                        text: "Change picture",
                        size: 12,
                        weight: FontWeight.w400,
                        color: kTertiaryColor,
                        onTap: () {},
                      ),
                    ],
                  ),
                ],
              ),
            ),
            SizedBox(height: 16),

            MyTextField(
              labelText: "Full Name",
              controller: _fullNameController,
              hintText: "John Doe",
              strokColor: kBorderGreyColor,
              hintColor: kQuaternaryColor,
              marginBottom: 16,
            ),

            MyTextField(
              labelText: "Email Address",
              controller: _emailController,
              hintText: "example@domain.com",
              strokColor: kBorderGreyColor,
              hintColor: kQuaternaryColor,
              keyboardType: TextInputType.emailAddress,
              marginBottom: 16,
            ),

            MyTextField(
              labelText: "Date of Birth",
              controller: _dobController,
              hintText: "DD/MM/YYYY",
              isReadOnly: true,
              onTap: () => _selectDate(context),
              suffix: SizedBox(
                width: 50,
                child: Center(
                  child: CommonImageView(svgPath: Assets.imagesCalendar),
                ),
              ),

              marginBottom: 20,
              strokColor: kBorderGreyColor,
              hintColor: kQuaternaryColor,
            ),
          ],
        ),
      ),

      bottomNavigationBar: Padding(
        padding: AppSizes.DEFAULT,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            MyButton(onTap: () {}, buttonText: "Save Changes"),

            IOSBottomPadding(),
          ],
        ),
      ),
    );
  }
}
