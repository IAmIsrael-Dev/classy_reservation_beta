import 'package:classy_reservation_beta/data/models/restaurant_model.dart';

class RestaurantService {
  // Sample restaurant data matching the React app structure
  static final List<Restaurant> _sampleRestaurants = [
    Restaurant(
      id: '1',
      name: 'The Garden Bistro',
      cuisine: 'Contemporary',
      description:
          'A sophisticated dining experience featuring fresh, locally-sourced ingredients and innovative seasonal menus in an elegant garden setting.',
      imageUrl:
          'https://images.unsplash.com/photo-1517248135467-4c7edcad34c4?w=400&h=300&fit=crop',
      rating: 4.8,
      reviewCount: 342,
      distance: '0.3 miles',
      priceRange: '\$\$\$',
      isOpen: true,
      isTrending: true,
      hasDeals: false,
      waitTime: '25-30 min',
      address: '123 Garden Street, Downtown',
      phone: '+1 (555) 123-4567',
      photos: [
        'https://images.unsplash.com/photo-1517248135467-4c7edcad34c4?w=400&h=300&fit=crop',
        'https://images.unsplash.com/photo-1414235077428-338989a2e8c0?w=400&h=300&fit=crop',
      ],
      amenities: ['WiFi', 'Valet Parking', 'Outdoor Seating'],
      specialOffers: [],
    ),
    Restaurant(
      id: '2',
      name: 'Mama Mia\'s Pizzeria',
      cuisine: 'Italian',
      description:
          'Authentic wood-fired pizzas and traditional Italian fare in a cozy, family-friendly atmosphere with recipes passed down through generations.',
      imageUrl:
          'https://images.unsplash.com/photo-1565299624946-b28f40a0ca4b?w=400&h=300&fit=crop',
      rating: 4.6,
      reviewCount: 189,
      distance: '0.8 miles',
      priceRange: '\$\$',
      isOpen: true,
      isTrending: false,
      hasDeals: true,
      waitTime: '15-20 min',
      address: '456 Little Italy Ave',
      phone: '+1 (555) 234-5678',
      amenities: ['WiFi', 'Takeout', 'Delivery'],
      specialOffers: ['20% off family meals', 'Free dessert with entree'],
    ),
    Restaurant(
      id: '3',
      name: 'Ocean\'s Edge Seafood',
      cuisine: 'Seafood',
      description:
          'Fresh catches of the day prepared with coastal-inspired techniques, offering stunning waterfront views and an extensive wine selection.',
      imageUrl:
          'https://images.unsplash.com/photo-1559339352-11d035aa65de?w=400&h=300&fit=crop',
      rating: 4.7,
      reviewCount: 267,
      distance: '1.2 miles',
      priceRange: '\$\$\$\$',
      isOpen: true,
      isTrending: false,
      hasDeals: false,
      waitTime: '35-40 min',
      address: '789 Waterfront Blvd',
      phone: '+1 (555) 345-6789',
      amenities: ['WiFi', 'Waterfront View', 'Bar'],
    ),
    Restaurant(
      id: '4',
      name: 'Sakura Sushi',
      cuisine: 'Japanese',
      description:
          'Traditional and modern sushi creations crafted by master chefs using the finest ingredients, served in a serene Japanese-inspired setting.',
      imageUrl:
          'https://images.unsplash.com/photo-1579584425555-c3ce17fd4351?w=400&h=300&fit=crop',
      rating: 4.9,
      reviewCount: 423,
      distance: '0.5 miles',
      priceRange: '\$\$\$',
      isOpen: true,
      isTrending: true,
      hasDeals: false,
      waitTime: '20-25 min',
      address: '321 Zen Garden Way',
      phone: '+1 (555) 456-7890',
      amenities: ['WiFi', 'Sushi Bar', 'Private Rooms'],
    ),
    Restaurant(
      id: '5',
      name: 'The Steakhouse Prime',
      cuisine: 'Steakhouse',
      description:
          'Prime cuts of beef aged to perfection and grilled to your specifications, complemented by classic sides and an award-winning wine cellar.',
      imageUrl:
          'https://images.unsplash.com/photo-1546833999-b9f581a1996d?w=400&h=300&fit=crop',
      rating: 4.5,
      reviewCount: 156,
      distance: '1.5 miles',
      priceRange: '\$\$\$\$',
      isOpen: false,
      isTrending: false,
      hasDeals: false,
      waitTime: '45-50 min',
      address: '654 Prime Street',
      phone: '+1 (555) 567-8901',
      amenities: ['Valet Parking', 'Wine Cellar', 'Private Dining'],
    ),
    Restaurant(
      id: '6',
      name: 'Green Leaf Cafe',
      cuisine: 'Vegetarian',
      description:
          'Plant-based cuisine that doesn\'t compromise on flavor, featuring organic ingredients and innovative vegan alternatives in a bright, modern space.',
      imageUrl:
          'https://images.unsplash.com/photo-1512621776951-a57141f2eefd?w=400&h=300&fit=crop',
      rating: 4.4,
      reviewCount: 94,
      distance: '0.7 miles',
      priceRange: '\$\$',
      isOpen: true,
      isTrending: false,
      hasDeals: true,
      waitTime: '10-15 min',
      address: '987 Health Street',
      phone: '+1 (555) 678-9012',
      amenities: ['WiFi', 'Outdoor Seating', 'Organic'],
      specialOffers: ['Lunch combo deal'],
    ),
    Restaurant(
      id: '7',
      name: 'Bangkok Street Food',
      cuisine: 'Thai',
      description:
          'Authentic Thai street food and traditional dishes bursting with bold flavors and fresh herbs, served in a vibrant, casual atmosphere.',
      imageUrl:
          'https://images.unsplash.com/photo-1552566618-dcd1d4ad9f93?w=400&h=300&fit=crop',
      rating: 4.6,
      reviewCount: 201,
      distance: '1.0 miles',
      priceRange: '\$\$',
      isOpen: true,
      isTrending: false,
      hasDeals: false,
      waitTime: '20-25 min',
      address: '159 Spice Avenue',
      phone: '+1 (555) 789-0123',
      amenities: ['WiFi', 'Spicy Options', 'Takeout'],
    ),
    Restaurant(
      id: '8',
      name: 'Le Petit Bistro',
      cuisine: 'French',
      description:
          'Classic French cuisine with a contemporary twist, featuring seasonal ingredients and time-honored techniques in an intimate bistro setting.',
      imageUrl:
          'https://images.unsplash.com/photo-1414235077428-338989a2e8c0?w=400&h=300&fit=crop',
      rating: 4.7,
      reviewCount: 178,
      distance: '0.6 miles',
      priceRange: '\$\$\$',
      isOpen: true,
      isTrending: false,
      hasDeals: false,
      waitTime: '30-35 min',
      address: '753 French Quarter',
      phone: '+1 (555) 890-1234',
      amenities: ['WiFi', 'Wine Pairing', 'Romantic'],
    ),
  ];

