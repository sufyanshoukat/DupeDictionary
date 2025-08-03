// Data models for Order and OrderItem (reused from previous screen)
import 'package:dupe_dictionary_app/constants/app_colors.dart';
import 'package:dupe_dictionary_app/constants/app_images.dart';
import 'package:dupe_dictionary_app/constants/app_styling.dart';
import 'package:dupe_dictionary_app/view/widget/common_image_view_widget.dart';
import 'package:dupe_dictionary_app/view/widget/general_appbar.dart';
import 'package:dupe_dictionary_app/view/widget/my_button.dart';
import 'package:dupe_dictionary_app/view/widget/my_text_widget.dart';
import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/get_navigation.dart';

class OrderDetailsScreen extends StatelessWidget {
  // Sample OrderDetail data (can be passed via constructor in a real app)
  final OrderDetail orderData = OrderDetail(
    orderId: "466516823",
    orderDate: "Feb 14, 2025",
    orderStatus: "IN PROGRESS",
    orderTotal: 113.79,
    serviceCharges: 8.50,
    totalAmount: 122.99,
    shippingName: "Banu Elson",
    shippingEmail: "orders@banuelson.com",
    shippingPhone: "+ 49 179 111 1010",
    shippingAddressLine1: "Leibnizstraße 16, Wohnheim 6, No: 8X",
    shippingAddressLine2: "Clausthal-Zellerfeld, Germany",
    items: [
      OrderItem(
        imagePath: Assets.imagesP1,
        title: "La Vie Est Belle",
        subtitle: "by Lanctime",
        price: 35.00,
        oldPrice: 45.90,
      ),
      OrderItem(
        imagePath: Assets.imagesP4,
        title: "Another Fragrance",
        subtitle: "by BrandX",
        price: 25.00,
        oldPrice: 30.00,
      ),
      OrderItem(
        imagePath: Assets.imagesP3,
        title: "Third Item",
        subtitle: "by BrandY",
        price: 10.00,
        oldPrice: 15.00,
      ),
    ],
    paymentName: "Banu Elson",
    paymentCardNumber: "5343 1324 12324",
    paymentExpiry:
        "02/29", // Not displayed on payment section, but for completeness
    paymentCVV: "112", // Not displayed on payment section, but for completeness
  );

  // Sample data for the order tracking
  final List<StepperData> sampleSteps = [
    StepperData(
      title: "Order Placed",
      subtitle: "Feb 14, 2025 • 10:43 PM",
      isActive: true,
    ),
    StepperData(
      title: "Order Confirmed",
      subtitle: "Feb 14, 2025 • 11:24 PM",
      isActive: true,
    ),
    StepperData(
      title: "Order Delivered",
      subtitle: "Expected Delivery Date: Mar 08, 2025",
      isActive: false, // This step is pending/not yet delivered
    ),
  ];

  OrderDetailsScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kPrimaryColor,
      appBar: MyAppBar(title: "Order Summary"),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 10.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            MyText(
              text: "Shipping Address",
              size: 16,
              weight: FontWeight.w700,
              paddingBottom: 12,
            ),
            _ShippingAddressCard(orderData: orderData),

            MyText(
              paddingTop: 30,
              text: "Payment",
              size: 16,
              weight: FontWeight.w700,
              paddingBottom: 12,
            ),
            _PaymentDetailsCard(orderData: orderData),
            SizedBox(height: 30),
            MyText(
              text: "${orderData.items.length} Items",
              size: 16,
              weight: FontWeight.w700,
              paddingBottom: 12,
            ),
            _OrderItemsSection(items: orderData.items),
            SizedBox(height: 30),
            _OrderSummarySection(orderData: orderData),
            SizedBox(height: 30),
          ],
        ),
      ),

      bottomNavigationBar: Padding(
        padding: EdgeInsets.only(left: 20, right: 20, bottom: 20, top: 3),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            MyButton(
              onTap: () {
                Get.bottomSheet(
                  OrderTrackingBottomSheet(
                    expectedDeliveryDate: "May 13, 2024",
                    stepperSteps: sampleSteps,
                  ),
                );
              },
              buttonText: "Track Order",
            ),
          ],
        ),
      ),
    );
  }
}

