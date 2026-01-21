import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:get/get.dart';
import 'package:messmeals_deliverypaartner/DashBoard/DashboardScreen.dart';
import 'package:messmeals_deliverypaartner/LoginScreen/Service/LoginController.dart';


class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final AuthenticationController authController = Get.find<AuthenticationController>();

  final TextEditingController phoneController = TextEditingController();
  final TextEditingController otpController = TextEditingController();

  bool isOtpSent = false;

  @override
  void dispose() {
    phoneController.dispose();
    otpController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      resizeToAvoidBottomInset: true,
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: EdgeInsets.symmetric(vertical: 20.h, horizontal: 16.w),
            child: Container(
              width: 340.w,
              padding: EdgeInsets.all(24.w),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16.r),
                border: Border.all(color: Colors.grey.shade200),
                boxShadow: [
                  BoxShadow(
                    color: Colors.grey.withOpacity(0.15),
                    blurRadius: 10.r,
                    spreadRadius: 2,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  // LOGO
                  Container(
                    height: 55.h,
                    width: 55.w,
                    decoration: BoxDecoration(
                      color: const Color(0xFF0073CF),
                      borderRadius: BorderRadius.circular(12.r),
                    ),
                    child: const Icon(Icons.restaurant, color: Colors.white),
                  ),

                  SizedBox(height: 16.h),

                  // TITLE
                  Text(
                    "SuperMeals Partner",
                    style: GoogleFonts.inter(
                      fontSize: 24.sp,
                      fontWeight: FontWeight.w600,
                      color: Colors.black,
                    ),
                  ),
                  SizedBox(height: 6.h),

                  Text(
                    isOtpSent
                        ? "Verify your phone number"
                        : "Sign in to manage your deliveries",
                    style: GoogleFonts.inter(
                      fontSize: 15.sp,
                      color: const Color(0xff717182),
                    ),
                  ),

                  SizedBox(height: 32.h),

                  // PHONE / OTP FIELD
                  TextField(
                    controller: isOtpSent ? otpController : phoneController,
                    keyboardType:
                        isOtpSent ? TextInputType.number : TextInputType.phone,
                    decoration: InputDecoration(
                      hintText: isOtpSent ? "Enter OTP" : "Phone Number",
                      filled: true,
                      fillColor: Colors.grey.shade100,
                      contentPadding:
                          EdgeInsets.symmetric(horizontal: 16.w, vertical: 14.h),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10.r),
                        borderSide: BorderSide.none,
                      ),
                    ),
                  ),

                  SizedBox(height: 32.h),

                  // BUTTON
                  Obx(() => ElevatedButton(
                        onPressed: authController.isLoading.value
                            ? null
                            : () async {
                                if (!isOtpSent) {
                                  // SEND OTP
                                  await authController
                                      .sendOtp(phoneController.text.trim());
                                  if (authController.sessionId.value.isNotEmpty) {
                                    setState(() {
                                      isOtpSent = true;
                                    });
                                  }
                                } else {
                                  // VERIFY OTP
                                  await authController
                                      .verifyOtp(otpController.text.trim());
                                  if (authController.isLoggedIn.value) {
                                    // Navigate to Dashboard
                                    Get.offAll(() => const DashboardScreen());
                                  }
                                }
                              },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF0474B9),
                          minimumSize: Size(double.infinity, 50.h),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10.r),
                          ),
                        ),
                        child: authController.isLoading.value
                            ? const CircularProgressIndicator(
                                color: Colors.white)
                            : Text(
                                isOtpSent ? "Verify" : "Send OTP",
                                style: GoogleFonts.poppins(
                                  fontSize: 16.sp,
                                  fontWeight: FontWeight.w500,
                                  color: Colors.white,
                                ),
                              ),
                      )),

                  SizedBox(height: 18.h),

                  // CHANGE NUMBER BUTTON
                  if (isOtpSent)
                    TextButton(
                      onPressed: () {
                        setState(() {
                          isOtpSent = false;
                          otpController.clear();
                        });
                      },
                      child: Text(
                        "Change Phone Number",
                        style: GoogleFonts.inter(
                          fontSize: 14.sp,
                          color: Colors.black,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
