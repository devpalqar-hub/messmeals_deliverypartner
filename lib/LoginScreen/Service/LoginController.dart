import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import 'package:messmeals_deliverypaartner/main.dart';
import 'package:messmeals_deliverypaartner/LoginScreen/LoginScreen.dart';

class AuthenticationController extends GetxController {
  // ---------------- OBSERVABLES ----------------
  final isLoading = false.obs;
  final isLoggedIn = false.obs;
  final phone = "".obs;
  final sessionId = "".obs;
  final token = "".obs;

  // ---------------- SEND OTP ----------------
  Future<void> sendOtp(String phoneNumber) async {
    if (phoneNumber.trim().isEmpty) {
      _showError("Please enter your phone number");
      return;
    }

    try {
      isLoading.value = true;

      final response = await http.post(
        Uri.parse('$baseUrl/auth/send-login-otp'),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({'phone': phoneNumber}),
      );

      final data = _safeJsonDecode(response.body);

      if (response.statusCode == 201 && data != null) {
        sessionId.value = data['sessionId']?.toString() ?? "";
        phone.value = phoneNumber;

        if (sessionId.value.isEmpty) {
          _showError("Session ID missing from API response");
          return;
        }

        _showSuccess(data['message'] ?? "OTP sent successfully");
      } else {
        _showError(data?['message'] ?? "OTP request failed");
      }
    } catch (e) {
      debugPrint("❌ SEND OTP ERROR: $e");
      _showError("Network error. Please try again.");
    } finally {
      isLoading.value = false;
    }
  }

  // ---------------- VERIFY OTP ----------------
  Future<void> verifyOtp(String otp) async {
    if (otp.trim().isEmpty) {
      _showError("Please enter OTP");
      return;
    }

    if (sessionId.value.isEmpty || phone.value.isEmpty) {
      _showError("Session expired. Please resend OTP.");
      return;
    }

    try {
      isLoading.value = true;

      final response = await http.post(
        Uri.parse('$baseUrl/auth/verify-otp'),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({
          "phone": phone.value,
          "sessionId": sessionId.value,
          "otp": otp,
        }),
      );

      final data = _safeJsonDecode(response.body);

      if ((response.statusCode == 200 || response.statusCode == 201) &&
          data != null) {
        final receivedToken = data['accessToken'];

        if (receivedToken == null || receivedToken.toString().isEmpty) {
          _showError("Token missing from API response. Cannot login.");
          return;
        }

        token.value = receivedToken.toString();
        accessToken = token.value;
        isLoggedIn.value = true;

        final prefs = await SharedPreferences.getInstance();
        await prefs.setBool('isLoggedIn', true);
        await prefs.setString('phone', phone.value);
        await prefs.setString('token', token.value);

        _showSuccess("Login successful");
      } else {
        _showError(data?['message'] ?? "OTP verification failed");
      }
    } catch (e) {
      debugPrint("❌ VERIFY OTP ERROR: $e");
      _showError("Verification failed. Try again.");
    } finally {
      isLoading.value = false;
    }
  }

  // ---------------- CHECK LOGIN STATUS ----------------
  Future<void> checkLoginStatus() async {
    final prefs = await SharedPreferences.getInstance();

    isLoggedIn.value = prefs.getBool('isLoggedIn') ?? false;
    phone.value = prefs.getString('phone') ?? "";
    token.value = prefs.getString('token') ?? "";

    accessToken = token.value.isNotEmpty ? token.value : null;
    debugPrint("🔑 RESTORED TOKEN: $accessToken");
  }

  // ---------------- AUTO LOGOUT HANDLER ----------------
  Future<void> handleUnauthorized() async {
    debugPrint("🚪 Unauthorized → Auto logout");

    final prefs = await SharedPreferences.getInstance();
    await prefs.clear();

    isLoggedIn.value = false;
    phone.value = "";
    token.value = "";
    sessionId.value = "";
    accessToken = null;

    Get.offAll(() => const LoginScreen());
  }

  // ---------------- MANUAL LOGOUT ----------------
  Future<void> logout() async {
    await handleUnauthorized();
  }
// ---------------- MANUAL LOGOUT WITH CONFIRMATION ----------------
Future<void> logoutWithConfirmation() async {
  bool confirm = false;

  // Show a confirmation dialog
  await Get.defaultDialog(
    title: "Logout",
    middleText: "Are you sure you want to logout?",
    textCancel: "Cancel",
    textConfirm: "Logout",
    confirmTextColor: Colors.white,
    onConfirm: () {
      confirm = true;
      Get.back();
    },
    onCancel: () {
      confirm = false;
    },
  );

  if (confirm) {
    await logout();
  }
}

  // ---------------- HELPERS ----------------
  Map<String, dynamic>? _safeJsonDecode(String body) {
    if (body.isEmpty) return null;
    try {
      return jsonDecode(body) as Map<String, dynamic>;
    } catch (_) {
      return null;
    }
  }

  void _showError(String message) {
    Future.microtask(() {
      Get.snackbar(
        "Error",
        message,
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
    });
  }

  void _showSuccess(String message) {
    Future.microtask(() {
      Get.snackbar(
        "Success",
        message,
        backgroundColor: Colors.green,
        colorText: Colors.white,
      );
    });
  }
}