// Private Stateless Widget for Shipping Address Card
class _ShippingAddressCard extends StatelessWidget {
  final OrderDetail orderData;

  const _ShippingAddressCard({Key? key, required this.orderData})
    : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(16),
      decoration: AppStyling().myDecoration(
        color: kBorderGreyColor.withValues(alpha: 0.5),
        borderColor: kTransperentColor,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          MyText(
            text: orderData.shippingName,
            size: 14,
            weight: FontWeight.w400,
            color: kBlackColor2,
            paddingBottom: 8,
          ),
          MyText(
            text: orderData.shippingEmail,
            size: 14,
            weight: FontWeight.w400,
            color: kBlackColor2,
          ),
          MyText(
            text: orderData.shippingPhone,
            size: 14,
            weight: FontWeight.w400,
            color: kBlackColor2,
            paddingBottom: 8,
          ),

          MyText(
            text: orderData.shippingAddressLine1,
            size: 14,
            weight: FontWeight.w400,
            color: kBlackColor2,
          ),
          MyText(
            text: orderData.shippingAddressLine2,
            size: 14,
            weight: FontWeight.w400,
            color: kBlackColor2,
          ),
        ],
      ),
    );
  }
}

// Private Stateless Widget for Payment Details Card
class _PaymentDetailsCard extends StatelessWidget {
  final OrderDetail orderData;

  const _PaymentDetailsCard({Key? key, required this.orderData})
    : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(16),
      decoration: AppStyling().myDecoration(
        color: kBorderGreyColor.withValues(alpha: 0.5),
        borderColor: kTransperentColor,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          MyText(
            text: orderData.paymentName,
            size: 14,
            weight: FontWeight.w400,
            color: kBlackColor2,
            paddingBottom: 8,
          ),
          MyText(
            text: _formatCardNumber(orderData.paymentCardNumber),
            size: 14,
            weight: FontWeight.w400,
            color: kBlackColor2,
            paddingBottom: 8,
          ),
          MyText(
            text:
                orderData
                    .paymentCVV, // Assuming this is the CVV from the screenshot, if it's expiry, change text
            size: 14,
            weight: FontWeight.w400,
            color: kBlackColor2,
          ),
        ],
      ),
    );
  }

  String _formatCardNumber(String cardNumber) {
    // Basic formatting: assuming it's 16 digits
    if (cardNumber.length == 16) {
      return "${cardNumber.substring(0, 4)} ${cardNumber.substring(4, 8)} ${cardNumber.substring(8, 12)} ${cardNumber.substring(12, 16)}";
    }
    return cardNumber; // Return as is if not 16 digits
  }
}

// Private Stateless Widget for Order Items Section
class _OrderItemsSection extends StatelessWidget {
  final List<OrderItem> items;

  const _OrderItemsSection({Key? key, required this.items}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children:
            items.map((item) {
              return Padding(
                padding: const EdgeInsets.only(
                  left: (20.0),
                ), // Spacing between items
                child: _OrderItemCard(item: item),
              );
            }).toList(),
      ),
    );
  }
}

// Private Stateless Widget for an individual Order Item Card
class _OrderItemCard extends StatelessWidget {
  final OrderItem item;

