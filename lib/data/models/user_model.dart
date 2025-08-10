enum UserTier { bronze, silver, platinum }

class User {
  final int id;
  final String name;
  final String email;
  final String phone;
  final int points;
  final UserTier tier;
  final List<int> favoriteRestaurants;
  final UserPreferences preferences;
  final String location;
  final int streakDays;
  final String memberSince;
  final int totalReservations;

  User({
    required this.id,
    required this.name,
    required this.email,
    required this.phone,
    required this.points,
    required this.tier,
    required this.favoriteRestaurants,
    required this.preferences,
    required this.location,
    required this.streakDays,
    required this.memberSince,
    required this.totalReservations,
  });

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      id: json['id'],
      name: json['name'],
      email: json['email'],
      phone: json['phone'],
      points: json['points'],
      tier: UserTier.values.firstWhere(
        (t) => t.toString().split('.').last == json['tier'],
        orElse: () => UserTier.bronze,
      ),
      favoriteRestaurants: List<int>.from(json['favoriteRestaurants'] ?? []),
      preferences: UserPreferences.fromJson(json['preferences']),
      location: json['location'],
      streakDays: json['streakDays'],
      memberSince: json['memberSince'],
      totalReservations: json['totalReservations'],
    );
  }

  String get tierName {
    switch (tier) {
      case UserTier.bronze:
        return 'Bronze';
      case UserTier.silver:
        return 'Silver';
      case UserTier.platinum:
        return 'Platinum';
    }
  }
}

class UserPreferences {
  final List<String> cuisines;
  final List<String> ambiance;
  final String location;
  final int defaultGuests;

  UserPreferences({
    required this.cuisines,
    required this.ambiance,
    required this.location,
    required this.defaultGuests,
  });

  factory UserPreferences.fromJson(Map<String, dynamic> json) {
    return UserPreferences(
      cuisines: List<String>.from(json['cuisines'] ?? []),
      ambiance: List<String>.from(json['ambiance'] ?? []),
      location: json['location'] ?? '',
      defaultGuests: json['defaultGuests'] ?? 2,
    );
  }
}

class PersonalizedOffer {
  final String restaurant;
  final String offer;
  final String expires;

  PersonalizedOffer({
    required this.restaurant,
    required this.offer,
    required this.expires,
  });

  factory PersonalizedOffer.fromJson(Map<String, dynamic> json) {
    return PersonalizedOffer(
      restaurant: json['restaurant'],
      offer: json['offer'],
      expires: json['expires'],
    );
  }
}
