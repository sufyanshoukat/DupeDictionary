import 'package:dupe_dictionary_app/constants/app_colors.dart';
import 'package:dupe_dictionary_app/constants/app_images.dart';
import 'package:dupe_dictionary_app/constants/app_sizes.dart';
import 'package:dupe_dictionary_app/constants/app_styling.dart';
import 'package:dupe_dictionary_app/view/widget/common_image_view_widget.dart';
import 'package:dupe_dictionary_app/view/widget/general_appbar.dart';
import 'package:dupe_dictionary_app/view/widget/ios_bottom_padding.dart';
import 'package:dupe_dictionary_app/view/widget/my_round_button.dart';
import 'package:dupe_dictionary_app/view/widget/my_text_field_widget.dart';
import 'package:dupe_dictionary_app/view/widget/my_text_widget.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ClubeHousePage extends StatelessWidget {
  // Sample data for the topic list
  final List<TopicItemData> topics = [
    TopicItemData(
      topicTitle:
          "Talking how affordable dupes are winning hearts, and why they're no longer the industry's secret.",
      speakerName: "Michelle Lee",
      speakerImage: Assets.imagesProfileImage,

      listenerCount: 250,
    ),
    TopicItemData(
      topicTitle:
          "Today's topic is: Understanding perfume notes, so you never buy a blind fail again.",
      speakerName: "Sarah Kim",
      speakerImage: Assets.imagesProfileImage,
      listenerCount: 320,
    ),
    TopicItemData(
      topicTitle:
          "Why some expensive perfumes disappoint, and how dupes often get the balance just right?",
      speakerName: "James Tan",
      speakerImage: Assets.imagesProfileImage,
      listenerCount: 450,
    ),
    TopicItemData(
      topicTitle:
          "How to build a capsule scent wardrobe, that works for every season and mood?",
      speakerName: "Emily Chen",
      speakerImage: Assets.imagesProfileImage,
      listenerCount: 275,
    ),
  ];

  ClubeHousePage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white, // White background as per image
      appBar: HomeAppBar(title: "Fragrance Spaces"),
      body: SingleChildScrollView(
        physics: BouncingScrollPhysics(),
        padding: AppSizes.DEFAULT,
        child: Column(
          children:
              topics.map((topic) {
                return _TopicListItem(
                  topic: topic,
                  onTap: () {
                    Get.bottomSheet(isScrollControlled: true, StreamScreen());
                  },
                );
              }).toList(),
        ),
      ),
    );
  }
}

// Private Stateless Widget for an individual topic list item
class _TopicListItem extends StatelessWidget {
  VoidCallback onTap;
  final TopicItemData topic;

  _TopicListItem({Key? key, required this.topic, required this.onTap})
    : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      color: kCardsColor,
      margin: const EdgeInsets.only(
        bottom: 12,
      ), // Spacing between each topic block
      child: InkWell(
        onTap: onTap,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            MyText(
              text: topic.topicTitle,
              size: 14,
              weight: FontWeight.w500,
              color: kBlackColor2,
              lineHeight: 1.4,
            ),

            Padding(
              padding: EdgeInsets.symmetric(vertical: 8),
              child: Divider(thickness: 1, color: kBorderGreyColor),
            ),
            Row(
              children: [
                CommonImageView(
                  imagePath: topic.speakerImage,
                  height: 40,
                  width: 40,
                  radius: 20, // Circular image
                  fit: BoxFit.cover,
                ),
                SizedBox(width: 12),

                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    MyText(
                      text: topic.speakerName,
                      size: 14,
                      weight: FontWeight.w400,
                      color: kBlackColor2,
                    ),
                    MyText(
                      text: "${topic.listenerCount} listeners",
                      size: 12,
                      color: kBlackColor2.withValues(alpha: 0.6),
                      paddingTop: 2,
                      weight: FontWeight.w400,
                    ),
                  ],
                ),
              ],
            ),
            Divider(
              color: kBorderGreyColor, // Grey divider line
              thickness: 1,
              height:
                  35, // Height of the divider line (includes vertical space)
            ),
          ],
        ),
      ),
    );
  }
}

// Data model for a single topic item
class TopicItemData {
  final String topicTitle;
  final String speakerName;
  final String speakerImage;
  final int listenerCount;

  TopicItemData({
    required this.topicTitle,
    required this.speakerName,
    required this.speakerImage,
    required this.listenerCount,
  });
}

// ***************************************
// Bottom Sheet
// ***************************************

// Data model for a single participant in the stream
class StreamParticipant {
  final String name;
  final String role; // "Host", "Listener"
  final String assetImage;
  final List<String>
  reactions; // e.g., ["heart", "hand_wave", "fire", "thumb_up"]

