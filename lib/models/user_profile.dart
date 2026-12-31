enum UserRole {
  farmer,
  expert,
  admin,
}

class UserProfile {
  final String id;
  final String name;
  final UserRole role;
  final String phone;
  final String titleOrCrop;
  final String location;
  final String farmSize;
  final String? bio;
  final String? connectionCode;
  final bool isOnline;
  final double rating;
  final String experience;
  final int connectedCount;
  final int totalConsultations;

  // Field metrics & backend attributes
  final String farmName;
  final String soilMoisture;
  final String phLevel;
  final String nitrogenStatus;
  final List<String> recentReports;

  const UserProfile({
    required this.id,
    required this.name,
    required this.role,
    required this.phone,
    required this.titleOrCrop,
    required this.location,
    this.farmSize = '12.5 Acres',
    this.bio,
    this.connectionCode,
    this.isOnline = true,
    this.rating = 4.9,
    this.experience = '10+ years',
    this.connectedCount = 1,
    this.totalConsultations = 42,
    this.farmName = 'Kalyanpur Farm',
    this.soilMoisture = '42%',
    this.phLevel = '6.8',
    this.nitrogenStatus = 'Low - Alert',
    this.recentReports = const ['Soil Analysis - Sector B-12', 'Crop Health Check'],
  });

  bool get isFarmer => role == UserRole.farmer;
  bool get isExpert => role == UserRole.expert;
  bool get isAdmin => role == UserRole.admin;

  factory UserProfile.defaultFarmer() {
    return const UserProfile(
      id: 'farmer_raj_101',
      name: 'Raj',
      role: UserRole.farmer,
      phone: '+91 98765 43210',
      titleOrCrop: 'Primary Crop: Wheat (HD-2967)',
      location: 'Kalyanpur, Plot B (Sector 12)',
      farmSize: '15.0 Acres',
      bio: 'Cultivating HD-2967 High Yield Wheat. Utilizing precision drip irrigation and soil moisture telemetry.',
      farmName: 'Kalyanpur Farm',
      soilMoisture: '42%',
      phLevel: '6.8',
      nitrogenStatus: 'Low - Alert',
      recentReports: ['Soil Analysis - Sector B-12', 'Crop Health Check'],
    );
  }

  factory UserProfile.defaultExpert() {
    return const UserProfile(
      id: 'expert_amit',
      name: 'Dr. Amit Verma',
      role: UserRole.expert,
      phone: '+91 98765 43210',
      titleOrCrop: 'Senior Agronomist (Cereals & Soil)',
      location: 'ICAR Research Complex, North Zone',
      connectionCode: 'BHUMI-AMIT-9921',
      isOnline: true,
      rating: 4.9,
      experience: '12+ years',
      connectedCount: 3,
      totalConsultations: 42,
    );
  }

  UserProfile copyWith({
    String? id,
    String? name,
    UserRole? role,
    String? phone,
    String? titleOrCrop,
    String? location,
    String? farmSize,
    String? bio,
    String? connectionCode,
    bool? isOnline,
    double? rating,
    String? experience,
    int? connectedCount,
    int? totalConsultations,
    String? farmName,
    String? soilMoisture,
    String? phLevel,
    String? nitrogenStatus,
    List<String>? recentReports,
  }) {
    return UserProfile(
      id: id ?? this.id,
      name: name ?? this.name,
      role: role ?? this.role,
      phone: phone ?? this.phone,
      titleOrCrop: titleOrCrop ?? this.titleOrCrop,
      location: location ?? this.location,
      farmSize: farmSize ?? this.farmSize,
      bio: bio ?? this.bio,
      connectionCode: connectionCode ?? this.connectionCode,
      isOnline: isOnline ?? this.isOnline,
      rating: rating ?? this.rating,
      experience: experience ?? this.experience,
      connectedCount: connectedCount ?? this.connectedCount,
      totalConsultations: totalConsultations ?? this.totalConsultations,
      farmName: farmName ?? this.farmName,
      soilMoisture: soilMoisture ?? this.soilMoisture,
      phLevel: phLevel ?? this.phLevel,
      nitrogenStatus: nitrogenStatus ?? this.nitrogenStatus,
      recentReports: recentReports ?? this.recentReports,
    );
  }

  factory UserProfile.fromJson(Map<String, dynamic> json) {
    UserRole parsedRole = UserRole.farmer;
    final rStr = (json['role'] ?? '').toString().toLowerCase();
    if (rStr.contains('expert')) {
      parsedRole = UserRole.expert;
    } else if (rStr.contains('admin')) {
      parsedRole = UserRole.admin;
    }

    return UserProfile(
      id: json['id'] ?? 'usr_demo',
      name: json['name'] ?? 'Raj',
      role: parsedRole,
      phone: json['phone_number'] ?? json['phone'] ?? '+91 00000 00000',
      titleOrCrop: json['title_or_crop'] ?? json['title'] ?? 'Primary Crop: Wheat',
      location: json['location'] ?? 'Kalyanpur, Plot B',
      farmSize: json['farm_size'] ?? '12.5 Acres',
      bio: json['bio'],
      connectionCode: json['connection_code'],
      isOnline: json['is_online'] ?? true,
      rating: (json['rating'] as num?)?.toDouble() ?? 4.9,
      experience: json['experience'] ?? '10+ years',
      connectedCount: (json['connected_count'] as num?)?.toInt() ?? 1,
      totalConsultations: (json['total_consultations'] as num?)?.toInt() ?? 42,
      farmName: json['farm_name'] ?? 'Kalyanpur Farm',
      soilMoisture: json['soil_moisture'] ?? '42%',
      phLevel: json['ph_level'] ?? '6.8',
      nitrogenStatus: json['nitrogen_status'] ?? 'Low - Alert',
      recentReports: (json['recent_reports'] as List<dynamic>?)
              ?.map((e) => e.toString())
              .toList() ??
          const ['Soil Analysis - Sector B-12'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'role': role.name,
      'phone_number': phone,
      'title_or_crop': titleOrCrop,
      'location': location,
      'farm_size': farmSize,
      'bio': bio,
      'connection_code': connectionCode,
      'is_online': isOnline,
      'rating': rating,
      'experience': experience,
      'connected_count': connectedCount,
      'total_consultations': totalConsultations,
      'farm_name': farmName,
      'soil_moisture': soilMoisture,
      'ph_level': phLevel,
      'nitrogen_status': nitrogenStatus,
      'recent_reports': recentReports,
    };
  }
}
