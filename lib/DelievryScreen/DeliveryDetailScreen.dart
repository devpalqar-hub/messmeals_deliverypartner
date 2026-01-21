import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';

import 'package:messmeals_deliverypaartner/DelievryScreen/Service/DeliveryCoontroller.dart';
import 'package:messmeals_deliverypaartner/DelievryScreen/Model/DeliveryDetailModel.dart';

class DeliveryDetailScreen extends StatefulWidget {
  final String deliveryId;

  const DeliveryDetailScreen({super.key, required this.deliveryId});

  @override
  State<DeliveryDetailScreen> createState() => _DeliveryDetailScreenState();
}

class _DeliveryDetailScreenState extends State<DeliveryDetailScreen> {
  final DeliveryController controller = Get.put(DeliveryController());
  final List<String> statusList = ["PENDING", "PROGRESS", "DELIVERED"];

  @override
  void initState() {
    super.initState();
    controller.fetchDeliveryDetail(widget.deliveryId);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF6F7FB),
      appBar: AppBar(
       title:  Text("Delivery Details",style: TextStyle(color: Colors.white,fontWeight: FontWeight.w600),),
        backgroundColor:Color(0xff0D47A1),
      ),
      body: Obx(() {
        if (controller.isDetailLoading.value) {
          return const Center(child: CircularProgressIndicator());
        }

        final delivery = controller.deliveryDetail.value;

        if (delivery == null) {
          return Center(
            child: Text(
              "No delivery details found",
              style: GoogleFonts.inter(fontSize: 16.sp, color: Colors.grey),
            ),
          );
        }

        final currentStatus = delivery.status ?? "--";
        final statusColor = _statusColor(currentStatus);

        return Column(
          children: [
            // ---------------- STATUS CHIP ----------------
            Padding(
              padding: EdgeInsets.all(16.w),
              child: Align(
                alignment: Alignment.centerLeft,
                child: Container(
                  padding:
                      EdgeInsets.symmetric(horizontal: 12.w, vertical: 6.h),
                  decoration: BoxDecoration(
                    color: statusColor.withOpacity(0.2),
                    borderRadius: BorderRadius.circular(20.r),
                  ),
                  child: Text(
                    currentStatus,
                    style: GoogleFonts.inter(
                        fontSize: 14.sp,
                        fontWeight: FontWeight.w600,
                        color: statusColor),
                  ),
                ),
              ),
            ),

            // ---------------- DETAILS ----------------
            Expanded(
              child: SingleChildScrollView(
                padding: EdgeInsets.symmetric(horizontal: 16.w),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _section("Customer", [
                      ["Name", delivery.customer?.name ?? "--"],
                      ["Phone", delivery.customer?.phone ?? "--"],
                      ["Address", delivery.customer?.address ?? "--"],
                    ]),
                    SizedBox(height: 20.h),
                    _section("Mess / Provider", [
                      ["Name", delivery.mess?.name ?? "--"],
                      ["Address", delivery.mess?.address ?? "--"],
                    ]),
                    SizedBox(height: 20.h),
                    _section("Plan", [
                      ["Name", delivery.plan?.name ?? "--"],
                      ["Price", delivery.plan?.price ?? "--"],
                    ]),
                    SizedBox(height: 20.h),
                    _section("Delivery Info", [
                      ["Delivery ID", delivery.id ?? "--"],
                      ["Scheduled At", formatDateTime(delivery.date)],
                    ]),
                  ],
                ),
              ),
            ),

            // ---------------- BOTTOM BUTTON ----------------
            Padding(
              padding: EdgeInsets.all(50.w),
              child: SizedBox(
                width: double.infinity,
                child: Obx(() {
                  final updatedStatus =
                      controller.deliveryDetail.value?.status ?? "--";
                  final updatedColor = _statusColor(updatedStatus);

                  return ElevatedButton(
                    onPressed: () => _showStatusBottomSheet(delivery),
                    style: ElevatedButton.styleFrom(
                      padding: EdgeInsets.symmetric(vertical: 14.h),
                      backgroundColor: updatedColor,
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12.r)),
                    ),
                    child: Text(
                      "Current Status: $updatedStatus",
                      style: GoogleFonts.inter(
                        fontSize: 16.sp,
                        fontWeight: FontWeight.w600,
                        color: Colors.white,
                      ),
                    ),
                  );
                }),
              ),
            ),
          ],
        );
      }),
    );
  }

  // ---------------- STATUS COLOR HELPER ----------------
  Color _statusColor(String status) {
    switch (status) {
      case "DELIVERED":
        return Colors.green;
      case "PROGRESS":
        return Colors.orange;
      case "PENDING":
      default:
        return Colors.red;
    }
  }

  // ---------------- SECTION BUILDER ----------------
  Widget _section(String title, List<List<String>> items) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: GoogleFonts.inter(
              fontSize: 18.sp, fontWeight: FontWeight.w600, color: Colors.black87),
        ),
        SizedBox(height: 8.h),
        ...items.map((item) => Padding(
              padding: EdgeInsets.symmetric(vertical: 4.h),
              child: Row(
                children: [
                  SizedBox(
                    width: 120.w,
                    child: Text(
                      "${item[0]}:",
                      style: GoogleFonts.inter(
                          fontSize: 14.sp, fontWeight: FontWeight.w500),
                    ),
                  ),
                  Expanded(
                    child: Text(
                      item[1],
                      style: GoogleFonts.inter(fontSize: 14.sp),
                    ),
                  ),
                ],
              ),
            )),
      ],
    );
  }

  // ---------------- BOTTOM SHEET ----------------
  void _showStatusBottomSheet(DeliveryDetailModel delivery) {
    Get.bottomSheet(
      Container(
        padding: EdgeInsets.all(16.w),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(16.r)),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              "Update Delivery Status",
              style:
                  GoogleFonts.inter(fontSize: 16.sp, fontWeight: FontWeight.w600),
            ),
            SizedBox(height: 12.h),
            ...statusList.map((status) {
              return ListTile(
                title: Text(status,
                    style: GoogleFonts.inter(fontWeight: FontWeight.w500)),
                trailing: delivery.status == status
                    ? const Icon(Icons.check, color: Colors.green)
                    : null,
                onTap: () async {
                  Get.back(); // close bottom sheet
                  await controller.updateDeliveryStatus(
                    deliveryId: delivery.id!,
                    status: status,
                  );
                  // Refresh details after status change
                  controller.fetchDeliveryDetail(delivery.id!);
                },
              );
            }).toList(),
          ],
        ),
      ),
    );
  }

  // ---------------- DATE FORMAT ----------------
  String formatDateTime(dynamic date) {
    if (date == null) return "--";
    try {
      DateTime dt;
      if (date is String) {
        dt = DateTime.parse(date);
      } else if (date is DateTime) {
        dt = date;
      } else {
        return "--";
      }
      return DateFormat('dd MMM yyyy, hh:mm a').format(dt);
    } catch (_) {
      return "--";
    }
  }
}
