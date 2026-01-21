// profile_model.dart
class Profile {
  final String userId;
  final String name;
  final String phone;
  final String email;
  final bool isActive;
  final String role;
  final String messProfileId;
  final String deliveryRegion;
  final bool isonline;
  final String address;
  final Mess mess;

  Profile({
    required this.userId,
    required this.name,
    required this.phone,
    required this.email,
    required this.isActive,
    required this.role,
    required this.messProfileId,
    required this.deliveryRegion,
    required this.isonline,
    required this.address,
    required this.mess,
  });

  factory Profile.fromJson(Map<String, dynamic> json) {
    return Profile(
      userId: json['userId'] ?? '',
      name: json['name'] ?? '',
      phone: json['phone'] ?? '',
      email: json['email'] ?? '',
      isActive: json['is_active'] ?? false,
      role: json['role'] ?? '',
      messProfileId: json['messProfileId'] ?? '',
      deliveryRegion: json['deliveryRegion'] ?? '',
      isonline: json['isonline'] ?? false,
      address: json['address'] ?? '',
      mess: Mess.fromJson(json['mess'] ?? {}),
    );
  }

  // ✅ REQUIRED FOR TOGGLE ONLINE/OFFLINE
  Profile copyWith({
    String? userId,
    String? name,
    String? phone,
    String? email,
    bool? isActive,
    String? role,
    String? messProfileId,
    String? deliveryRegion,
    bool? isonline,
    String? address,
    Mess? mess,
  }) {
    return Profile(
      userId: userId ?? this.userId,
      name: name ?? this.name,
      phone: phone ?? this.phone,
      email: email ?? this.email,
      isActive: isActive ?? this.isActive,
      role: role ?? this.role,
      messProfileId: messProfileId ?? this.messProfileId,
      deliveryRegion: deliveryRegion ?? this.deliveryRegion,
      isonline: isonline ?? this.isonline,
      address: address ?? this.address,
      mess: mess ?? this.mess,
    );
  }
}

// ---------------- MESS MODEL ----------------
class Mess {
  final String id;
  final String name;
  final String description;
  final String address;
  final String phone;
  final String email;
  final bool isActive;
  final bool isVerified;
  final Map<String, String> openingHours;
  final String location;
  final String createdAt;
  final String updatedAt;

  Mess({
    required this.id,
    required this.name,
    required this.description,
    required this.address,
    required this.phone,
    required this.email,
    required this.isActive,
    required this.isVerified,
    required this.openingHours,
    required this.location,
    required this.createdAt,
    required this.updatedAt,
  });

  factory Mess.fromJson(Map<String, dynamic> json) {
    return Mess(
      id: json['id'] ?? '',
      name: json['name'] ?? '',
      description: json['description'] ?? '',
      address: json['address'] ?? '',
      phone: json['phone'] ?? '',
      email: json['email'] ?? '',
      isActive: json['is_active'] ?? false,
      isVerified: json['is_verified'] ?? false,
      openingHours: Map<String, String>.from(json['openingHours'] ?? {}),
      location: json['location'] ?? '',
      createdAt: json['createdAt'] ?? '',
      updatedAt: json['updatedAt'] ?? '',
    );
  }
}
