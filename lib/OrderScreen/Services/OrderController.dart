import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;

import 'package:messmeals_deliverypaartner/OrderScreen/Models/OrderModel.dart';
import 'package:messmeals_deliverypaartner/main.dart'; // import the model

class ActiveOrderController extends GetxController {
  final isLoading = false.obs;
  final agent = Rxn<Agent>();
  final activeOrders = <ActiveOrder>[].obs;


  // ---------------- FETCH ACTIVE ORDERS ----------------
  Future<void> fetchActiveOrders() async {
    try {
      isLoading.value = true;

      final url = Uri.parse("$baseUrl/delivery-agent/active/orders");
      debugPrint("📤 FETCH ACTIVE ORDERS URL: $url");

      final response = await http.get(
        url,
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $accessToken',
        },
      );

      debugPrint("📥 STATUS: ${response.statusCode}");
      debugPrint("📥 RESPONSE: ${response.body}");

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);

        agent.value = Agent.fromJson(data['agent']);
        activeOrders.value = (data['activeOrders'] as List<dynamic>)
            .map((e) => ActiveOrder.fromJson(e))
            .toList();
      } else if (response.statusCode == 401) {
        _showError("Session expired. Please login again.");
      } else {
        final data = jsonDecode(response.body);
        _showError(data['message'] ?? "Failed to fetch active orders");
      }
    } catch (e) {
      debugPrint("❌ FETCH ACTIVE ORDERS ERROR: $e");
      _showError("Something went wrong while fetching orders");
    } finally {
      isLoading.value = false;
    }
  }

  // ---------------- HELPER: ERROR SNACKBAR ----------------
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
