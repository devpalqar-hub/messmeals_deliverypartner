import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:messmeals_deliverypaartner/DelievryScreen/DeliveriesScreen.dart';
import 'package:messmeals_deliverypaartner/DelievryScreen/Model/DeliveryModel.dart';
import 'package:messmeals_deliverypaartner/DelievryScreen/Service/DeliveryCoontroller.dart';
import 'package:messmeals_deliverypaartner/DelievryScreen/Views/DeliveryCard.dart';


class HomeScreen extends StatelessWidget {
  HomeScreen({super.key});

  // Initialize DeliveryController
  final DeliveryController controller = Get.put(DeliveryController());

  @override
  Widget build(BuildContext context) {
    // Fetch today's deliveries
    controller.fetchDeliveries();

    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        children: [
          _header(),
          Expanded(
            child: SingleChildScrollView(
              padding: EdgeInsets.all(16.w),
              child: Column(
                children: [
                  _statsGrid(),
                  SizedBox(height: 24.h),
                  _todayDeliveriesHeader(),
                  SizedBox(height: 12.h),

                  /// ---------------- LIST OF TODAY'S DELIVERIES ----------------
                  Obx(() {
                    if (controller.isLoading.value) {
                      return const Center(child: CircularProgressIndicator());
                    }

                    if (controller.deliveries.isEmpty) {
                      return Text(
                        "No deliveries today",
                        style: GoogleFonts.inter(fontSize: 14.sp),
                      );
                    }

                  return Column(
  children: controller.deliveries.map((delivery) {
    return DeliveryCard(
      customerName: delivery.mess.name,
      orderId: "#${delivery.deliveryId}",
      address: delivery.mess.address ?? "-",
      time: _formatTime(delivery.date),
    status: delivery.status ?? "-", 
      planName: delivery.plan.name, // Plan chip
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => const DeliveryScreen(),
          ),
        );
      },
    );
  }).toList(),
);

                  }),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ---------------- HEADER ----------------
  Widget _header() {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.fromLTRB(20.w, 60.h, 20.w, 30.h),
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [Color(0xff0D47A1), Color(0xff1E5FD8)],
        ),
        borderRadius: BorderRadius.vertical(bottom: Radius.circular(20)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Dashboard",
            style: GoogleFonts.inter(
              fontSize: 26.sp,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
          SizedBox(height: 6.h),
          Text(
            "Welcome back, Partner!",
            style: GoogleFonts.inter(
              fontSize: 15.sp,
              color: Colors.white.withOpacity(.85),
            ),
          ),
        ],
      ),
    );
  }

  // ---------------- STATS GRID ----------------
  Widget _statsGrid() {
    return GridView.count(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      crossAxisCount: 2,
      crossAxisSpacing: 16.w,
      mainAxisSpacing: 16.h,
      childAspectRatio: 0.9,
      children: [
        _statCard(Icons.inventory_2, Colors.blue, "248", "Total Deliveries", "+12 this week"),
        _statCard(Icons.check_circle, Colors.green, "236", "Completed", "95.2% rate"),
        _statCard(Icons.coffee, Colors.teal, "142", "Lunch Count", "Today: 8"),
        _statCard(Icons.restaurant, Colors.orange, "106", "Dinner Count", "Today: 5"),
      ],
    );
  }

  Widget _statCard(IconData icon, Color color, String value, String title, String sub) {
    return Container(
      padding: EdgeInsets.all(16.w),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16.r),
        border: Border.all(color: Colors.grey.shade200),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(.05), blurRadius: 10.r)],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: EdgeInsets.all(10.w),
            decoration: BoxDecoration(
              color: color.withOpacity(.12),
              borderRadius: BorderRadius.circular(12.r),
            ),
            child: Icon(icon, color: color),
          ),
          SizedBox(height: 16.h),
          Text(value, style: GoogleFonts.inter(fontSize: 28.sp, fontWeight: FontWeight.bold)),
          SizedBox(height: 4.h),
          Text(title, style: GoogleFonts.inter(fontSize: 14.sp, color: Colors.grey)),
          SizedBox(height: 4.h),
          Text(sub,
              style: GoogleFonts.inter(fontSize: 14.sp, color: const Color(0xFF3678F6), fontWeight: FontWeight.w500)),
        ],
      ),
    );
  }

  // ---------------- TODAY DELIVERIES HEADER ----------------
  Widget _todayDeliveriesHeader() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text("Today's Deliveries",
            style: GoogleFonts.inter(fontSize: 18.sp, fontWeight: FontWeight.w600)),
        Obx(() => Text(
              "${controller.deliveries.length} items",
              style: GoogleFonts.inter(fontSize: 15.sp, color: Colors.grey, fontWeight: FontWeight.w500),
            )),
      ],
    );
  }

String _formatTime(String isoDate) {
  try {
    final dt = DateTime.parse(isoDate);
    return DateFormat('hh:mm a').format(dt); // e.g., 12:30 PM
  } catch (_) {
    return "--";
  }
}
}