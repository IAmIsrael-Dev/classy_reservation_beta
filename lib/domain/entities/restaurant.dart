import 'package:equatable/equatable.dart';

class Restaurant extends Equatable {
  final String id;
  final String name;
  final String description;
  final String cuisine;
  final List<String> imageUrls;
  final double rating;
  final int reviewCount;
  final String priceRange;
  final String address;
  final String phone;
  final String email;
  final String? website;
  final double latitude;
  final double longitude;
  final double? distance;
  final String waitTime;
  final bool isOpen;
  final bool isFavorite;
  final bool hasDeals;
  final bool isTrending;
  final bool isNew;
  final List<String> amenities;
  final Map<String, String> hours;
  final List<String> specialOffers;
  final MenuHighlights menuHighlights;
  final DateTime createdAt;
  final DateTime? updatedAt;

  const Restaurant({
    required this.id,
    required this.name,
    required this.description,
    required this.cuisine,
    required this.imageUrls,
    required this.rating,
    required this.reviewCount,
    required this.priceRange,
    required this.address,
    required this.phone,
    required this.email,
    this.website,
    required this.latitude,
    required this.longitude,
    this.distance,
    required this.waitTime,
    required this.isOpen,
    required this.isFavorite,
    required this.hasDeals,
    required this.isTrending,
    required this.isNew,
    required this.amenities,
    required this.hours,
    required this.specialOffers,
    required this.menuHighlights,
    required this.createdAt,
    this.updatedAt,
  });

  String get imageUrl => imageUrls.isNotEmpty ? imageUrls.first : '';

  Restaurant copyWith({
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
    return Restaurant(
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

  @override
  List<Object?> get props => [
    id,
    name,
    description,
    cuisine,
    imageUrls,
    rating,
    reviewCount,
    priceRange,
    address,
    phone,
    email,
    website,
    latitude,
    longitude,
    distance,
    waitTime,
    isOpen,
    isFavorite,
    hasDeals,
    isTrending,
    isNew,
    amenities,
    hours,
    specialOffers,
    menuHighlights,
    createdAt,
    updatedAt,
  ];
}

class MenuHighlights extends Equatable {
  final List<String> signatureDishes;
  final List<String> popularItems;

  const MenuHighlights({
    required this.signatureDishes,
    required this.popularItems,
  });

  MenuHighlights copyWith({
    List<String>? signatureDishes,
    List<String>? popularItems,
  }) {
    return MenuHighlights(
      signatureDishes: signatureDishes ?? this.signatureDishes,
      popularItems: popularItems ?? this.popularItems,
    );
  }

  @override
  List<Object> get props => [signatureDishes, popularItems];
}