  StreamParticipant({
    required this.name,
    required this.role,
    required this.assetImage,
    this.reactions = const [],
  });
}

class StreamScreen extends StatelessWidget {
  // Sample data for stream participants
  final List<StreamParticipant> participants = [
    StreamParticipant(
      name: "Alexei",
      role: "Host",
      assetImage: Assets.imagesProfileImage,
      reactions: ["hand_wave"],
    ),
    StreamParticipant(
      name: "Svetlana",
      role: "Listener",
      assetImage: Assets.imagesProfileImage,
    ),
    StreamParticipant(
      name: "Vladimir",
      role: "Listener",
      assetImage: Assets.imagesProfileImage,
      reactions: ["hand_wave", "sparkles"], // Added sparkles for diversity
    ),
    StreamParticipant(
      name: "Irina",
      role: "Listener",
      assetImage: Assets.imagesProfileImage,
    ),
    StreamParticipant(
      name: "Mikhail",
      role: "Listener",
      assetImage: Assets.imagesProfileImage,
    ),
    StreamParticipant(
      name: "Sergei",
      role: "Listener",
      assetImage: Assets.imagesProfileImage,
      reactions: ["heart"],
    ),
    StreamParticipant(
      name: "Olga",
      role: "Listener",
      assetImage: Assets.imagesProfileImage,
    ),
    StreamParticipant(
      name: "Ekaterina",
      role: "Listener",
      assetImage: Assets.imagesProfileImage,
      reactions: ["sparkles"],
    ),
    StreamParticipant(
      name: "Andrei",
      role: "Listener",
      assetImage: Assets.imagesProfileImage,
      reactions: ["thumb_up"],
    ),
    StreamParticipant(
      name: "Natalia",
      role: "Listener",
      assetImage: Assets.imagesProfileImage,
      reactions: ["sparkles"],
    ),
    StreamParticipant(
      name: "Yuri",
      role: "Listener",
      assetImage: Assets.imagesProfileImage,
    ),
    StreamParticipant(
      name: "Daria",
      role: "Listener",
      assetImage: Assets.imagesProfileImage,
      reactions: ["fire"],
    ),
    StreamParticipant(
      name: "Tatiana",
      role: "Listener",
      assetImage: Assets.imagesProfileImage,
      reactions: ["sparkles"],
    ),
    StreamParticipant(
      name: "Marina",
      role: "Listener",
      assetImage: Assets.imagesProfileImage,
      reactions: ["fire"],
    ),
    StreamParticipant(
      name: "Pavel",
      role: "Listener",
      assetImage: Assets.imagesProfileImage,
    ),
    StreamParticipant(
      name: "Leonid",
      role: "Listener",
      assetImage: Assets.imagesProfileImage,
      reactions: ["thumb_up"],
    ),
  ];

  StreamScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      height: Get.height * 0.9,
      decoration: AppStyling().myDecoration(color: kPrimaryColor),
      child: Padding(
        padding: EdgeInsets.symmetric(vertical: 15),
        child: Column(
          children: [
            Container(
              margin: EdgeInsets.only(bottom: 15),
              height: 8,
              width: 60,
              decoration: AppStyling().myDecoration(color: kBorderGreyColor),
            ),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 20),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  MyText(
                    text: "Michelle Lee's Stream",
                    size: 18,
                    weight: FontWeight.bold,
                    color: kBlackColor,
                  ),
                  MyText(
                    text: "Leave",
                    size: 16,
                    weight: FontWeight.w500,
                    color: Colors.red.shade400,
                    onTap: () {
                      print("Leave Stream tapped");
                    },
                  ),
                ],
              ),
            ),
            Expanded(
              child: GridView.builder(
                padding: EdgeInsets.all(20.0),
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 4, // 4 columns as per the image
                  crossAxisSpacing: 10.0,
                  mainAxisSpacing: 20.0, // Increased vertical spacing
                  mainAxisExtent: 130,
                ),
                itemCount: participants.length,
                itemBuilder: (context, index) {
                  return _ParticipantGridItem(participant: participants[index]);
                },
              ),
            ),
            _BottomCommentBar(), // Bottom input bar
            IOSBottomPadding(),
          ],
        ),
      ),
    );
  }
}

// Private Stateless Widget for a single participant in the grid
class _ParticipantGridItem extends StatelessWidget {
  final StreamParticipant participant;

  const _ParticipantGridItem({Key? key, required this.participant})
    : super(key: key);

