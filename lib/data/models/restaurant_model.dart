class Restaurant {
  final String id;
  final String name;
  final String cuisine;
  final String description;
  final String imageUrl;
  final double rating;
  final int reviewCount;
  final String distance;
  final String priceRange;
  final bool isOpen;
  final bool isTrending;
  bool isFavorite;
  final bool hasDeals;
  final String waitTime;
  final String address;
  final String phone;
  final List<String> photos;
  final Map<String, dynamic>? openingHours;
  final List<String>? amenities;
  final List<String>? specialOffers;

  Restaurant({
    required this.id,
    required this.name,
    required this.cuisine,
    required this.description,
    required this.imageUrl,
    required this.rating,
    required this.reviewCount,
    required this.distance,
    required this.priceRange,
    required this.isOpen,
    this.isTrending = false,
    this.isFavorite = false,
    this.hasDeals = false,
    required this.waitTime,
    required this.address,
    required this.phone,
    this.photos = const [],
    this.openingHours,
    this.amenities,
    this.specialOffers,
  });

  factory Restaurant.fromJson(Map<String, dynamic> json) {
    return Restaurant(
      id: json['id'].toString(),
      name: json['name'],
      cuisine: json['cuisine'],
      description: json['description'],
      imageUrl: json['imageUrl'] ?? json['image'],
      rating: (json['rating'] ?? 0).toDouble(),
      reviewCount: json['reviewCount'] ?? json['reviews'] ?? 0,
      distance: json['distance'],
      priceRange: json['priceRange'],
      isOpen: json['isOpen'] ?? true,
      isTrending: json['isTrending'] ?? json['trending'] ?? false,
      isFavorite: json['isFavorite'] ?? false,
      hasDeals: json['hasDeals'] ?? json['specialOffers'] != null,
      waitTime: json['waitTime'] ?? json['avgWaitTime'] ?? '15-20 min',
      address: json['address'] ?? '',
      phone: json['phone'] ?? '',
      photos: List<String>.from(json['photos'] ?? []),
      openingHours: json['openingHours'],
      amenities: json['amenities'] != null
          ? List<String>.from(json['amenities'])
          : null,
      specialOffers: json['specialOffers'] != null
          ? List<String>.from(json['specialOffers'])
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'cuisine': cuisine,
      'description': description,
      'imageUrl': imageUrl,
      'rating': rating,
      'reviewCount': reviewCount,
      'distance': distance,
      'priceRange': priceRange,
      'isOpen': isOpen,
      'isTrending': isTrending,
      'isFavorite': isFavorite,
      'hasDeals': hasDeals,
      'waitTime': waitTime,
      'address': address,
      'phone': phone,
      'photos': photos,
      'openingHours': openingHours,
      'amenities': amenities,
      'specialOffers': specialOffers,
    };
  }

  Restaurant copyWith({
    String? id,
    String? name,
    String? cuisine,
    String? description,
    String? imageUrl,
    double? rating,
    int? reviewCount,
    String? distance,
    String? priceRange,
    bool? isOpen,
    bool? isTrending,
    bool? isFavorite,
    bool? hasDeals,
    String? waitTime,
    String? address,
    String? phone,
    List<String>? photos,
    Map<String, dynamic>? openingHours,
    List<String>? amenities,
    List<String>? specialOffers,
  }) {
    return Restaurant(
      id: id ?? this.id,
      name: name ?? this.name,
      cuisine: cuisine ?? this.cuisine,
      description: description ?? this.description,
      imageUrl: imageUrl ?? this.imageUrl,
      rating: rating ?? this.rating,
      reviewCount: reviewCount ?? this.reviewCount,
      distance: distance ?? this.distance,
      priceRange: priceRange ?? this.priceRange,
      isOpen: isOpen ?? this.isOpen,
      isTrending: isTrending ?? this.isTrending,
      isFavorite: isFavorite ?? this.isFavorite,
      hasDeals: hasDeals ?? this.hasDeals,
      waitTime: waitTime ?? this.waitTime,
      address: address ?? this.address,
      phone: phone ?? this.phone,
      photos: photos ?? this.photos,
      openingHours: openingHours ?? this.openingHours,
      amenities: amenities ?? this.amenities,
      specialOffers: specialOffers ?? this.specialOffers,
    );
  }
}
