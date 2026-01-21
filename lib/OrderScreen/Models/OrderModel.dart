import 'dart:convert';

class ActiveOrdersResponse {
  final String message;
  final Agent agent;
  final List<ActiveOrder> activeOrders;

  ActiveOrdersResponse({
    required this.message,
    required this.agent,
    required this.activeOrders,
  });

  factory ActiveOrdersResponse.fromJson(Map<String, dynamic> json) {
    return ActiveOrdersResponse(
      message: json['message'] ?? '',
      agent: Agent.fromJson(json['agent']),
      activeOrders: (json['activeOrders'] as List<dynamic>? ?? [])
          .map((e) => ActiveOrder.fromJson(e))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'message': message,
      'agent': agent.toJson(),
      'activeOrders': activeOrders.map((e) => e.toJson()).toList(),
    };
  }
}

class Agent {
  final String userId;
  final String name;
  final String email;
  final String phone;
  final String profileId;

  Agent({
    required this.userId,
    required this.name,
    required this.email,
    required this.phone,
    required this.profileId,
  });

  factory Agent.fromJson(Map<String, dynamic> json) {
    return Agent(
      userId: json['userId'] ?? '',
      name: json['name'] ?? '',
      email: json['email'] ?? '',
      phone: json['phone'] ?? '',
      profileId: json['profileId'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'userId': userId,
      'name': name,
      'email': email,
      'phone': phone,
      'profileId': profileId,
    };
  }
}

class ActiveOrder {
  final String subscriptionId;
  final DateTime? startDate;
  final DateTime? endDate;
  final String scheduleType;
  final List<String>? selectedDays;
  final String totalPrice;
  final String? address;
  final Customer customer;
  final Plan plan;
  final Mess mess;

  ActiveOrder({
    required this.subscriptionId,
    required this.startDate,
    required this.endDate,
    required this.scheduleType,
    required this.selectedDays,
    required this.totalPrice,
    required this.address,
    required this.customer,
    required this.plan,
    required this.mess,
  });

  factory ActiveOrder.fromJson(Map<String, dynamic> json) {
    return ActiveOrder(
      subscriptionId: json['subscriptionId'] ?? '',
      startDate: json['startDate'] != null ? DateTime.parse(json['startDate']) : null,
      endDate: json['endDate'] != null ? DateTime.parse(json['endDate']) : null,
      scheduleType: json['scheduleType'] ?? '',
      selectedDays: json['selectedDays'] != null
          ? List<String>.from(json['selectedDays'])
          : null,
      totalPrice: json['totalPrice'] ?? '',
      address: json['address'],
      customer: Customer.fromJson(json['customer']),
      plan: Plan.fromJson(json['plan']),
      mess: Mess.fromJson(json['mess']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'subscriptionId': subscriptionId,
      'startDate': startDate?.toIso8601String(),
      'endDate': endDate?.toIso8601String(),
      'scheduleType': scheduleType,
      'selectedDays': selectedDays,
      'totalPrice': totalPrice,
      'address': address,
      'customer': customer.toJson(),
      'plan': plan.toJson(),
      'mess': mess.toJson(),
    };
  }
}

class Customer {
  final String customerId;
  final String name;
  final String phone;
  final String email;

  Customer({
    required this.customerId,
    required this.name,
    required this.phone,
    required this.email,
  });

  factory Customer.fromJson(Map<String, dynamic> json) {
    return Customer(
      customerId: json['customerId'] ?? '',
      name: json['name'] ?? '',
      phone: json['phone'] ?? '',
      email: json['email'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'customerId': customerId,
      'name': name,
      'phone': phone,
      'email': email,
    };
  }
}

class Plan {
  final String planId;
  final String name;
  final String price;
  final List<String> images;

  Plan({
    required this.planId,
    required this.name,
    required this.price,
    required this.images,
  });

  factory Plan.fromJson(Map<String, dynamic> json) {
    return Plan(
      planId: json['planId'] ?? '',
      name: json['name'] ?? '',
      price: json['price'] ?? '',
      images: (json['images'] as List<dynamic>? ?? []).map((e) => e.toString()).toList(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'planId': planId,
      'name': name,
      'price': price,
      'images': images,
    };
  }
}

class Mess {
  final String messId;
  final String name;
  final String? address;
  final bool isActive;

  Mess({
    required this.messId,
    required this.name,
    required this.address,
    required this.isActive,
  });

  factory Mess.fromJson(Map<String, dynamic> json) {
    return Mess(
      messId: json['messId'] ?? '',
      name: json['name'] ?? '',
      address: json['address'],
      isActive: json['is_active'] ?? false,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'messId': messId,
      'name': name,
      'address': address,
      'is_active': isActive,
    };
  }
}
