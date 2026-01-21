import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

class OrderCard extends StatelessWidget {
  final String customerName;
  final String orderId;
  final String address;
  final String planName;
  final String planPrice;
  final String time;
  final VoidCallback onTap;

  const OrderCard({
    super.key,
    required this.customerName,
    required this.orderId,
    required this.address,
    required this.planName,
    required this.planPrice,
    required this.time,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: EdgeInsets.only(bottom: 12.h),
        padding: EdgeInsets.all(16.w),
          decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12.r),
         border: Border.all(color: Colors.grey.shade200),
          
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Customer Name + Order ID
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  customerName,
                  style: GoogleFonts.inter(
                      fontSize: 16.sp, fontWeight: FontWeight.w600),
                ),
                Text(
                  orderId,
                  style: GoogleFonts.inter(
                      fontSize: 14.sp, color: Colors.grey.shade600),
                ),
              ],
            ),
            SizedBox(height: 8.h),

            // Address
            Text(
              address,
              style: GoogleFonts.inter(fontSize: 14.sp, color: Colors.grey[700]),
            ),
            SizedBox(height: 8.h),

            // Plan Name + Price
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  planName,
                  style: GoogleFonts.inter(
                      fontSize: 14.sp, fontWeight: FontWeight.w500),
                ),
                Text(
                  "₹$planPrice",
                  style: GoogleFonts.inter(
                      fontSize: 14.sp, fontWeight: FontWeight.w500),
                ),
              ],
            ),
            SizedBox(height: 8.h),

            // Time
            Text(
              time,
              style: GoogleFonts.inter(fontSize: 12.sp, color: Colors.grey),
            ),
          ],
        ),
      ),
    );
  }
}
