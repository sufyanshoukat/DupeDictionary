import 'package:dupe_dictionary_app/constants/app_colors.dart';
import 'package:dupe_dictionary_app/constants/app_images.dart';
import 'package:dupe_dictionary_app/constants/app_styling.dart';
import 'package:dupe_dictionary_app/view/screens/cart/payment_screen.dart';
import 'package:dupe_dictionary_app/view/widget/common_image_view_widget.dart';
import 'package:dupe_dictionary_app/view/widget/general_appbar.dart';
import 'package:dupe_dictionary_app/view/widget/ios_bottom_padding.dart';
import 'package:dupe_dictionary_app/view/widget/my_button.dart';
import 'package:dupe_dictionary_app/view/widget/my_text_widget.dart';
import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/get_navigation.dart';

class CheckOutPage extends StatefulWidget {
  const CheckOutPage({super.key});

  @override
  State<CheckOutPage> createState() => _CheckOutPageState();
}

class _CheckOutPageState extends State<CheckOutPage> {
  // Dummy product data
  List<Map<String, dynamic>> cartItems = [
    {
      'id': '1',
      'name': 'La Vie Est Belle',
      'brand': 'Lancôme',
      'currentPrice': 35.00,
      'oldPrice': 45.59,
      'quantity': 2,
      'image': Assets.imagesP1,
    },
    {
      'id': '2',
      'name': 'Heavenly',
      'brand': 'by J.',
      'currentPrice': 18.00,
      'oldPrice': 24.49,
      'quantity': 2,
      'image': Assets.imagesP3,
    },
    {
      'id': '3',
      'name': 'Flowerbomb',
      'brand': 'Viktor & Rolf',
      'currentPrice': 60.00,
      'oldPrice': 79.99,
      'quantity': 1,
      'image': Assets.imagesP4,
    },
  ];

  double get totalAmount {
    double total = 0.0;
    for (var item in cartItems) {
      total += item['currentPrice'] * item['quantity'];
    }
    return total;
  }

  void _updateQuantity(String productId, int delta) {
    setState(() {
      final index = cartItems.indexWhere((item) => item['id'] == productId);
      if (index != -1) {
        cartItems[index]['quantity'] += delta;
        if (cartItems[index]['quantity'] < 1) {
          cartItems[index]['quantity'] = 1; // Minimum quantity is 1
        }
      }
    });
  }

  void _removeItem(String productId) {
    setState(() {
      cartItems.removeWhere((item) => item['id'] == productId);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: MyAppBar(title: "Your Cart"),
      body: Column(
        children: [
          // Top Bar with item count and total
          Container(
            padding: EdgeInsets.symmetric(vertical: 11, horizontal: 16.0),
            color: kSecondaryColor.withValues(alpha: 0.1),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                MyText(
                  text: '${cartItems.length} items',
                  size: 12,
                  color: kSecondaryColor,
                  weight: FontWeight.w500,
                ),
                MyText(text: ' • ', size: 14, color: kSecondaryColor),
                MyText(
                  text: 'Total \$${totalAmount.toStringAsFixed(2)}',
                  size: 12,
                  color: kSecondaryColor,
                  weight: FontWeight.w500,
                ),
              ],
            ),
          ),

          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(16.0),
              itemCount: cartItems.length,
              itemBuilder: (context, index) {
                final item = cartItems[index];
                return _buildCartItem(item);
              },
            ),
          ),

          // Checkout Section
          Container(
            padding: const EdgeInsets.symmetric(
              horizontal: 16.0,
              vertical: 12.0,
            ),
            decoration: BoxDecoration(
              color: Colors.white,
              boxShadow: [
                BoxShadow(
                  color: Colors.grey.withOpacity(0.2),
                  spreadRadius: 2,
                  blurRadius: 5,
                  offset: const Offset(0, -3), // changes position of shadow
                ),
              ],
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    MyText(
                      text: 'TOTAL',
                      size: 14,
                      color: kQuaternaryColor,
                      weight: FontWeight.w500,
                    ),
                    MyText(
                      text: '\$${totalAmount.toStringAsFixed(2)}',
                      size: 16,
                      weight: FontWeight.w500,
                      color: kSecondaryColor,
                    ),
                  ],
                ),
                SizedBox(
                  width: 133,
                  child: MyButton(
                    onTap: () {
                      Get.to(() => PaymentScreen());
                    },
                    buttonText: "Checkout",
                  ),
                ),
              ],
            ),
          ),
          IOSBottomPadding(),
        ],
      ),
    );
  }

  Widget _buildCartItem(Map<String, dynamic> item) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            decoration: AppStyling().myDecoration(color: kCardsColor),
            child: CommonImageView(
              imagePath: item['image'],
              height: 90,
              width: 90,
              radius: 10.0,
            ),
          ),
          SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    MyText(
                      text: item['name'],
                      size: 14,
                      weight: FontWeight.w700,
                      maxLines: 1,
                      textOverflow: TextOverflow.ellipsis,
                    ),
                    GestureDetector(
                      onTap: () => _removeItem(item['id']),
                      child: const Icon(
                        Icons.close,
                        size: 20,
                        color: kQuaternaryColor,
                      ),
                    ),
                  ],
                ),
                MyText(
                  text: 'by ${item['brand']}',
                  size: 12,
                  color: kQuaternaryColor,
                  paddingTop: 2,
                ),
                SizedBox(height: 8),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        MyText(
                          text: '\$${item['currentPrice'].toStringAsFixed(2)}',
                          size: 14,
                          weight: FontWeight.w500,
                          color: kSecondaryColor,
                        ),
                        MyText(
                          paddingLeft: 4,
                          text: '\$${item['oldPrice'].toStringAsFixed(2)}',
                          size: 11,
                          decoration: TextDecoration.lineThrough,
                          color: kQuaternaryColor,
                        ),
                      ],
                    ),

                    Row(
                      // mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Container(
                              height: 28,
                              width: 28,
                              decoration: BoxDecoration(
                                color: kQuaternaryColor.withValues(alpha: 0.2),
                                borderRadius: BorderRadius.only(
                                  topLeft: Radius.circular(100),
                                  bottomLeft: Radius.circular(100),
                                ),
                              ),
                              child: InkWell(
                                onTap: () => _updateQuantity(item['id'], -1),
                                child: Icon(
                                  Icons.remove,
                                  size: 18,
                                  color: kQuaternaryColor,
                                ),
                              ),
                            ),

                            Container(
                              height: 28,
                              width: 30,
                              decoration: BoxDecoration(
                                border: Border(
                                  top: BorderSide(
                                    color: kQuaternaryColor.withValues(
                                      alpha: 0.2,
                                    ),
                                  ),
                                  bottom: BorderSide(
                                    color: kQuaternaryColor.withValues(
                                      alpha: 0.2,
                                    ),
                                  ),
                                ),
                              ),
                              child: Center(
                                child: MyText(
                                  text: '${item['quantity']}',
                                  size: 14,
                                  weight: FontWeight.w500,
                                ),
                              ),
                            ),

                            Container(
                              height: 28,
                              width: 28,

                              decoration: BoxDecoration(
                                color: kTertiaryColor.withValues(alpha: 0.2),
                                borderRadius: BorderRadius.only(
                                  topRight: Radius.circular(100),
                                  bottomRight: Radius.circular(100),
                                ),
                              ),
                              child: InkWell(
                                onTap: () => _updateQuantity(item['id'], 1),
                                child: Icon(
                                  Icons.add,
                                  size: 18,
                                  color: kTertiaryColor,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
