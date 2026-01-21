import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:messmeals_deliverypaartner/LoginScreen/Service/LoginController.dart';
import 'package:messmeals_deliverypaartner/ProfileScreen/Model/ProfileModel.dart';
import 'package:messmeals_deliverypaartner/main.dart';


class ProfileController extends GetxController {
  final isLoading = false.obs;
  final profile = Rxn<Profile>();
  final mess = Rxn<Mess>();
  final isTogglingStatus = false.obs;

  final AuthenticationController authController =
      Get.find<AuthenticationController>();

  // ---------------- FETCH PROFILE ----------------
  Future<void> fetchProfile() async {
    try {
      isLoading.value = true;

      if (accessToken == null || accessToken!.isEmpty) {
        authController.handleUnauthorized();
        return;
      }

      final response = await http.get(
        Uri.parse("$baseUrl/delivery-agent/get/profile"),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $accessToken',
        },
      );

      final data = _safeJsonDecode(response.body);

      if (response.statusCode == 200 && data != null) {
        profile.value = Profile.fromJson(data);
        mess.value = profile.value?.mess;
      }
      // 🔴 AUTO LOGOUT HERE
      else if (response.statusCode == 401) {
        authController.handleUnauthorized();
      } else {
        _showError(data?['message'] ?? "Failed to fetch profile");
      }
    } catch (e) {
      debugPrint("❌ FETCH PROFILE ERROR: $e");
      _showError("Something went wrong");
    } finally {
      isLoading.value = false;
    }
  }

  // ---------------- TOGGLE ONLINE / OFFLINE ----------------
  Future<void> updateAgentStatus(bool online) async {
    if (profile.value == null) return;

    try {
      final response = await http.patch(
        Uri.parse(
          "$baseUrl/delivery-agent/toggle/${online ? 'on' : 'off'}",
        ),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $accessToken',
        },
      );

      if (response.statusCode == 200) {
        profile.value = profile.value!.copyWith(isonline: online);
      }
      // 🔴 AUTO LOGOUT HERE
      else if (response.statusCode == 401) {
        authController.handleUnauthorized();
      } else {
        Get.snackbar("Error", "Failed to update online status");
      }
    } catch (e) {
      Get.snackbar("Error", "Something went wrong");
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
    Get.snackbar(
      "Error",
      message,
      backgroundColor: Colors.red,
      colorText: Colors.white,
    );
  }
}