  Future<List<Restaurant>> getRestaurants() async {
    // Simulate network delay
    await Future.delayed(const Duration(milliseconds: 500));
    return List.from(_sampleRestaurants);
  }

  Future<Restaurant?> getRestaurantById(String id) async {
    await Future.delayed(const Duration(milliseconds: 300));
    try {
      return _sampleRestaurants.firstWhere((restaurant) => restaurant.id == id);
    } catch (e) {
      return null;
    }
  }

  Future<List<Restaurant>> searchRestaurants(String query) async {
    await Future.delayed(const Duration(milliseconds: 300));

    if (query.isEmpty) return _sampleRestaurants;

    final lowerQuery = query.toLowerCase();
    return _sampleRestaurants.where((restaurant) {
      return restaurant.name.toLowerCase().contains(lowerQuery) ||
          restaurant.cuisine.toLowerCase().contains(lowerQuery) ||
          restaurant.description.toLowerCase().contains(lowerQuery);
    }).toList();
  }

  Future<List<Restaurant>> getRestaurantsByFilter(String filter) async {
    await Future.delayed(const Duration(milliseconds: 300));

    switch (filter.toLowerCase()) {
      case 'near me':
        return _sampleRestaurants..sort(
          (a, b) => double.parse(
            a.distance.split(' ').first,
          ).compareTo(double.parse(b.distance.split(' ').first)),
        );
      case 'open now':
        return _sampleRestaurants.where((r) => r.isOpen).toList();
      case 'top rated':
        return _sampleRestaurants.where((r) => r.rating >= 4.5).toList();
      case 'deals':
        return _sampleRestaurants.where((r) => r.hasDeals).toList();
      default:
        return _sampleRestaurants;
    }
  }

  Future<List<Restaurant>> getFavoriteRestaurants(
    List<String> favoriteIds,
  ) async {
    await Future.delayed(const Duration(milliseconds: 300));
    return _sampleRestaurants
        .where((restaurant) => favoriteIds.contains(restaurant.id))
        .toList();
  }

  Future<bool> toggleFavorite(String restaurantId) async {
    await Future.delayed(const Duration(milliseconds: 200));
    // This would typically update the server and return the new favorite status
    return true;
  }

  Future<List<String>> getTimeSlots(String restaurantId, DateTime date) async {
    await Future.delayed(const Duration(milliseconds: 300));

    // Generate sample time slots based on current time
    final now = DateTime.now();
    final slots = <String>[];

    // Start from next 30-minute increment
    var startHour = now.hour;
    var startMinute = now.minute < 30 ? 30 : 0;
    if (startMinute == 0) startHour++;

    // Generate 4-5 time slots
    for (int i = 0; i < 5 && startHour < 23; i++) {
      final hour12 = startHour > 12 ? startHour - 12 : startHour;
      final period = startHour >= 12 ? 'PM' : 'AM';
      final displayHour = hour12 == 0 ? 12 : hour12;
      final timeString =
          '$displayHour:${startMinute.toString().padLeft(2, '0')} $period';

      slots.add(timeString);

      startMinute += 30;
      if (startMinute >= 60) {
        startMinute = 0;
        startHour++;
      }
    }

    return slots;
  }
}
