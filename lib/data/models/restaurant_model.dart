import '../../domain/entities/restaurant.dart';

class RestaurantModel extends Restaurant {
  const RestaurantModel({
    required super.id,
    required super.name,
    required super.description,
    required super.cuisine,
    required super.imageUrls,
    required super.rating,
    required super.reviewCount,
    required super.priceRange,
    required super.address,
    required super.phone,
    required super.email,
    super.website,
    required super.latitude,
    required super.longitude,
    super.distance,
    required super.waitTime,
    required super.isOpen,
    required super.isFavorite,
    required super.hasDeals,
    required super.isTrending,
    required super.isNew,
    required super.amenities,
    required super.hours,
    required super.specialOffers,
    required super.menuHighlights,
    required super.createdAt,
    super.updatedAt,
  });

  factory RestaurantModel.fromFirestore(Map<String, dynamic> data, String id) {
    return RestaurantModel(
      id: id,
      name: data['name'] ?? '',
      description: data['description'] ?? '',
      cuisine: data['cuisine'] ?? '',
      imageUrls: List<String>.from(data['imageUrls'] ?? []),
      rating: _parseDouble(data['rating'], 0.0),
      reviewCount: data['reviewCount'] ?? 0,
      priceRange: data['priceRange'] ?? '\$\$',
      address: data['address'] ?? '',
      phone: data['phone'] ?? '',
      email: data['email'] ?? '',
      website: data['website'],
      latitude: _parseDouble(data['latitude'], 0.0),
      longitude: _parseDouble(data['longitude'], 0.0),
      distance: _parseDoubleNullable(data['distance']),
      waitTime: data['waitTime'] ?? '15-25 minutes',
      isOpen: data['isOpen'] ?? true,
      isFavorite: data['isFavorite'] ?? false,
      hasDeals: data['hasDeals'] ?? false,
      isTrending: data['isTrending'] ?? false,
      isNew: data['isNew'] ?? false,
      amenities: List<String>.from(data['amenities'] ?? []),
      hours: Map<String, String>.from(data['hours'] ?? {}),
      specialOffers: List<String>.from(data['specialOffers'] ?? []),
      menuHighlights: MenuHighlightsModel.fromMap(data['menuHighlights'] ?? {}),
      createdAt: _parseDateTime(data['createdAt']),
      updatedAt: _parseDateTime(data['updatedAt']),
    );
  }

  Map<String, dynamic> toFirestore() {
    return {
      'name': name,
      'description': description,
      'cuisine': cuisine,
      'imageUrls': imageUrls,
      'rating': rating,
      'reviewCount': reviewCount,
      'priceRange': priceRange,
      'address': address,
      'phone': phone,
      'email': email,
      'website': website,
      'latitude': latitude,
      'longitude': longitude,
      'distance': distance,
      'waitTime': waitTime,
      'isOpen': isOpen,
      'isFavorite': isFavorite,
      'hasDeals': hasDeals,
      'isTrending': isTrending,
      'isNew': isNew,
      'amenities': amenities,
      'hours': hours,
      'specialOffers': specialOffers,
      'menuHighlights': (menuHighlights as MenuHighlightsModel).toMap(),
      'createdAt': createdAt.toIso8601String(),
      'updatedAt': updatedAt?.toIso8601String(),
    };
  }

  @override
  RestaurantModel copyWith({
    String? id,
    String? name,
    String? description,
    String? cuisine,
    List<String>? imageUrls,
    double? rating,
    int? reviewCount,
    String? priceRange,
    String? address,
    String? phone,
    String? email,
    String? website,
    double? latitude,
    double? longitude,
    double? distance,
    String? waitTime,
    bool? isOpen,
    bool? isFavorite,
    bool? hasDeals,
    bool? isTrending,
    bool? isNew,
    List<String>? amenities,
    Map<String, String>? hours,
    List<String>? specialOffers,
    MenuHighlights? menuHighlights,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return RestaurantModel(
      id: id ?? this.id,
      name: name ?? this.name,
      description: description ?? this.description,
      cuisine: cuisine ?? this.cuisine,
      imageUrls: imageUrls ?? this.imageUrls,
      rating: rating ?? this.rating,
      reviewCount: reviewCount ?? this.reviewCount,
      priceRange: priceRange ?? this.priceRange,
      address: address ?? this.address,
      phone: phone ?? this.phone,
      email: email ?? this.email,
      website: website ?? this.website,
      latitude: latitude ?? this.latitude,
      longitude: longitude ?? this.longitude,
      distance: distance ?? this.distance,
      waitTime: waitTime ?? this.waitTime,
      isOpen: isOpen ?? this.isOpen,
      isFavorite: isFavorite ?? this.isFavorite,
      hasDeals: hasDeals ?? this.hasDeals,
      isTrending: isTrending ?? this.isTrending,
      isNew: isNew ?? this.isNew,
      amenities: amenities ?? this.amenities,
      hours: hours ?? this.hours,
      specialOffers: specialOffers ?? this.specialOffers,
      menuHighlights: menuHighlights ?? this.menuHighlights,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  static DateTime _parseDateTime(dynamic data) {
    if (data == null) return DateTime.now();
    if (data is String) return DateTime.parse(data);
    if (data is DateTime) return data;
    return DateTime.now();
  }

  // Safe conversion methods to handle various data types from Firestore
  static double _parseDouble(dynamic data, double defaultValue) {
    if (data == null) return defaultValue;
    if (data is double) return data;
    if (data is int) return data.toDouble();
    if (data is String) {
      final parsed = double.tryParse(data);
      return parsed ?? defaultValue;
    }
    return defaultValue;
  }

  static double? _parseDoubleNullable(dynamic data) {
    if (data == null) return null;
    if (data is double) return data;
    if (data is int) return data.toDouble();
    if (data is String) {
      return double.tryParse(data);
    }
    return null;
  }
}

class MenuHighlightsModel extends MenuHighlights {
  const MenuHighlightsModel({
    required super.signatureDishes,
    required super.popularItems,
  });

  factory MenuHighlightsModel.fromMap(Map<String, dynamic> data) {
    return MenuHighlightsModel(
      signatureDishes: List<String>.from(data['signatureDishes'] ?? []),
      popularItems: List<String>.from(data['popularItems'] ?? []),
    );
  }

  Map<String, dynamic> toMap() {
    return {'signatureDishes': signatureDishes, 'popularItems': popularItems};
  }

  @override
  MenuHighlightsModel copyWith({
    List<String>? signatureDishes,
    List<String>? popularItems,
  }) {
    return MenuHighlightsModel(
      signatureDishes: signatureDishes ?? this.signatureDishes,
      popularItems: popularItems ?? this.popularItems,
    );
  }
}
