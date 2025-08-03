import 'dart:developer';
import 'package:dupe_dictionary_app/constants/app_colors.dart';
import 'package:dupe_dictionary_app/constants/app_sizes.dart';
import 'package:dupe_dictionary_app/constants/app_styling.dart';
import 'package:dupe_dictionary_app/view/widget/general_appbar.dart';
import 'package:dupe_dictionary_app/view/widget/my_text_widget.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class FaqsPage extends StatefulWidget {
  const FaqsPage({super.key});

  @override
  State<FaqsPage> createState() => _FaqsPageState();
}

class _FaqsPageState extends State<FaqsPage> {
  int currentIndex = 0;
  List<String> faqsQuestions = [
    'How does the matching algorithm work?',
    'Is it free to use?',
    'What is the age range of users on the app?',
    'Can I see who liked me before I like them back?',
    'How do I delete my account?',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      //---------------- App Bar ---------------------
      appBar: MyAppBar(title: 'Help Center'),

      //---------------- Scaffold Body ---------------------
      body: Padding(
        padding: AppSizes.DEFAULT,
        child: SingleChildScrollView(
          physics: BouncingScrollPhysics(),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Column(
                children: List.generate(
                  faqsQuestions.length,
                  (index) => FAQSButton(
                    btnTxt: "Dummy Question ${index + 1}",
                    haveOpened: (currentIndex == index) ? true : false,

                    answer: faqsQuestions[index],

                    onTap: () {
                      currentIndex = index;
                      setState(() {});
                      log('Work');
                    },
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class FAQSButton extends StatelessWidget {
  final String? btnTxt;
  final String? answer;
  final bool haveOpened;
  final bool topDivider, bottomDivider;
  final VoidCallback? onTap;

  const FAQSButton({
    super.key,
    this.btnTxt,
    this.topDivider = true,
    this.bottomDivider = false,
    this.onTap,
    this.haveOpened = false,
    this.answer,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(bottom: 13),
      decoration: AppStyling().myDecoration(
        color: kCardsColor,
        borderColor: kTransperentColor,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Visibility(
          //   visible: topDivider,
          //   child: Divider(color: kBlackColor.withOpacity(0.1), thickness: 1),
          // ),
          Container(
            decoration: BoxDecoration(
              color:
                  (haveOpened)
                      ? kTertiaryColor.withValues(alpha: 0.2)
                      : kPrimaryColor,
              border: Border(
                bottom: BorderSide(
                  color: (haveOpened) ? kTertiaryColor : kPrimaryColor,
                ),
              ),
            ),

            child: Padding(
              padding:
                  MediaQuery.of(Get.context!).size.width < 600
                      ? EdgeInsets.symmetric(vertical: 10, horizontal: 20)
                      : EdgeInsets.symmetric(vertical: 15, horizontal: 20),
              child: Row(
                children: [
                  Expanded(
                    child: MyText(
                      text: "$btnTxt",
                      size:
                          MediaQuery.of(Get.context!).size.width < 600
                              ? 14
                              : 17,
                      weight: FontWeight.w600,
                      color: (haveOpened) ? kTertiaryColor : kBlackColor,
                    ),
                  ),
                  InkWell(
                    onTap: onTap,
                    child: Icon(
                      (haveOpened) ? Icons.remove : Icons.add,
                      color: (haveOpened) ? kTertiaryColor : kQuaternaryColor,
                    ),
                  ),
                ],
              ),
            ),
          ),
          Visibility(
            visible: haveOpened,
            child: Container(
              decoration: AppStyling().myDecoration(
                color: kQuaternaryColor.withValues(alpha: 0.04),
                borderColor: kTransperentColor,
                radius: 0,
              ),
              child: MyText(
                paddingLeft: 20,
                paddingRight: 20,
                paddingTop: 5,
                paddingBottom: 5,
                text: "$answer",
                size: 12,
                weight: FontWeight.w500,
                lineHeight: 1.6,
                color: kQuaternaryColor,
              ),
            ),
          ),
          Visibility(
            visible: bottomDivider,
            child: Divider(color: kBlackColor.withOpacity(0.1), thickness: 1),
          ),
        ],
      ),
    );
  }
}