  // Helper to get reaction icon
  IconData _getReactionIcon(String reactionType) {
    switch (reactionType) {
      case "heart":
        return Icons.favorite;
      case "hand_wave":
        return Icons.waving_hand; // closest match
      case "sparkles":
        return Icons.star; // Closest material icon for sparkles
      case "fire":
        return Icons.local_fire_department;
      case "thumb_up":
        return Icons.thumb_up;
      default:
        return Icons.circle; // Default if no icon found
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Stack(
          alignment: Alignment.bottomRight,
          children: [
            CommonImageView(
              imagePath: participant.assetImage,
              height: 70, // Adjust size as needed
              width: 70, // Adjust size as needed
              radius: 35, // Make it circular
              fit: BoxFit.cover,
            ),
            if (participant.reactions.isNotEmpty)
              Positioned(
                bottom: 0,
                right: 0,
                child: Container(
                  padding: const EdgeInsets.all(4),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    shape: BoxShape.circle,
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.1),
                        blurRadius: 3,
                        offset: const Offset(0, 2),
                      ),
                    ],
                  ),
                  child: Row(
                    children:
                        participant.reactions.map((reaction) {
                          return Icon(
                            _getReactionIcon(reaction),
                            size: 16,
                            color: kSecondaryColor, // Purple for reactions
                          );
                        }).toList(),
                  ),
                ),
              ),
          ],
        ),
        const SizedBox(height: 8),
        MyText(
          text: participant.name,
          size: 14,
          weight: FontWeight.w500,
          color: kBlackColor,
          textAlign: TextAlign.center,
          maxLines: 1,
          textOverflow: TextOverflow.ellipsis,
        ),
        MyText(
          text: participant.role,
          size: 12,
          color: kTertiaryColor,
          textAlign: TextAlign.center,
          paddingTop: 2,
          maxLines: 1,
          textOverflow: TextOverflow.ellipsis,
        ),
      ],
    );
  }
}

// Private StatelessWidget for the bottom comment input bar
class _BottomCommentBar extends StatelessWidget {
  const _BottomCommentBar({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(left: 20, right: 20, bottom: 15, top: 5),
      child: Row(
        children: [
          Expanded(
            child: MyTextField(
              marginBottom: 0,
              hintText: "Add a comment here...",
              suffix: SizedBox(
                width: 50,
                child: Center(
                  child: CommonImageView(svgPath: Assets.imagesMicIcon),
                ),
              ),
            ),
          ),
          SizedBox(width: 12),

          MyRoundButton(
            onTap: () {},
            isRounded: true,
            borderColor: kPrimaryColor,
            color: kTertiaryColor.withValues(alpha: 0.2),
            child: Icon(Icons.favorite, color: Colors.red),
          ),
          SizedBox(width: 12),
          MyRoundButton(
            onTap: () {},
            isRounded: true,
            borderColor: kPrimaryColor,
            color: kTertiaryColor.withValues(alpha: 0.2),
            child: CommonImageView(svgPath: Assets.imagesHandIcon),
          ),

          //   Expanded(
          //     child: Container(
          //       padding: const EdgeInsets.symmetric(horizontal: 15),
          //       decoration: BoxDecoration(
          //         color: kPrimaryColor, // Light grey background for text field
          //         borderRadius: BorderRadius.circular(100),
          //       ),
          //       child: TextField(
          //         decoration: InputDecoration(
          //           hintText: "Add a comment here ...",
          //           hintStyle: TextStyle(color: kTertiaryColor),
          //           border: InputBorder.none,
          //           contentPadding: const EdgeInsets.symmetric(vertical: 10),
          //         ),
          //         style: TextStyle(color: kBlackColor, fontSize: 14),
          //       ),
          //     ),
          //   ),
          //   const SizedBox(width: 10),
          //   Container(
          //     width: 45,
          //     height: 45,
          //     decoration: BoxDecoration(
          //       color: kSecondaryColor.withOpacity(
          //         0.1,
          //       ), // Light purple background
          //       shape: BoxShape.circle,
          //     ),
          //     child: Icon(Icons.mic_none, color: kSecondaryColor, size: 24),
          //   ),
          //   const SizedBox(width: 10),
          //   Container(
          //     width: 45,
          //     height: 45,
          //     decoration: BoxDecoration(
          //       color: Colors.red.shade50.withOpacity(
          //         0.5,
          //       ), // Light red background for heart
          //       shape: BoxShape.circle,
          //     ),
          //     child: Icon(
          //       Icons.favorite_border,
          //       color: Colors.red.shade400,
          //       size: 24,
          //     ),
          //   ),
          //   SizedBox(width: 10),
          //   Container(
          //     width: 45,
          //     height: 45,
          //     decoration: BoxDecoration(
          //       color: kSecondaryColor.withOpacity(
          //         0.1,
          //       ), // Light purple background
          //       shape: BoxShape.circle,
          //     ),
          //     child: Icon(
          //       Icons.waving_hand_outlined,
          //       color: kSecondaryColor,
          //       size: 24,
          //     ),
          //   ),
        ],
      ),
    );
  }
}
