import '../../domain/entities/user.dart';

class UserModel extends User {
  const UserModel({
    required super.id,
    required super.email,
    required super.name,
    super.profileImageUrl,
    super.phoneNumber,
    required super.createdAt,
    super.updatedAt,
    required super.stats,
    required super.favoriteRestaurants,
    required super.preferences,
  });

  factory UserModel.fromFirestore(Map<String, dynamic> data, String id) {
    return UserModel(
      id: id,
      email: data['email'] ?? '',
      name: data['name'] ?? '',
      profileImageUrl: data['profileImageUrl'],
      phoneNumber: data['phoneNumber'],
      createdAt: _parseDateTime(data['createdAt']),
      updatedAt: _parseDateTime(data['updatedAt']),
      stats: UserStatsModel.fromMap(data['stats'] ?? {}),
      favoriteRestaurants: List<String>.from(data['favoriteRestaurants'] ?? []),
      preferences: UserPreferencesModel.fromMap(data['preferences'] ?? {}),
    );
  }

  Map<String, dynamic> toFirestore() {
    return {
      'email': email,
      'name': name,
      'profileImageUrl': profileImageUrl,
      'phoneNumber': phoneNumber,
      'createdAt': createdAt.toIso8601String(),
      'updatedAt': updatedAt?.toIso8601String(),
      'stats': (stats as UserStatsModel).toMap(),
      'favoriteRestaurants': favoriteRestaurants,
      'preferences': (preferences as UserPreferencesModel).toMap(),
    };
  }

  @override
  UserModel copyWith({
    String? id,
    String? email,
    String? name,
    String? profileImageUrl,
    String? phoneNumber,
    DateTime? createdAt,
    DateTime? updatedAt,
    UserStats? stats,
    List<String>? favoriteRestaurants,
    UserPreferences? preferences,
  }) {
    return UserModel(
      id: id ?? this.id,
      email: email ?? this.email,
      name: name ?? this.name,
      profileImageUrl: profileImageUrl ?? this.profileImageUrl,
      phoneNumber: phoneNumber ?? this.phoneNumber,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      stats: stats ?? this.stats,
      favoriteRestaurants: favoriteRestaurants ?? this.favoriteRestaurants,
      preferences: preferences ?? this.preferences,
    );
  }

  static DateTime _parseDateTime(dynamic data) {
    if (data == null) return DateTime.now();
    if (data is String) return DateTime.parse(data);
    if (data is DateTime) return data;
    return DateTime.now();
  }
}

class UserStatsModel extends UserStats {
  const UserStatsModel({
    required super.totalReservations,
    required super.currentStreak,
    required super.totalLikes,
    required super.rewardPoints,
    required super.membershipTier,
  });

  factory UserStatsModel.fromMap(Map<String, dynamic> data) {
    return UserStatsModel(
      totalReservations: data['totalReservations'] ?? 0,
      currentStreak: data['currentStreak'] ?? 0,
      totalLikes: data['totalLikes'] ?? 0,
      rewardPoints: data['rewardPoints'] ?? 0,
      membershipTier: data['membershipTier'] ?? 'Bronze',
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'totalReservations': totalReservations,
      'currentStreak': currentStreak,
      'totalLikes': totalLikes,
      'rewardPoints': rewardPoints,
      'membershipTier': membershipTier,
    };
  }

  @override
  UserStatsModel copyWith({
    int? totalReservations,
    int? currentStreak,
    int? totalLikes,
    int? rewardPoints,
    String? membershipTier,
  }) {
    return UserStatsModel(
      totalReservations: totalReservations ?? this.totalReservations,
      currentStreak: currentStreak ?? this.currentStreak,
      totalLikes: totalLikes ?? this.totalLikes,
      rewardPoints: rewardPoints ?? this.rewardPoints,
      membershipTier: membershipTier ?? this.membershipTier,
    );
  }
}

class UserPreferencesModel extends UserPreferences {
  const UserPreferencesModel({
    required super.cuisinePreferences,
    required super.priceRangePreference,
    required super.emailNotifications,
    required super.pushNotifications,
    required super.locationPreference,
  });

  factory UserPreferencesModel.fromMap(Map<String, dynamic> data) {
    return UserPreferencesModel(
      cuisinePreferences: List<String>.from(data['cuisinePreferences'] ?? []),
      priceRangePreference: data['priceRangePreference'] ?? '\$\$',
      emailNotifications: data['emailNotifications'] ?? true,
      pushNotifications: data['pushNotifications'] ?? true,
      locationPreference: data['locationPreference'] ?? '',
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'cuisinePreferences': cuisinePreferences,
      'priceRangePreference': priceRangePreference,
      'emailNotifications': emailNotifications,
      'pushNotifications': pushNotifications,
      'locationPreference': locationPreference,
    };
  }

  @override
  UserPreferencesModel copyWith({
    List<String>? cuisinePreferences,
    String? priceRangePreference,
    bool? emailNotifications,
    bool? pushNotifications,
    String? locationPreference,
  }) {
    return UserPreferencesModel(
      cuisinePreferences: cuisinePreferences ?? this.cuisinePreferences,
      priceRangePreference: priceRangePreference ?? this.priceRangePreference,
      emailNotifications: emailNotifications ?? this.emailNotifications,
      pushNotifications: pushNotifications ?? this.pushNotifications,
      locationPreference: locationPreference ?? this.locationPreference,
    );
  }
}
