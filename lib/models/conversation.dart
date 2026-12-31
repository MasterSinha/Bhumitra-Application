import 'user_profile.dart';

class Conversation {
  final String id;
  final String expertId;
  final String expertName;
  final String expertTitle;
  final String? expertAvatar;
  final String farmerId;
  final String farmerName;
  final String farmerCrop;
  final String farmerLocation;
  final String? farmerAvatar;
  final String lastMessage;
  final DateTime lastMessageTime;
  final int unreadCountForExpert;
  final int unreadCountForFarmer;
  final bool isExpertOnline;
  final bool isFarmerOnline;

  const Conversation({
    required this.id,
    required this.expertId,
    required this.expertName,
    required this.expertTitle,
    this.expertAvatar,
    required this.farmerId,
    required this.farmerName,
    required this.farmerCrop,
    required this.farmerLocation,
    this.farmerAvatar,
    required this.lastMessage,
    required this.lastMessageTime,
    this.unreadCountForExpert = 0,
    this.unreadCountForFarmer = 0,
    this.isExpertOnline = true,
    this.isFarmerOnline = true,
  });

  String getOtherParticipantName(UserRole currentRole) {
    return currentRole == UserRole.expert ? farmerName : expertName;
  }

  String getOtherParticipantSubtitle(UserRole currentRole) {
    return currentRole == UserRole.expert
        ? '$farmerCrop • $farmerLocation'
        : expertTitle;
  }

  bool isOtherParticipantOnline(UserRole currentRole) {
    return currentRole == UserRole.expert ? isFarmerOnline : isExpertOnline;
  }

  int getUnreadCount(UserRole currentRole) {
    return currentRole == UserRole.expert
        ? unreadCountForExpert
        : unreadCountForFarmer;
  }

  factory Conversation.fromJson(Map<String, dynamic> json) {
    DateTime time;
    try {
      time = DateTime.parse(json['last_message_time']?.toString() ?? DateTime.now().toIso8601String());
    } catch (_) {
      time = DateTime.now();
    }

    return Conversation(
      id: json['id']?.toString() ?? '',
      expertId: json['expert_id']?.toString() ?? json['expert']?['id']?.toString() ?? '',
      expertName: json['expert_name']?.toString() ?? json['expert']?['name']?.toString() ?? 'Dr. Expert',
      expertTitle: json['expert_title']?.toString() ?? json['expert']?['title_or_crop']?.toString() ?? json['expert']?['title']?.toString() ?? 'Senior Agronomist',
      expertAvatar: json['expert_avatar']?.toString() ?? json['expert']?['avatar_url']?.toString(),
      farmerId: json['farmer_id']?.toString() ?? json['farmer']?['id']?.toString() ?? '',
      farmerName: json['farmer_name']?.toString() ?? json['farmer']?['name']?.toString() ?? 'Farmer',
      farmerCrop: json['farmer_crop']?.toString() ?? json['farmer']?['title_or_crop']?.toString() ?? 'Field Crops',
      farmerLocation: json['farmer_location']?.toString() ?? json['farmer']?['location']?.toString() ?? 'Farm Field',
      farmerAvatar: json['farmer_avatar']?.toString() ?? json['farmer']?['avatar_url']?.toString(),
      lastMessage: json['last_message']?.toString() ?? 'Connected! Feel free to ask your crop questions.',
      lastMessageTime: time,
      unreadCountForExpert: (json['unread_count_for_expert'] is num)
          ? (json['unread_count_for_expert'] as num).toInt()
          : ((json['unread_by_expert'] is num) ? (json['unread_by_expert'] as num).toInt() : 0),
      unreadCountForFarmer: (json['unread_count_for_farmer'] is num)
          ? (json['unread_count_for_farmer'] as num).toInt()
          : ((json['unread_by_farmer'] is num) ? (json['unread_by_farmer'] as num).toInt() : 0),
      isExpertOnline: json['is_expert_online'] ?? true,
      isFarmerOnline: json['is_farmer_online'] ?? true,
    );
  }

  Conversation copyWith({
    String? id,
    String? expertId,
    String? expertName,
    String? expertTitle,
    String? expertAvatar,
    String? farmerId,
    String? farmerName,
    String? farmerCrop,
    String? farmerLocation,
    String? farmerAvatar,
    String? lastMessage,
    DateTime? lastMessageTime,
    int? unreadCountForExpert,
    int? unreadCountForFarmer,
    bool? isExpertOnline,
    bool? isFarmerOnline,
  }) {
    return Conversation(
      id: id ?? this.id,
      expertId: expertId ?? this.expertId,
      expertName: expertName ?? this.expertName,
      expertTitle: expertTitle ?? this.expertTitle,
      expertAvatar: expertAvatar ?? this.expertAvatar,
      farmerId: farmerId ?? this.farmerId,
      farmerName: farmerName ?? this.farmerName,
      farmerCrop: farmerCrop ?? this.farmerCrop,
      farmerLocation: farmerLocation ?? this.farmerLocation,
      farmerAvatar: farmerAvatar ?? this.farmerAvatar,
      lastMessage: lastMessage ?? this.lastMessage,
      lastMessageTime: lastMessageTime ?? this.lastMessageTime,
      unreadCountForExpert: unreadCountForExpert ?? this.unreadCountForExpert,
      unreadCountForFarmer: unreadCountForFarmer ?? this.unreadCountForFarmer,
      isExpertOnline: isExpertOnline ?? this.isExpertOnline,
      isFarmerOnline: isFarmerOnline ?? this.isFarmerOnline,
    );
  }
}
