class DeliveryResponse {
  final String message;
  final Filters filters;
  final User user;
  final Profile profile;
  final List<Delivery> deliveries;

  DeliveryResponse({
    required this.message,
    required this.filters,
    required this.user,
    required this.profile,
    required this.deliveries,
  });

  factory DeliveryResponse.fromJson(Map<String, dynamic> json) {
    return DeliveryResponse(
      message: json['message'] ?? '',
      filters: Filters.fromJson(json['filters'] ?? {}),
      user: User.fromJson(json['user'] ?? {}),
      profile: Profile.fromJson(json['profile'] ?? {}),
      deliveries: (json['deliveries'] as List? ?? [])
          .map((e) => Delivery.fromJson(e))
          .toList(),
    );
  }
}

class Filters {
  final String? status; // Nullable now
  final String date;

  Filters({
    this.status,
    required this.date,
  });

  factory Filters.fromJson(Map<String, dynamic> json) {
    return Filters(
      status: json['status'], // can be null
      date: json['date'] ?? 'ALL',
    );
  }
}

class User {
  final String userId;
  final String name;
  final String email;
  final String phone;

  User({
    required this.userId,
    required this.name,
    required this.email,
    required this.phone,
  });

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      userId: json['userId'] ?? '',
      name: json['name'] ?? '',
      email: json['email'] ?? '',
      phone: json['phone'] ?? '',
    );
  }
}

class Profile {
  final String profileId;
  final String deliveryRegion;
  final bool isOnline;
  final String? address;

  Profile({
    required this.profileId,
    required this.deliveryRegion,
    required this.isOnline,
    this.address,
  });

  factory Profile.fromJson(Map<String, dynamic> json) {
    return Profile(
      profileId: json['profileId'] ?? '',
      deliveryRegion: json['deliveryRegion'] ?? '',
      isOnline: json['isonline'] ?? false,
      address: json['address'],
    );
  }
}

class Delivery {
  final String deliveryId;
  final String? status; // Nullable now
  final String date;
  final String? action;
  final String messId;
  final Mess mess;
  final String planId;
  final Plan plan;

  Delivery({
    required this.deliveryId,
    this.status, // can be null
    required this.date,
    this.action,
    required this.messId,
    required this.mess,
    required this.planId,
    required this.plan,
  });

  factory Delivery.fromJson(Map<String, dynamic> json) {
    return Delivery(
      deliveryId: json['deliveryId'] ?? '',
      status: json['status'], // can be null
      date: json['date'] ?? '',
      action: json['action'],
      messId: json['messId'] ?? '',
      mess: Mess.fromJson(json['mess'] ?? {}),
      planId: json['planId'] ?? '',
      plan: Plan.fromJson(json['plan'] ?? {}),
    );
  }
}

class Mess {
  final String name;
  final String? address;
  final bool isActive;

  Mess({
    required this.name,
    this.address,
    required this.isActive,
  });

  factory Mess.fromJson(Map<String, dynamic> json) {
    return Mess(
      name: json['name'] ?? '',
      address: json['address'],
      isActive: json['is_active'] ?? false,
    );
  }
}

class Plan {
  final String name;
  final String price;
  final List<String> images;

  Plan({
    required this.name,
    required this.price,
    required this.images,
  });

  factory Plan.fromJson(Map<String, dynamic> json) {
    return Plan(
      name: json['name'] ?? '',
      price: json['price'] ?? '0',
      images: List<String>.from(json['images'] ?? []),
    );
  }
}
