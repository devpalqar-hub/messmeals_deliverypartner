import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:messmeals_deliverypaartner/DelievryScreen/Model/DeliveryModel.dart';
import 'package:messmeals_deliverypaartner/DelievryScreen/Model/DeliveryDetailModel.dart';
import 'package:messmeals_deliverypaartner/main.dart';
import 'package:intl/intl.dart';

class DeliveryController extends GetxController {
  final isLoading = false.obs;
  final deliveries = <Delivery>[].obs;
  final deliveryDetail = Rxn<DeliveryDetailModel>();
  final isUpdatingStatus = false.obs;
  final user = Rxn<User>();
  final profile = Rxn<Profile>();
  final filters = Rxn<Filters>();

  // ---------------- FETCH DELIVERIES ----------------
  /// Fetch deliveries with optional status and optional date.
  /// If date is null, it fetches current date deliveries.
  Future<void> fetchDeliveries({String? status, DateTime? date}) async {
    try {
      isLoading.value = true;

      if (accessToken == null || accessToken!.isEmpty) {
        _showError("User not authenticated. Please login again.");
        return;
      }

      // Use current date if none provided
      final effectiveDate = date ?? DateTime.now();
      final formattedDate = DateFormat('yyyy-MM-dd').format(effectiveDate);

      // Build URL dynamically
      final queryParams = <String>[];
      if (status != null && status.isNotEmpty) queryParams.add("status=$status");
      queryParams.add("date=$formattedDate"); // always pass a date

      final url =
          "$baseUrl/delivery-agent/my/deliveries?${queryParams.join("&")}";

      debugPrint("📤 FETCH DELIVERIES URL: $url");

      final response = await http.get(
        Uri.parse(url),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $accessToken',
        },
      );

      debugPrint("📥 STATUS: ${response.statusCode}");
      debugPrint("📥 RESPONSE: ${response.body}");

      final data = _safeJsonDecode(response.body);

      if (response.statusCode == 200 && data != null) {
        final deliveryResponse = DeliveryResponse.fromJson(data);

        deliveries.value = deliveryResponse.deliveries;
        user.value = deliveryResponse.user;
        profile.value = deliveryResponse.profile;
        filters.value = deliveryResponse.filters;
      } else if (response.statusCode == 401) {
        _showError("Session expired. Please login again.");
      } else {
        _showError(data?['message'] ?? "Failed to fetch deliveries");
      }
    } catch (e) {
      debugPrint("❌ FETCH DELIVERY ERROR: $e");
      _showError("Something went wrong");
    } finally {
      isLoading.value = false;
    }
  }

  // ---------------- FETCH SINGLE DELIVERY BY ID ----------------
  final isDetailLoading = false.obs;

  Future<void> fetchDeliveryDetail(String deliveryId) async {
    try {
      isDetailLoading.value = true;

      if (accessToken == null || accessToken!.isEmpty) {
        _showError("User not authenticated. Please login again.");
        return;
      }

      final url = "$baseUrl/delivery-agent/my/deliveries/$deliveryId";
      debugPrint("📤 FETCH DELIVERY DETAIL URL: $url");

      final response = await http.get(
        Uri.parse(url),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $accessToken',
        },
      );

      debugPrint("📥 STATUS: ${response.statusCode}");
      debugPrint("📥 RESPONSE: ${response.body}");

      final data = _safeJsonDecode(response.body);

      if (response.statusCode == 200 && data != null && data['delivery'] != null) {
        deliveryDetail.value = DeliveryDetailModel.fromJson(data['delivery']);
      } else if (response.statusCode == 401) {
        _showError("Session expired. Please login again.");
      } else {
        _showError(data?['message'] ?? "Failed to fetch delivery detail");
      }
    } catch (e) {
      debugPrint("❌ FETCH DELIVERY DETAIL ERROR: $e");
      _showError("Something went wrong");
    } finally {
      isDetailLoading.value = false;
    }
  }

  // ---------------- UPDATE DELIVERY STATUS ----------------
  Future<void> updateDeliveryStatus({
    required String deliveryId,
    required String status, // PENDING | PROGRESS | DELIVERED
  }) async {
    try {
      isUpdatingStatus.value = true;

      if (accessToken == null || accessToken!.isEmpty) {
        _showError("User not authenticated. Please login again.");
        return;
      }

      final url = "$baseUrl/delivery-agent/update/status";
      debugPrint("📤 UPDATE DELIVERY STATUS URL: $url");

      final body = jsonEncode({
        "deliveryId": deliveryId,
        "status": status,
      });

      final response = await http.put(
        Uri.parse(url),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $accessToken',
        },
        body: body,
      );

      debugPrint("📥 STATUS: ${response.statusCode}");
      debugPrint("📥 RESPONSE: ${response.body}");

      final data = _safeJsonDecode(response.body);

      if (response.statusCode == 200) {
        Get.snackbar(
          "Success",
          "Delivery status updated to $status",
          backgroundColor: Colors.green,
          colorText: Colors.white,
        );

        // Optionally refresh detail after status update
        await fetchDeliveryDetail(deliveryId);
      } else if (response.statusCode == 401) {
        _showError("Session expired. Please login again.");
      } else {
        _showError(data?['message'] ?? "Failed to update status");
      }
    } catch (e) {
      debugPrint("❌ UPDATE DELIVERY STATUS ERROR: $e");
      _showError("Something went wrong");
    } finally {
      isUpdatingStatus.value = false;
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
}
