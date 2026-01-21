import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

class DeliveryCard extends StatelessWidget {
  final String customerName;
  final String orderId;
  final String address;
  final String time;
  final String status; // Status chip
  final String? planName; // Optional Plan Name chip
  final VoidCallback? onTap;

  const DeliveryCard({
    super.key,
    required this.customerName,
    required this.orderId,
    required this.address,
    required this.time,
    required this.status,
    this.planName, // only pass in HomeScreen
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        margin: EdgeInsets.only(bottom: 16.h),
        padding: EdgeInsets.all(16.w),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12.r),
          border: Border.all(color: Colors.grey.shade200),
        ),
        child: Stack(
          children: [
            /// Main Column
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    /// Customer Name
                    Text(
                      customerName,
                      style: GoogleFonts.inter(
                        fontSize: 16.sp,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const Spacer(),
                    /// Plan Name Chip (only if provided)
                    if (planName != null) _chip(planName!, isPlan: true),
                    SizedBox(width: planName != null ? 8.w : 0),
                    /// Status Chip
                    _chip(status, isStatus: true),
                  ],
                ),
                SizedBox(height: 6.h),

                /// Order ID
                Text(
                  orderId,
                  style: GoogleFonts.inter(
                    fontSize: 13.sp,
                    color: Colors.grey,
                  ),
                ),
                SizedBox(height: 10.h),

                /// Address
                Row(
                  children: [
                    const Icon(Icons.location_on_outlined, size: 18),
                    SizedBox(width: 6.w),
                    Expanded(
                      child: Text(
                        address,
                        style: GoogleFonts.inter(fontSize: 14.sp),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 8.h),

                /// Time
                Row(
                  children: [
                    const Icon(Icons.access_time, size: 18),
                    SizedBox(width: 6.w),
                    Text(
                      time,
                      style: GoogleFonts.inter(fontSize: 14.sp),
                    ),
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  /// ---------------- CHIP ----------------
  Widget _chip(String text, {bool isStatus = false, bool isPlan = false}) {
    Color color;
    if (isStatus) {
      if (text == "DELIVERED") {
        color = Colors.green;
      } else if (text == "PROGRESS") {
        color = Colors.orange;
      } else {
        color = Colors.red;
      }
    } else if (isPlan) {
      color = Colors.blue;
    } else {
      color = Colors.grey;
    }

    return Container(
      padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 4.h),
      decoration: BoxDecoration(
        color: (isStatus || isPlan) ? color.withOpacity(0.2) : Colors.white,
        borderRadius: BorderRadius.circular(20.r),
        border: Border.all(
            color: isStatus
                ? color
                : isPlan
                    ? Colors.blue
                    : Colors.grey.shade300),
      ),
      child: Text(
        text,
        style: GoogleFonts.inter(
          fontSize: 12.sp,
          fontWeight: FontWeight.w600,
          color: isStatus
              ? color
              : isPlan
                  ? Colors.blue
                  : Colors.black,
        ),
      ),
    );
  }
}
