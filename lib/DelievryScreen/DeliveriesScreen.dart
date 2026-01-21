import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:messmeals_deliverypaartner/DelievryScreen/DeliveryDetailScreen.dart';

import 'package:messmeals_deliverypaartner/DelievryScreen/Service/DeliveryCoontroller.dart';
import 'package:messmeals_deliverypaartner/DelievryScreen/Views/DeliveryCard.dart';

class DeliveryScreen extends StatefulWidget {
  const DeliveryScreen({super.key});

  @override
  State<DeliveryScreen> createState() => _DeliveryScreenState();
}

class _DeliveryScreenState extends State<DeliveryScreen> {
  final DeliveryController controller = Get.put(DeliveryController());

  String? selectedStatus; // default: not selected
  DateTime? selectedDate;

  final List<String> statusList = ["PENDING", "PROGRESS", "DELIVERED"];

  @override
  void initState() {
    super.initState();
    controller.fetchDeliveries(); // initial load without filters
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF6F7FB),
      appBar: AppBar(
        title:    Text("Deliveries",style: TextStyle(color: Colors.white,fontWeight: FontWeight.w600),),
        backgroundColor:Color(0xff0D47A1)
      ),
      body: Column(
        children: [
          _searchAndFilters(),

          /// ---------------- DELIVERY LIST ----------------
          Expanded(
            child: Obx(() {
              if (controller.isLoading.value) {
                return const Center(child: CircularProgressIndicator());
              }

              if (controller.deliveries.isEmpty) {
                return Center(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(Icons.delivery_dining, size: 60.sp, color: Colors.grey),
                      SizedBox(height: 12.h),
                      Text(
                        "No deliveries found",
                        style: GoogleFonts.inter(
                          fontSize: 16.sp,
                          color: Colors.grey,
                        ),
                      ),
                      SizedBox(height: 4.h),
                      Text(
                        "Try changing status or date filters",
                        style: GoogleFonts.inter(
                          fontSize: 14.sp,
                          color: Colors.grey.shade500,
                        ),
                      ),
                    ],
                  ),
                );
              }

           return ListView.builder(
  padding: EdgeInsets.all(16.w),
  itemCount: controller.deliveries.length,
  itemBuilder: (_, index) {
    final delivery = controller.deliveries[index];
    final mess = delivery.mess;

    return DeliveryCard(
  customerName: mess?.name ?? "Unknown Customer",
  orderId: "#${delivery.deliveryId}",
  address: mess?.address ?? "No address available",
  time: _formatTime(delivery.date),
  status: delivery.status ?? "-", 
   //planName: delivery.plan.name, // Plan chip
  onTap: () {
    // Navigate to DeliveryDetailScreen
    Get.to(() => DeliveryDetailScreen(
          deliveryId: delivery.deliveryId,
        ));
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

  // ---------------- SEARCH + FILTERS ----------------
  Widget _searchAndFilters() {
    return Container(
      padding: EdgeInsets.fromLTRB(16.w, 16.h, 16.w, 12.h),
      //color: Colors.white,
      child: Column(
        children: [
          /// SEARCH
          TextField(
            decoration: InputDecoration(
              hintText: "Search deliveries",
              prefixIcon: const Icon(Icons.search),
              filled: true,
              fillColor: Colors.white,
              border: OutlineInputBorder(
                
                borderRadius: BorderRadius.circular(14.r),
                borderSide: BorderSide.none,
                
              ),
              
            ),
          ),

          SizedBox(height: 14.h),

          /// FILTERS
          Row(
            children: [
              _statusFilterChip(),
              SizedBox(width: 12.w),
              _dateFilterChip(),
              const Spacer(),
              _clearFilterButton(),
            ],
          ),
        ],
      ),
    );
  }

  // ---------------- STATUS FILTER ----------------
 // ---------------- STATUS FILTER ----------------
Widget _statusFilterChip() {
  return PopupMenuButton<String>(
    onSelected: (value) {
      setState(() => selectedStatus = value);
      controller.fetchDeliveries(
        status: selectedStatus,
        date: selectedDate, // <-- pass DateTime?
      );
    },
    itemBuilder: (_) => statusList
        .map((status) => PopupMenuItem(value: status, child: Text(status)))
        .toList(),
    child: _filterChipUI(
      icon: Icons.tune,
      label: selectedStatus ?? "Status",
      isActive: selectedStatus != null,
    ),
  );
}

// ---------------- DATE FILTER ----------------
Widget _dateFilterChip() {
  return InkWell(
    onTap: () async {
      final pickedDate = await showDatePicker(
        context: context,
        initialDate: selectedDate ?? DateTime.now(),
        firstDate: DateTime.now().subtract(const Duration(days: 30)),
        lastDate: DateTime.now().add(const Duration(days: 30)),
      );

      if (pickedDate != null) {
        setState(() => selectedDate = pickedDate);

        controller.fetchDeliveries(
          status: selectedStatus,
          date: pickedDate, // <-- pass DateTime directly
        );
      }
    },
    child: _filterChipUI(
      icon: Icons.calendar_today,
      label: selectedDate != null
          ? DateFormat('dd MMM').format(selectedDate!)
          : "Date",
      isActive: selectedDate != null,
    ),
  );
}

  // ---------------- FILTER CHIP UI ----------------
  Widget _filterChipUI({
    required IconData icon,
    required String label,
    required bool isActive,
  }) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 10.h),
      decoration: BoxDecoration(
        color: isActive ? const Color(0xffE7F1FF) : const Color(0xffF4F5F9),
        borderRadius: BorderRadius.circular(12.r),
        border: Border.all(
          color: isActive ? Colors.blue : Colors.grey.shade300,
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 18.sp, color: Colors.blue),
          SizedBox(width: 6.w),
          Text(
            label,
            style: GoogleFonts.inter(
              fontSize: 13.sp,
              fontWeight: FontWeight.w500,
            ),
          ),
          const Icon(Icons.keyboard_arrow_down, size: 18),
        ],
      ),
    );
  }

  // ---------------- CLEAR FILTER ----------------
  Widget _clearFilterButton() {
    return InkWell(
      onTap: () {
        setState(() {
          selectedStatus = null;
          selectedDate = null;
        });

        controller.fetchDeliveries();
      },
      child: Container(
        padding: EdgeInsets.all(10.w),
        decoration: BoxDecoration(
          color: const Color(0xffF4F5F9),
          borderRadius: BorderRadius.circular(12.r),
        ),
        child: const Icon(Icons.close, size: 18),
      ),
    );
  }

  // ---------------- TIME FORMAT ----------------
  String _formatTime(String iso) {
    try {
      return DateFormat('hh:mm a').format(DateTime.parse(iso));
    } catch (_) {
      return "--";
    }
  }
}
