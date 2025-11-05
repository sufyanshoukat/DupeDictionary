// Data models for Order and OrderItem
import 'package:dupe_dictionary_app/constants/app_colors.dart';
import 'package:dupe_dictionary_app/constants/app_fonts.dart';
import 'package:dupe_dictionary_app/constants/app_images.dart';
import 'package:dupe_dictionary_app/constants/app_styling.dart';
import 'package:dupe_dictionary_app/view/screens/profile/order_detail.dart';
import 'package:dupe_dictionary_app/view/widget/common_image_view_widget.dart';
import 'package:dupe_dictionary_app/view/widget/general_appbar.dart';
import 'package:dupe_dictionary_app/view/widget/my_button.dart';
import 'package:dupe_dictionary_app/view/widget/my_text_widget.dart';
import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/get_navigation.dart';

class OrdersScreen extends StatefulWidget {
  const OrdersScreen({Key? key}) : super(key: key);

  @override
  State<OrdersScreen> createState() => _OrdersScreenState();
}

class _OrdersScreenState extends State<OrdersScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  // Sample Orders Data
  final List<Order> _allOrders = [
    Order(
      id: "404502231",
      itemCount: 3,
      totalAmount: 113.79,
      status: OrderStatus.active,
      items: [
        OrderItem(imagePath: Assets.imagesP1),
        OrderItem(imagePath: Assets.imagesP1),
        OrderItem(imagePath: Assets.imagesP1),
      ],
    ),
    Order(
      id: "404502232",
      itemCount: 2,
      totalAmount: 50.00,
      status: OrderStatus.active, // Another active order for demonstration
      items: [
        OrderItem(imagePath: Assets.imagesP1),
        OrderItem(imagePath: Assets.imagesP1),
      ],
    ),
    Order(
      id: "505603341",
      itemCount: 1,
      totalAmount: 25.50,
      status: OrderStatus.completed,
      items: [OrderItem(imagePath: Assets.imagesP1)],
    ),
    Order(
      id: "606704451",
      itemCount: 5,
      totalAmount: 200.00,
      status: OrderStatus.cancelled,
      items: [
        OrderItem(imagePath: Assets.imagesP1),
        OrderItem(imagePath: Assets.imagesP1),
      ],
    ),
  ];

  List<Order> _getOrdersByStatus(OrderStatus status) {
    return _allOrders.where((order) => order.status == status).toList();
  }

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: MyAppBar(title: "Orders"),
      body: Column(
        children: [
          TabBar(
            controller: _tabController,
            indicatorColor: kTertiaryColor,
            labelColor: kTertiaryColor,
            unselectedLabelColor: kQuaternaryColor,
            indicatorSize: TabBarIndicatorSize.tab,
            labelStyle: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w500,
              fontFamily: AppFonts.SF_PRO_DISPLAY,
            ),
            unselectedLabelStyle: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w500,
              fontFamily: AppFonts.SF_PRO_DISPLAY,
            ),
            tabs: [
              Tab(text: "Active"),
              Tab(text: "Completed"),
              Tab(text: "Cancelled"),
            ],
          ),

          // ----- Tab Bar View -------
          Expanded(
            child: TabBarView(
              controller: _tabController,
              children: [
                // Active Orders Tab
                _buildOrderList(_getOrdersByStatus(OrderStatus.active)),
                // Completed Orders Tab
                _buildOrderList(_getOrdersByStatus(OrderStatus.completed)),
                // Cancelled Orders Tab
                _buildOrderList(_getOrdersByStatus(OrderStatus.cancelled)),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // Private widget to build the list of orders for each tab
  Widget _buildOrderList(List<Order> orders) {
    if (orders.isEmpty) {
      return Center(
        child: MyText(
          text: "No orders in this category.",
          size: 16,
          color: kTertiaryColor,
        ),
      );
    }
    return ListView.builder(
      padding: const EdgeInsets.all(20.0),
      itemCount: orders.length,
      itemBuilder: (context, index) {
        return _buildOrderCard(orders[index]);
      },
    );
  }

  // Private widget to build an individual order card
  Widget _buildOrderCard(Order order) {
    Color statusColor;
    String statusText;

    switch (order.status) {
      case OrderStatus.active:
        statusColor = kSecondaryColor; // Yellowish for PENDING/IN PROGRESS
        statusText = "PENDING"; // Can be changed based on actual progress
        break;
      case OrderStatus.completed:
        statusColor = Color(0xff34C759);
        statusText = "DELIVERED";
        break;
      case OrderStatus.cancelled:
        statusColor = Color(0xffFF3B30);
        statusText = "CANCELLED";
        break;
    }

    // Adjust status text and color based on the screenshot example
    if (order.id == "404502231" && order.status == OrderStatus.active) {
      statusText = "PENDING";
      statusColor = kSecondaryColor;
    } else if (order.id == "404502231" && order.status == OrderStatus.active) {
      // Second one with IN PROGRESS
      statusText = "IN PROGRESS";
      statusColor = Color(0xff007AFF);
    }

    return Container(
      margin: EdgeInsets.only(bottom: 12),
      padding: EdgeInsets.all(12),
      decoration: AppStyling().myDecoration(
        color: kQuaternaryColor.withValues(alpha: 0.02),
        borderColor: kBorderGreyColor,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              MyText(
                text: "Order ID # ${order.id}",
                size: 14,
                weight: FontWeight.w500,
              ),
              Container(
                padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: AppStyling().myDecoration(
                  color: statusColor.withOpacity(0.1),
                  borderColor: kTransperentColor,
                  radius: 100,
                ),
                child: MyText(
                  text: statusText,
                  size: 10,
                  weight: FontWeight.w500,
                  color: statusColor,
                ),
              ),
            ],
          ),

          MyText(
            text:
                "${order.itemCount} items • \$${order.totalAmount.toStringAsFixed(2)}",
            size: 12,
            weight: FontWeight.w400,
            color: kQuaternaryColor,
            paddingBottom: 16,
          ),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children:
                  order.items.map((item) {
                    return Padding(
                      padding: EdgeInsets.only(right: 10.0),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(8),
                        child: CommonImageView(
                          imagePath: item.imagePath,
                          height: 76,
                          width: 76,
                          fit: BoxFit.cover,
                        ),
                      ),
                    );
                  }).toList(),
            ),
          ),
          Padding(
            padding: EdgeInsets.symmetric(vertical: 12),
            child: Divider(thickness: 1, color: kBorderGreyColor),
          ),

          Row(
            children: [
              Expanded(
                child: _buildActionButton(
                  text: "Track Order",
                  buttonColor: const Color(0xFFFF9C00), // Orange
                  textColor: kPrimaryColor,
                  onTap: () {
                    // print("Track Order ${order.id}");
                    Get.to(() => OrderDetailsScreen());
                  },
                ),
              ),
              if (order.status == OrderStatus.active) ...[
                const SizedBox(width: 10),
                Expanded(
                  child: _buildActionButton(
                    text: "Cancel Order",
                    buttonColor: kBorderGreyColor.withOpacity(
                      0.5,
                    ), // Light grey
                    textColor: kQuaternaryColor,
                    onTap: () {
                      print("Cancel Order ${order.id}");
                    },
                  ),
                ),
              ],
            ],
          ),
        ],
      ),
    );
  }

  // Private widget for common button styling
  Widget _buildActionButton({
    required String text,
    required Color buttonColor,
    required Color textColor,
    required VoidCallback onTap,
  }) {
    return MyButton(
      height: 40,
      fontSize: 14,
      onTap: onTap,
      buttonText: text,
      radius: 100,
      backgroundColor: buttonColor,
      fontColor: textColor,
    );

    // ElevatedButton(
    //   onPressed: onTap,
    //   style: ElevatedButton.styleFrom(
    //     backgroundColor: buttonColor,
    //     shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(100)),
    //     padding: const EdgeInsets.symmetric(vertical: 12),
    //     elevation: 0, // No shadow for these buttons
    //   ),
    //   child: MyText(
    //     text: text,
    //     size: 16,
    //     weight: FontWeight.bold,
    //     color: textColor,
    //   ),
    // );
  }
}

class OrderItem {
  final String imagePath;
  // You could add more item details here like name, price etc.

  OrderItem({required this.imagePath});
}

enum OrderStatus { active, completed, cancelled }

class Order {
  final String id;
  final int itemCount;
  final double totalAmount;
  final OrderStatus status;
  final List<OrderItem> items;

  Order({
    required this.id,
    required this.itemCount,
    required this.totalAmount,
    required this.status,
    required this.items,
  });
}
