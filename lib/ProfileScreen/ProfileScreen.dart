import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:messmeals_deliverypaartner/LoginScreen/Service/LoginController.dart';
import 'package:messmeals_deliverypaartner/ProfileScreen/Service/ProfileController.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final profileController = Get.put(ProfileController());
    profileController.fetchProfile();

    return Scaffold(
      backgroundColor: const Color(0xffF6F7FB),
      appBar: AppBar(
         title:  Text("My Profile",style: TextStyle(color: Colors.white,fontWeight: FontWeight.w600),),
        centerTitle: true,
        backgroundColor: Color(0xff0D47A1),
      ),
      body: Obx(() {
        if (profileController.isLoading.value) {
          return const Center(child: CircularProgressIndicator());
        }

        final profile = profileController.profile.value;
        final mess = profileController.mess.value;

        if (profile == null) {
          return const Center(child: Text("Profile not available"));
        }

        return SingleChildScrollView(
          padding: EdgeInsets.all(16.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // ---------------- Avatar + Name + Email ----------------
              Row(
                children: [
                  CircleAvatar(
                    radius: 26.r,
                    backgroundColor: Color(0xff0D47A1),
                    child: Text(
                      profile.name.isNotEmpty ? profile.name[0] : "?",
                      style: GoogleFonts.inter(
                        fontSize: 22.sp,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                  ),
                  SizedBox(width: 12.w),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        profile.name,
                        style: GoogleFonts.inter(
                          fontSize: 18.sp,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      SizedBox(height: 4.h),
                      Text(
                        profile.email,
                        style: GoogleFonts.inter(
                          fontSize: 14.sp,
                          color: Colors.grey[700],
                        ),
                      ),
                    ],
                  ),
                ],
              ),

              SizedBox(height: 20.h),
              Divider(color: Colors.grey.shade300),
              SizedBox(height: 20.h),

              // ---------------- Address Box ----------------
             _title("Address"),
SizedBox(height: 8.h),

_boxContainer(
  child: Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      _infoRow("Address", profile.address),
      _infoRow("Region", profile.deliveryRegion),
    ],
  ),
),


              SizedBox(height: 16.h),

              // ---------------- Mess Box ----------------
            if (mess != null) ...[
  SizedBox(height: 16.h),

  _title("Mess Information"),
  SizedBox(height: 8.h),

  _boxContainer(
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _infoRow("Name", mess.name),
        _infoRow("Address", mess.address),
        _infoRow("Phone", mess.phone),
        _infoRow("Email", mess.email),
      ],
    ),
  ),
],

              SizedBox(height: 16.h),

              // ---------------- Online Status Box ----------------
           SizedBox(height: 16.h),

_title("Availability"),
SizedBox(height: 8.h),

_boxContainer(
  child: Obx(() {
    final isOnline =
        profileController.profile.value?.isonline ?? false;

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              isOnline ? "You are Online" : "You are Offline",
              style: GoogleFonts.inter(
                fontSize: 13.sp,
                color: isOnline ? Colors.green : Colors.red,
              ),
            ),
          ],
        ),
        Switch(
          value: isOnline,
          onChanged: profileController.updateAgentStatus,
          activeColor: Colors.green,
        ),
      ],
    );
  }),
),


            

              // ---------------- Logout Button ----------------
          SizedBox(height: 24.h),

_title("Account"),
SizedBox(height: 8.h),

_boxContainer(
  child: SizedBox(
    width: 200.w,
    child: Padding(
      padding:  EdgeInsets.symmetric(horizontal: 30.w),
      child: ElevatedButton(
        onPressed: () {
          Get.find<AuthenticationController>().logoutWithConfirmation();
        },
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.red,
          padding: EdgeInsets.symmetric(vertical: 8.h),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12.r),
          ),
        ),
        child: Text(
          "Logout",
          style: GoogleFonts.inter(
            fontSize: 16.sp,
            color: Colors.white,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    ),
  ),
),

            ],
          ),
        );
      }),
    );
  }

  // ---------------- Reusable Box Container ----------------
  Widget _boxContainer({required Widget child}) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(16.w),
      decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12.r),
         border: Border.all(color: Colors.grey.shade200),
          
        ),
      child: child,
    );
  }

  Widget _title(String text) {
    return Padding(
      padding:  EdgeInsets.only(left:8.w),
      child: Text(
        text,
        style: GoogleFonts.inter(
          fontSize: 16.sp,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

  Widget _infoRow(String label, String value) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 4.h),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 110.w,
            child: Text(
              "$label:",
              style: GoogleFonts.inter(
                fontSize: 14.sp,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          Expanded(
            child: Text(
              value,
              style: GoogleFonts.inter(fontSize: 14.sp),
            ),
          ),
        ],
      ),
    );
  }
}