  const _OrderItemCard({Key? key, required this.item}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(vertical: 8, horizontal: 3),
      width: 245, // Fixed width for the item card
      decoration: AppStyling().myDecoration(
        borderColor: kBorderGreyColor,
        color: kTransperentColor,
      ),
      child: Row(
        children: [
          CommonImageView(
            radius: 6,
            imagePath: item.imagePath,
            height: 90,
            width: 90,
            fit: BoxFit.cover,
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              MyText(
                text: item.title,
                size: 14,
                weight: FontWeight.w500,
                maxLines: 1,
                textOverflow: TextOverflow.ellipsis,
                paddingBottom: 2,
                paddingLeft: 12,
              ),
              MyText(
                text: item.subtitle,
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
                      text: "\$${item.price}",
                      size: 14,
                      weight: FontWeight.bold,
                      color: kSecondaryColor, // Example: green for price
                    ),

                    SizedBox(width: 5),
                    MyText(
                      text: "\$${item.oldPrice}",
                      size: 12,
                      color: kQuaternaryColor,
                      decoration: TextDecoration.lineThrough,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

// Private Stateless Widget for Order Summary Section
class _OrderSummarySection extends StatelessWidget {
  final OrderDetail orderData;

  const _OrderSummarySection({Key? key, required this.orderData})
    : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _OrderSummaryRow(
          label: "Order Number",
          value: orderData.orderId,
          isBoldValue: false, // As per image
          valueColor: kBlackColor,
        ),
        _OrderSummaryRow(
          label: "Order Date",
          value: orderData.orderDate,
          isBoldValue: false,
          valueColor: kBlackColor,
        ),

        Padding(
          padding: EdgeInsets.symmetric(vertical: 6),
          child: Divider(thickness: 1, color: kBorderGreyColor),
        ),

        Padding(
          padding: const EdgeInsets.symmetric(vertical: 5.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              MyText(
                text: "Order Status",
                size: 14,
                color: kQuaternaryColor,
                weight: FontWeight.w500,
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: kTertiaryColor.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: MyText(
                  text: orderData.orderStatus,
                  size: 10,
                  weight: FontWeight.bold,
                  color: kTertiaryColor, // Blue text
                ),
              ),
            ],
          ),
        ),

        Padding(
          padding: EdgeInsets.symmetric(vertical: 6),
          child: Divider(thickness: 1, color: kBorderGreyColor),
        ),

        _OrderSummaryRow(
          label: "Order Total",
          value: "\$${orderData.orderTotal.toStringAsFixed(2)}",
          isBoldValue: false,
          valueColor: kBlackColor,
        ),
        _OrderSummaryRow(
          label: "Service Charges",
          value: "\$${orderData.serviceCharges.toStringAsFixed(2)}",
          isBoldValue: false,
          valueColor: kBlackColor,
        ),

        Padding(
          padding: EdgeInsets.symmetric(vertical: 6),
          child: Divider(thickness: 1, color: kBorderGreyColor),
        ),

        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            MyText(text: "Total Amount", size: 14, weight: FontWeight.w700),
            MyText(text: "\$122.99", size: 14, weight: FontWeight.w700),
          ],
        ),
      ],
    );
  }
}

// Private Stateless Widget for a single row in Order Summary
class _OrderSummaryRow extends StatelessWidget {
  final String label;
  final String value;
  final bool isBoldLabel;
  final bool isBoldValue;
  final double fontSize;
  final Color? labelColor;
  final Color? valueColor;

  const _OrderSummaryRow({
    Key? key,
    required this.label,
    required this.value,
    this.isBoldLabel = false,
    this.isBoldValue = false,
    this.fontSize = 14,
    this.labelColor,
    this.valueColor,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(bottom: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          MyText(
            text: label,
            size: fontSize,
            weight: isBoldLabel ? FontWeight.w500 : FontWeight.w400,
            color: labelColor ?? kQuaternaryColor,
          ),
          MyText(
            text: value,
            size: fontSize,
            weight: isBoldValue ? FontWeight.w500 : FontWeight.w400,
            color: valueColor ?? kBlackColor,
          ),
        ],
      ),
    );
  }
}

class OrderItem {
  final String imagePath;
  final String title;
  final String subtitle;
  final double price;
  final double? oldPrice;

  OrderItem({
    required this.imagePath,
    required this.title,
    required this.subtitle,
    required this.price,
    this.oldPrice,
  });
}

class OrderDetail {
  final String orderId;
  final String orderDate;
  final String orderStatus;
  final double orderTotal;
  final double serviceCharges;
  final double totalAmount;
  final String shippingName;
  final String shippingEmail;
  final String shippingPhone;
  final String shippingAddressLine1;
  final String shippingAddressLine2;
  final List<OrderItem> items;
  final String paymentName;
  final String paymentCardNumber;
  final String paymentExpiry;
  final String paymentCVV;

  OrderDetail({
    required this.orderId,
    required this.orderDate,
    required this.orderStatus,
    required this.orderTotal,
    required this.serviceCharges,
    required this.totalAmount,
    required this.shippingName,
    required this.shippingEmail,
    required this.shippingPhone,
    required this.shippingAddressLine1,
    required this.shippingAddressLine2,
    required this.items,
    required this.paymentName,
    required this.paymentCardNumber,
    required this.paymentExpiry,
    required this.paymentCVV,
  });
}

