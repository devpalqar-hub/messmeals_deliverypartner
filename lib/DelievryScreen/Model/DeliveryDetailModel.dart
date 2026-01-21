import 'package:flutter/foundation.dart';

class DeliveryDetailModel {
  final String id;
  final DateTime date;
  final String status;
  final String? action;
  final Mess? mess;
  final Plan? plan;
  final Customer? customer;

  DeliveryDetailModel({
    required this.id,
    required this.date,
    required this.status,
    this.action,
    this.mess,
    this.plan,
    this.customer,
  });

  factory DeliveryDetailModel.fromJson(Map<String, dynamic> json) {
    return DeliveryDetailModel(
      id: json['id'] as String,
      date: DateTime.parse(json['date'] as String),
      status: json['status'] as String,
      action: json['action'] as String?,
      mess: json['mess'] != null ? Mess.fromJson(json['mess']) : null,
      plan: json['plan'] != null ? Plan.fromJson(json['plan']) : null,
      customer: json['customer'] != null ? Customer.fromJson(json['customer']) : null,
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'date': date.toIso8601String(),
        'status': status,
        'action': action,
        'mess': mess?.toJson(),
        'plan': plan?.toJson(),
        'customer': customer?.toJson(),
      };
}

// ---------------- Mess Model ----------------
class Mess {
  final String id;
  final String name;
  final String? address;
  final bool isActive;

  Mess({
    required this.id,
    required this.name,
    this.address,
    required this.isActive,
  });

  factory Mess.fromJson(Map<String, dynamic> json) {
    return Mess(
      id: json['id'] as String,
      name: json['name'] as String,
      address: json['address'] as String?,
      isActive: json['is_active'] as bool,
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
        'address': address,
        'is_active': isActive,
      };
}

// ---------------- Plan Model ----------------
class Plan {
  final String id;
  final String name;
  final String price;
  final List<String> images;

  Plan({
    required this.id,
    required this.name,
    required this.price,
    required this.images,
  });

  factory Plan.fromJson(Map<String, dynamic> json) {
    return Plan(
      id: json['id'] as String,
      name: json['name'] as String,
      price: json['price'] as String,
      images: json['images'] != null
          ? List<String>.from(json['images'])
          : [],
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
        'price': price,
        'images': images,
      };
}

// ---------------- Customer Model ----------------
class Customer {
  final String id;
  final String? address;
  final String? currentLocation;
  final String? latitudeLongitude;
  final String name;
  final String? phone;

  Customer({
    required this.id,
    this.address,
    this.currentLocation,
    this.latitudeLongitude,
    required this.name,
    this.phone,
  });

  factory Customer.fromJson(Map<String, dynamic> json) {
    return Customer(
      id: json['id'] as String,
      address: json['address'] as String?,
      currentLocation: json['current_location'] as String?,
      latitudeLongitude: json['latitude_logitude'] as String?,
      name: json['name'] as String,
      phone: json['phone'] as String?,
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'address': address,
        'current_location': currentLocation,
        'latitude_logitude': latitudeLongitude,
        'name': name,
        'phone': phone,
      };
}
