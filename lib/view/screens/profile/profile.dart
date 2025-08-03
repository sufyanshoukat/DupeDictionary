import 'package:dupe_dictionary_app/constants/app_colors.dart';
import 'package:dupe_dictionary_app/constants/app_images.dart';
import 'package:dupe_dictionary_app/constants/app_sizes.dart';
import 'package:dupe_dictionary_app/view/screens/profile/change_password.dart';
import 'package:dupe_dictionary_app/view/screens/profile/edit_profile.dart';
import 'package:dupe_dictionary_app/view/screens/profile/faqs.dart';
import 'package:dupe_dictionary_app/view/screens/profile/my_listings.dart';
import 'package:dupe_dictionary_app/view/screens/profile/orders.dart';
import 'package:dupe_dictionary_app/view/screens/profile/privacy.dart';
import 'package:dupe_dictionary_app/view/screens/profile/terms_of_use.dart';
import 'package:dupe_dictionary_app/view/widget/common_image_view_widget.dart';
import 'package:dupe_dictionary_app/view/widget/custom_dialog_widget.dart';
import 'package:dupe_dictionary_app/view/widget/general_appbar.dart';
import 'package:dupe_dictionary_app/view/widget/my_button.dart';
import 'package:dupe_dictionary_app/view/widget/my_text_widget.dart';
import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/get_navigation.dart';

class UserProfileScreen extends StatelessWidget {
  const UserProfileScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: HomeAppBar(title: "Profile"),
      body: SingleChildScrollView(
        physics: BouncingScrollPhysics(),
        padding: AppSizes.DEFAULT,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            // Profile Picture
            CommonImageView(
              imagePath: Assets.imagesProfileImage,
              height: 82,
              width: 82,
              radius: 100, // Make it circular
              fit: BoxFit.cover,
            ),

            // User Name
            MyText(
              paddingTop: 16,
              text: "Jason Carter",
              size: 16,
              weight: FontWeight.w700,
            ),

            // User Email
            MyText(
              paddingBottom: 35,
              text: "Sufyan08008@gmail.com",
              size: 14,
              color: kQuaternaryColor,
              weight: FontWeight.w400,
            ),

            // SETTINGS Section
            Align(
              alignment: Alignment.centerLeft,
              child: MyText(
                text: "SETTINGS",
                size: 12,
                weight: FontWeight.w500,
                color: kQuaternaryColor,
                paddingBottom: 8,
              ),
            ),
            _buildProfileOption(
              svgIcon: Assets.imagesProfileIcon,
              text: "Edit Profile",
              onTap: () {
                Get.to(() => EditProfileScreen());
              },
            ),
            _buildProfileOption(
              svgIcon: Assets.imagesOrderIcon,
              text: "Orders",
              onTap: () {
                Get.to(() => OrdersScreen());
              },
            ),
            _buildProfileOption(
              svgIcon: Assets.imagesOrderIcon,
              text: "My Listings",
              onTap: () {
                Get.to(() => MyListingPage());
              },
            ),

            // _buildProfileOption(
            //   svgIcon: Assets.imagesSaveCardIcon,
            //   text: "Saved Cards",
            //   onTap: () {
            //     // Get.to(() => TermsOfUsePage());
            //   },
            // ),
            _buildProfileOption(
              svgIcon: Assets.imagesChangePasswordIcon,
              text: "Change password",
              onTap: () {
                Get.to(() => ChangePasswordPage());
              },
            ),

            // _buildProfileOption(
            //   svgIcon: Assets.imagesGlobalIcon,
            //   text: "Language",
            //   onTap: () {
            //     print("Language tapped");
            //   },
            //   paddingBottom: 40, // Add more space before next section
            // ),
            Padding(
              padding: EdgeInsets.symmetric(vertical: 12),

              child: Divider(thickness: 1, color: kBorderGreyColor),
            ),

            // SUPPORT Section
            Align(
              alignment: Alignment.centerLeft,
              child: MyText(
                text: "SUPPORT",
                size: 12,
                weight: FontWeight.w500,
                color: kQuaternaryColor,
                paddingBottom: 8,
              ),
            ),

            _buildProfileOption(
              svgIcon: Assets.imagesPrivacyPolicyIcon,
              text: "Privacy Policy",
              onTap: () {
                Get.to(() => PrivacyPage());
              },
            ),
            _buildProfileOption(
              svgIcon: Assets.imagesTermsOfUseIcon,
              text: "Terms of Use",
              onTap: () {
                Get.to(() => TermsOfUsePage());
              },
            ),
            _buildProfileOption(
              svgIcon: Assets.imagesFaqsIcon,
              text: "FAQS",
              onTap: () {
                Get.to(() => FaqsPage());
              },
            ),

            Padding(
              padding: EdgeInsets.symmetric(vertical: 12),
              child: Divider(thickness: 1, color: kBorderGreyColor),
            ),

            _buildProfileOption(
              svgIcon: Assets.imagesLogoutIcon,
              text: "Logout",
              iconColor: Colors.red.shade400, // Logout icon color from image
              textColor: Colors.red.shade400, // Logout text color from image
              onTap: () {
                Get.dialog(CustomDialog(child: _LogOutDialog(onTap: () {})));
              },
            ),
            const SizedBox(height: 20), // Padding at the bottom
          ],
        ),
      ),
    );
  }

  Widget _buildProfileOption({
    required String svgIcon,
    required String text,
    required VoidCallback onTap,
    Color? iconColor,
    Color? textColor,
    double paddingBottom = 15.0,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Padding(
        padding: EdgeInsets.symmetric(vertical: 8),
        child: Row(
          children: [
            CommonImageView(svgPath: svgIcon),
            SizedBox(width: 15),
            Expanded(
              child: MyText(
                text: text,
                size: 16,
                weight: FontWeight.w500,
                color: textColor ?? kBlackColor,
              ),
            ),
            Icon(
              Icons.arrow_forward_ios,
              color: kTertiaryColor.withOpacity(0.5),
              size: 16,
            ),
          ],
        ),
      ),
    );
  }
}

class _LogOutDialog extends StatelessWidget {
  final VoidCallback onTap;
  const _LogOutDialog({super.key, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Container(
          margin: EdgeInsets.symmetric(horizontal: 10),
          padding: EdgeInsets.all(18),
          decoration: BoxDecoration(
            color: kPrimaryColor,
            borderRadius: BorderRadius.circular(24),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Center(
                child: CommonImageView(
                  svgPath: Assets.imagesLogoutArrowIcon,
                  height: 118,
                ),
              ),
              MyText(
                text: "Logout?",
                size: 18,
                weight: FontWeight.w700,
                textAlign: TextAlign.center,
                paddingTop: 16,
                paddingBottom: 8,
              ),
              MyText(
                text: "Are you sure that you wish to log out of your account?",
                size: 12,
                weight: FontWeight.w500,
                color: kQuaternaryColor,
                lineHeight: 1.6,
                paddingBottom: 24,
                textAlign: TextAlign.center,
              ),
              MyButton(buttonText: "Yes, logout", onTap: onTap),
              MyButton(
                mTop: 10,
                buttonText: "Not now",
                onTap: () {
                  Get.back();
                },
                backgroundColor: kTransperentColor,
                fontColor: kBlackColor,
              ),
            ],
          ),
        ),
      ],
    );
  }
}
