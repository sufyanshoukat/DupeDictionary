import 'package:dupe_dictionary_app/constants/app_colors.dart';
import 'package:dupe_dictionary_app/constants/app_images.dart';
import 'package:dupe_dictionary_app/view/screens/clube_house/clube_house.dart';
import 'package:dupe_dictionary_app/view/screens/home/home.dart';
import 'package:dupe_dictionary_app/view/screens/market.dart/market.dart';
import 'package:dupe_dictionary_app/view/screens/profile/profile.dart';
import 'package:dupe_dictionary_app/view/screens/saved/saved.dart';
import 'package:dupe_dictionary_app/view/widget/common_image_view_widget.dart';
import 'package:flutter/material.dart';

// ignore: must_be_immutable
class MyNavBar extends StatefulWidget {
  int selectedIndex;
  MyNavBar({super.key, this.selectedIndex = 0});

  @override
  State<MyNavBar> createState() => _MyNavBarState();
}

class _MyNavBarState extends State<MyNavBar> {
  //int _selectedIndex = 0;
  void _onItemTapped(int index) {
    setState(() {
      widget.selectedIndex = index;
    });
  }

  List<Widget> screens = [
    Home(),
    MarketPage(),
    ClubeHousePage(),
    SavedPage(),
    UserProfileScreen(),
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(child: screens[widget.selectedIndex]),
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        backgroundColor: kPrimaryColor,
        showSelectedLabels: true,
        showUnselectedLabels: true,
        selectedItemColor: kSecondaryColor,
        selectedFontSize: 12,
        unselectedFontSize: 12,
        // selectedLabelStyle: TextStyle(
        //   fontWeight: FontWeight.w500,
        //   fontFamily: AppFonts.SF_PRO_DISPLAY,
        // ),
        // unselectedLabelStyle: TextStyle(
        //   fontWeight: FontWeight.w400,
        //   fontFamily: AppFonts.SF_PRO_DISPLAY,
        // ),
        items: [
          BottomNavigationBarItem(
            backgroundColor: kPrimaryColor,
            icon: MyNavItems(
              fillIcon: Assets.imagesHome2,
              outlineIcon: Assets.imagesHome1,
              selectedColor: (widget.selectedIndex == 0) ? true : false,
            ),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            backgroundColor: kPrimaryColor,
            icon: MyNavItems(
              fillIcon: Assets.imagesShop2,
              outlineIcon: Assets.imagesShop1,
              selectedColor: (widget.selectedIndex == 1) ? true : false,
            ),
            label: 'Market',
          ),
          BottomNavigationBarItem(
            backgroundColor: kPrimaryColor,
            icon: MyNavItems(
              iconHeight: 18,
              fillIcon: Assets.imagesClub2,
              outlineIcon: Assets.imagesClube1,
              selectedColor: (widget.selectedIndex == 2) ? true : false,
            ),
            label: 'Clubhouse ',
          ),
          BottomNavigationBarItem(
            backgroundColor: kPrimaryColor,
            icon: MyNavItems(
              iconHeight: 22,
              fillIcon: Assets.imagesSaved2,
              outlineIcon: Assets.imagesSaved1,
              selectedColor: (widget.selectedIndex == 3) ? true : false,
            ),
            label: 'Saved',
          ),
          BottomNavigationBarItem(
            backgroundColor: kPrimaryColor,
            icon: MyNavItems(
              fillIcon: Assets.imagesUser2,
              outlineIcon: Assets.imagesUser1,
              selectedColor: (widget.selectedIndex == 4) ? true : false,
            ),
            label: 'Profile',
          ),
        ],
        currentIndex: widget.selectedIndex,
        onTap: _onItemTapped,
      ),
    );
  }
}

class MyNavItems extends StatelessWidget {
  final String? outlineIcon, fillIcon;
  final bool selectedColor;
  final double iconHeight;
  const MyNavItems({
    super.key,
    this.outlineIcon,
    this.selectedColor = false,
    this.fillIcon,
    this.iconHeight = 20,
  });

  @override
  Widget build(BuildContext context) {
    return CommonImageView(
      height: iconHeight,
      // width: 24,
      imagePath: (selectedColor) ? fillIcon : outlineIcon,
    );
  }
}
