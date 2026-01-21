import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';

import 'package:messmeals_deliverypaartner/OrderScreen/Services/OrderController.dart';
import 'package:messmeals_deliverypaartner/OrderScreen/Views/OrderCard.dart';

class OrdersScreen extends StatefulWidget {
  const OrdersScreen({super.key});

  @override
  State<OrdersScreen> createState() => _OrdersScreenState();
}

class _OrdersScreenState extends State<OrdersScreen> {
  final ActiveOrderController controller = Get.put(ActiveOrderController());
  String searchQuery = "";

  @override
  void initState() {
    super.initState();
    // Fetch orders on screen load
    controller.fetchActiveOrders();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
       backgroundColor: const Color(0xffF6F7FB),
      appBar: AppBar(
        title:  Text("Subscription Orders",style: TextStyle(color: Colors.white,fontWeight: FontWeight.w600),),
        backgroundColor:Color(0xff0D47A1),
      ),
      body: Column(
        children: [
          // ---------------- SEARCH BAR ----------------
          Padding(
            padding: EdgeInsets.fromLTRB(16.w, 16.h, 16.w, 12.h),
            child: TextField(
              onChanged: (value) => setState(() => searchQuery = value),
              decoration: InputDecoration(
                hintText: "Search orders",
                prefixIcon: const Icon(Icons.search),
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(14.r),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
          ),

          // ---------------- ORDER LIST ----------------
          Expanded(
            child: Obx(() {
              if (controller.isLoading.value) {
                return const Center(child: CircularProgressIndicator());
              }

              final orders = controller.activeOrders
                  .where((order) => order.customer.name
                      .toLowerCase()
                      .contains(searchQuery.toLowerCase()))
                  .toList();

              if (orders.isEmpty) {
                return Center(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(Icons.delivery_dining,
                          size: 60.sp, color: Colors.grey),
                      SizedBox(height: 12.h),
                      Text(
                        "No orders found",
                        style: GoogleFonts.inter(
                          fontSize: 16.sp,
                          color: Colors.grey,
                        ),
                      ),
                    ],
                  ),
                );
              }

              return ListView.builder(
                padding: EdgeInsets.symmetric(horizontal: 16.h,vertical: 6.h),
                itemCount: orders.length,
                itemBuilder: (_, index) {
                  final order = orders[index];
                  return OrderCard(
                    customerName: order.customer.name,
                    orderId: "#${order.subscriptionId.substring(0, 6)}",
                    address: order.mess.address ?? "No address",
                    planName: order.plan.name,
                    planPrice: order.plan.price,
                    time: _formatTime(order.startDate),
                    onTap: () {
                      // TODO: Navigate to order detail if needed
                    },
                  );
                },
              );
            }),
          ),
        ],
      ),
    );
  }

  // ---------------- TIME FORMAT ----------------
  String _formatTime(DateTime? date) {
    if (date == null) return "--";
    try {
      return DateFormat('dd MMM, hh:mm a').format(date);
    } catch (_) {
      return "--";
    }
  }
}
