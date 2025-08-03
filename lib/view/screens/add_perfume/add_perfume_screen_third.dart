import 'package:dupe_dictionary_app/constants/app_colors.dart';
import 'package:dupe_dictionary_app/constants/app_images.dart';
import 'package:dupe_dictionary_app/constants/app_sizes.dart';
import 'package:dupe_dictionary_app/constants/app_styling.dart';
import 'package:dupe_dictionary_app/view/widget/common_image_view_widget.dart';
import 'package:dupe_dictionary_app/view/widget/custom_dialog_widget.dart';
import 'package:dupe_dictionary_app/view/widget/general_appbar.dart';
import 'package:dupe_dictionary_app/view/widget/ios_bottom_padding.dart';
import 'package:dupe_dictionary_app/view/widget/my_button.dart';
import 'package:dupe_dictionary_app/view/widget/my_text_widget.dart';
import 'package:dupe_dictionary_app/view/widget/successfull_dialog_widget.dart';
import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/get_navigation.dart';

class UploadedImageInfo {
  final String name;
  final double sizeMB;
  double? uploadProgress; // Null for finished, 0.0-1.0 for ongoing
  final String assetImage; // For CommonImageView

  UploadedImageInfo({
    required this.name,
    required this.sizeMB,
    this.uploadProgress,
    required this.assetImage,
  });
}

class AddPerfumeScreenThird extends StatefulWidget {
  const AddPerfumeScreenThird({Key? key}) : super(key: key);

  @override
  State<AddPerfumeScreenThird> createState() => _AddPerfumeScreenThirdState();
}

class _AddPerfumeScreenThirdState extends State<AddPerfumeScreenThird> {
  // Sample data for uploaded images
  List<UploadedImageInfo> uploadedImages = [
    UploadedImageInfo(
      name: "Image.jpeg",
      sizeMB: 1.0,
      uploadProgress: 0.65, // 65% progress
      assetImage: Assets.imagesP4,
    ),
    UploadedImageInfo(
      name: "ImageNew.jpg",
      sizeMB: 1.3,
      uploadProgress: null, // Upload finished
      assetImage: Assets.imagesP3,
    ),
    UploadedImageInfo(
      name: "ImageNew.jpg",
      sizeMB: 1.3,
      uploadProgress: null, // Upload finished
      assetImage: Assets.imagesP1,
    ),
  ];

  void _pickImage() {
    setState(() {
      uploadedImages.add(
        UploadedImageInfo(
          name: "NewImage.png",
          sizeMB: 2.5,
          uploadProgress: 0.0,
          assetImage: Assets.imagesC2,
        ),
      );
    });
  }

  void _removeImage(int index) {
    setState(() {
      uploadedImages.removeAt(index);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: MyAppBar(title: "Add Perfume"),
      body: Padding(
        padding: AppSizes.DEFAULT,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            MyText(
              text: "Upload Image(s)",
              size: 16,
              weight: FontWeight.w500,
              paddingBottom: 8,
            ),
            GestureDetector(
              onTap: _pickImage, // Call image picker on tap
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(vertical: 40),
                decoration: AppStyling().myDecoration(
                  borderColor: kBorderGreyColor,
                  color: kCardsColor,
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.cloud_upload_outlined, // Cloud upload icon
                      size: 50,
                      color: kTertiaryColor,
                    ),
                    SizedBox(height: 16),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        MyText(
                          text: "Browse",
                          size: 14,
                          weight: FontWeight.w700,
                          color: kSecondaryColor,
                        ),
                        MyText(
                          text: " your files",
                          size: 14,
                          weight: FontWeight.w400,
                        ),
                      ],
                    ),
                    MyText(
                      text: "Images only",
                      size: 12,
                      weight: FontWeight.w400,
                      color: kQuaternaryColor,
                      paddingTop: 2,
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 25),
            Expanded(
              child: ListView.builder(
                physics: BouncingScrollPhysics(),
                padding: EdgeInsets.zero, // Remove default listview padding
                itemCount: uploadedImages.length,
                itemBuilder: (context, index) {
                  final imageInfo = uploadedImages[index];
                  return _buildUploadedImageCard(imageInfo, index);
                },
              ),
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
                Get.dialog(
                  CustomDialog(
                    child: SuccessfullDialog(
                      title: "Perfume Added",
                      congratsText:
                          "Your scent is now available and waiting to be explored by potential people.",
                      btnText: "Continue",
                      onTap: () {
                        Get.close(1);
                      },
                    ),
                  ),
                );
              },
              buttonText: "Next",
            ),
            IOSBottomPadding(),
          ],
        ),
      ),
    );
  }

  Widget _buildUploadedImageCard(UploadedImageInfo imageInfo, int index) {
    return Container(
      margin: const EdgeInsets.only(bottom: 15),
      padding: const EdgeInsets.all(15),
      decoration: AppStyling().myDecoration(
        color: kTransperentColor,
        borderColor: kBorderGreyColor,
        radius: 12,
      ),

      child: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: CommonImageView(
              imagePath: imageInfo.assetImage,
              height: 60,
              width: 60,
              fit: BoxFit.cover,
            ),
          ),
          const SizedBox(width: 15),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                MyText(
                  text: imageInfo.name,
                  size: 14,
                  weight: FontWeight.w500,
                  color: kBlackColor,
                ),
                MyText(
                  text:
                      "${imageInfo.sizeMB.toStringAsFixed(1)} MB", // Format to 1 decimal place
                  size: 12,
                  color: kTertiaryColor,
                  paddingTop: 4,
                ),
                if (imageInfo.uploadProgress != null)
                  Padding(
                    padding: const EdgeInsets.only(top: 8.0),
                    child: LinearProgressIndicator(
                      value: imageInfo.uploadProgress,
                      backgroundColor: kBorderGreyColor,
                      valueColor: AlwaysStoppedAnimation<Color>(
                        kSecondaryColor,
                      ),
                      minHeight: 5,
                      borderRadius: BorderRadius.circular(5),
                    ),
                  ),
              ],
            ),
          ),
          const SizedBox(width: 10),
          if (imageInfo.uploadProgress != null)
            MyText(
              text: "${(imageInfo.uploadProgress! * 100).toInt()}%",
              size: 12,
              color: kTertiaryColor,
            )
          else
            IconButton(
              icon: Icon(Icons.delete_outline, color: Colors.red.shade400),
              onPressed: () => _removeImage(uploadedImages.indexOf(imageInfo)),
              splashRadius: 20, // To match the screenshot icon button size
            ),
        ],
      ),
    );
  }
}