// **********************************************************
// Order Stepper Bottom Sheet
// **********************************************************

// Data model for a single step in the order tracking
class StepperData {
  final String title;
  final String subtitle; // e.g., date and time, or expected delivery date
  final bool isActive; // True if step is active/completed, false if pending

  StepperData({
    required this.title,
    required this.subtitle,
    required this.isActive,
  });
}

class OrderTrackingBottomSheet extends StatelessWidget {
  // Sample data for the stepper
  final String expectedDeliveryDate;
  final List<StepperData> stepperSteps;

  const OrderTrackingBottomSheet({
    Key? key,
    required this.expectedDeliveryDate,
    required this.stepperSteps,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 20, vertical: 12),
      decoration: AppStyling().bottomSheetStyle(),
      child: Column(
        mainAxisSize: MainAxisSize.min, // Take minimum height
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(height: 10),
          Align(
            alignment: Alignment.center,
            child: Container(
              width: 50,
              height: 4,
              decoration: AppStyling().myDecoration(
                color: kBorderGreyColor,
                radius: 100,
              ),
            ),
          ),
          MyText(
            paddingTop: 15,
            text: "Expected Delivery Date",
            size: 14,
            weight: FontWeight.w400,
            color: kQuaternaryColor,
          ),
          MyText(
            text: expectedDeliveryDate,
            size: 20,
            weight: FontWeight.w700,
            paddingBottom: 25,
          ),
          _OrderTrackingStepper(stepperSteps: stepperSteps),
          SizedBox(height: 20),
        ],
      ),
    );
  }
}

// Private Stateless Widget for the custom stepper
class _OrderTrackingStepper extends StatelessWidget {
  final List<StepperData> stepperSteps;

  const _OrderTrackingStepper({Key? key, required this.stepperSteps})
    : super(key: key);

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      shrinkWrap: true, // Take minimum space required
      physics: const NeverScrollableScrollPhysics(), // Disable scrolling
      itemCount: stepperSteps.length,
      itemBuilder: (context, index) {
        final step = stepperSteps[index];
        final bool isLastStep = index == stepperSteps.length - 1;
        final bool isFirstStep = index == 0;

        Color dotColor = step.isActive ? kTertiaryColor : kBorderGreyColor;
        Color lineColor =
            step.isActive ? kTertiaryColor : kBorderGreyColor.withOpacity(0.5);

        return IntrinsicHeight(
          // Ensure children take up available height
          child: Row(
            crossAxisAlignment:
                CrossAxisAlignment.stretch, // Stretch children vertically
            children: [
              // Stepper Line and Dot
              Column(
                mainAxisAlignment: MainAxisAlignment.start, // Align dot to top
                children: [
                  // Top part of the line (only for middle/last steps)
                  Container(
                    height:
                        isFirstStep ? 10 : 30, // Shorter top line for first dot
                    width: 3,
                    color:
                        isFirstStep
                            ? Colors.transparent
                            : lineColor, // Transparent for first step above dot
                  ),
                  Container(
                    width: 20,
                    height: 20,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: dotColor,
                    ),
                  ),
                  // Bottom part of the line (only for first/middle steps)
                  Expanded(
                    // Take remaining vertical space
                    child: Container(
                      width: 3,
                      color:
                          isLastStep
                              ? Colors.transparent
                              : lineColor, // Transparent for last step below dot
                    ),
                  ),
                ],
              ),
              const SizedBox(width: 15), // Spacing between stepper and content
              // Stepper Content
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    MyText(
                      text: step.title,
                      size: 16,
                      weight: FontWeight.bold,
                      color: kBlackColor,
                    ),
                    MyText(
                      text: step.subtitle,
                      size: 14,
                      color: kTertiaryColor,
                      paddingTop: 5,
                    ),
                    if (!isLastStep) // Add space between steps, but not after the last step
                      const SizedBox(
                        height: 30,
                      ), // Adjust height for spacing between steps
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
