import 'package:equatable/equatable.dart';

class User extends Equatable {
  final String id;
  final String email;
  final String name;
  final String? profileImageUrl;
  final String? phoneNumber;
  final DateTime createdAt;
  final DateTime? updatedAt;
  final UserStats stats;
  final List<String> favoriteRestaurants;
  final UserPreferences preferences;

  const User({
    required this.id,
    required this.email,
    required this.name,
    this.profileImageUrl,
    this.phoneNumber,
    required this.createdAt,
    this.updatedAt,
    required this.stats,
    required this.favoriteRestaurants,
    required this.preferences,
  });

  User copyWith({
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
    return User(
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

  @override
  List<Object?> get props => [
    id,
    email,
    name,
    profileImageUrl,
    phoneNumber,
    createdAt,
    updatedAt,
    stats,
    favoriteRestaurants,
    preferences,
  ];
}

class UserStats extends Equatable {
  final int totalReservations;
  final int currentStreak;
  final int totalLikes;
  final int rewardPoints;
  final String membershipTier;

  const UserStats({
    required this.totalReservations,
    required this.currentStreak,
    required this.totalLikes,
    required this.rewardPoints,
    required this.membershipTier,
  });

  UserStats copyWith({
    int? totalReservations,
    int? currentStreak,
    int? totalLikes,
    int? rewardPoints,
    String? membershipTier,
  }) {
    return UserStats(
      totalReservations: totalReservations ?? this.totalReservations,
      currentStreak: currentStreak ?? this.currentStreak,
      totalLikes: totalLikes ?? this.totalLikes,
      rewardPoints: rewardPoints ?? this.rewardPoints,
      membershipTier: membershipTier ?? this.membershipTier,
    );
  }

  @override
  List<Object> get props => [
    totalReservations,
    currentStreak,
    totalLikes,
    rewardPoints,
    membershipTier,
  ];
}

class UserPreferences extends Equatable {
  final List<String> cuisinePreferences;
  final String priceRangePreference;
  final bool emailNotifications;
  final bool pushNotifications;
  final String locationPreference;

  const UserPreferences({
    required this.cuisinePreferences,
    required this.priceRangePreference,
    required this.emailNotifications,
    required this.pushNotifications,
    required this.locationPreference,
  });

  UserPreferences copyWith({
    List<String>? cuisinePreferences,
    String? priceRangePreference,
    bool? emailNotifications,
    bool? pushNotifications,
    String? locationPreference,
  }) {
    return UserPreferences(
      cuisinePreferences: cuisinePreferences ?? this.cuisinePreferences,
      priceRangePreference: priceRangePreference ?? this.priceRangePreference,
      emailNotifications: emailNotifications ?? this.emailNotifications,
      pushNotifications: pushNotifications ?? this.pushNotifications,
      locationPreference: locationPreference ?? this.locationPreference,
    );
  }

  @override
  List<Object> get props => [
    cuisinePreferences,
    priceRangePreference,
    emailNotifications,
    pushNotifications,
    locationPreference,
  ];
}
