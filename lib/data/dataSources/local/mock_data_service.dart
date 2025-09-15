import '../../../domain/entities/restaurant.dart';
import '../../../domain/entities/user.dart';
import '../../../domain/entities/reservation.dart';
import '../../models/restaurant_model.dart';
import '../../models/user_model.dart';
import '../../models/reservation_model.dart';

class MockDataService {
  // Mock restaurants data for when Firebase is empty
  static List<RestaurantModel> getMockRestaurants() {
    return [
      RestaurantModel(
        id: 'rest_1',
        name: 'The Elegant Table',
        description:
            'Fine dining experience with contemporary cuisine and exceptional service',
        cuisine: 'Contemporary',
        imageUrls: [
          'https://images.unsplash.com/photo-1517248135467-4c7edcad34c4?w=800&h=600&fit=crop',
          'https://images.unsplash.com/photo-1424847651672-bf20a4b0982b?w=800&h=600&fit=crop',
        ],
        rating: 4.8,
        reviewCount: 342,
        priceRange: '\$\$\$',
        address: '123 Downtown Plaza, City Center',
        phone: '+1 (555) 123-4567',
        email: 'info@eleganttable.com',
        website: 'https://eleganttable.com',
        latitude: 40.7128,
        longitude: -74.0060,
        distance: 1.2,
        waitTime: '15-25 minutes',
        isOpen: true,
        isFavorite: false,
        hasDeals: true,
        isTrending: true,
        isNew: false,
        amenities: [
          'Valet Parking',
          'Private Dining',
          'Wine Bar',
          'Outdoor Seating',
        ],
        hours: {
          'Monday': '5:00 PM - 10:00 PM',
          'Tuesday': '5:00 PM - 10:00 PM',
          'Wednesday': '5:00 PM - 10:00 PM',
          'Thursday': '5:00 PM - 10:00 PM',
          'Friday': '5:00 PM - 11:00 PM',
          'Saturday': '5:00 PM - 11:00 PM',
          'Sunday': '5:00 PM - 9:00 PM',
        },
        specialOffers: ['Happy Hour 5-7 PM', '15% off wine bottles'],
        menuHighlights: const MenuHighlightsModel(
          signatureDishes: [
            'Truffle Risotto',
            'Wagyu Beef Tenderloin',
            'Lobster Thermidor',
          ],
          popularItems: [
            'Caesar Salad',
            'Pan-Seared Salmon',
            'Chocolate Soufflé',
          ],
        ),
        createdAt: DateTime.now().subtract(const Duration(days: 30)),
      ),

      RestaurantModel(
        id: 'rest_2',
        name: 'Sakura Sushi',
        description:
            'Authentic Japanese cuisine with fresh sushi and traditional flavors',
        cuisine: 'Japanese',
        imageUrls: [
          'https://images.unsplash.com/photo-1579952363873-27d3bfad9c0d?w=800&h=600&fit=crop',
          'https://images.unsplash.com/photo-1553621042-f6e147245754?w=800&h=600&fit=crop',
        ],
        rating: 4.6,
        reviewCount: 187,
        priceRange: '\$\$',
        address: '456 Sakura Street, Japan Town',
        phone: '+1 (555) 234-5678',
        email: 'hello@sakurasushi.com',
        website: 'https://sakurasushi.com',
        latitude: 40.7180,
        longitude: -74.0100,
        distance: 2.1,
        waitTime: '10-20 minutes',
        isOpen: true,
        isFavorite: true,
        hasDeals: false,
        isTrending: true,
        isNew: true,
        amenities: ['Sushi Bar', 'Sake Selection', 'Private Rooms'],
        hours: {
          'Monday': 'Closed',
          'Tuesday': '11:30 AM - 9:00 PM',
          'Wednesday': '11:30 AM - 9:00 PM',
          'Thursday': '11:30 AM - 9:00 PM',
          'Friday': '11:30 AM - 10:00 PM',
          'Saturday': '11:30 AM - 10:00 PM',
          'Sunday': '12:00 PM - 8:00 PM',
        },
        specialOffers: ['Lunch specials until 3 PM'],
        menuHighlights: const MenuHighlightsModel(
          signatureDishes: [
            'Omakase Selection',
            'Dragon Roll',
            'Chirashi Bowl',
          ],
          popularItems: ['California Roll', 'Teriyaki Chicken', 'Miso Soup'],
        ),
        createdAt: DateTime.now().subtract(const Duration(days: 15)),
      ),

      RestaurantModel(
        id: 'rest_3',
        name: 'Bella Vista',
        description:
            'Traditional Italian dining with homemade pasta and wood-fired pizza',
        cuisine: 'Italian',
        imageUrls: [
          'https://images.unsplash.com/photo-1555396273-367ea4eb4db5?w=800&h=600&fit=crop',
          'https://images.unsplash.com/photo-1574071318508-1cdbab80d002?w=800&h=600&fit=crop',
        ],
        rating: 4.4,
        reviewCount: 298,
        priceRange: '\$\$',
        address: '789 Little Italy Ave, Historic District',
        phone: '+1 (555) 345-6789',
        email: 'ciao@bellavista.com',
        website: 'https://bellavista.com',
        latitude: 40.7200,
        longitude: -73.9950,
        distance: 0.8,
        waitTime: '20-30 minutes',
        isOpen: true,
        isFavorite: false,
        hasDeals: true,
        isTrending: false,
        isNew: false,
        amenities: ['Wood-fired Oven', 'Wine Cellar', 'Al Fresco Dining'],
        hours: {
          'Monday': '4:00 PM - 9:00 PM',
          'Tuesday': '4:00 PM - 9:00 PM',
          'Wednesday': '4:00 PM - 9:00 PM',
          'Thursday': '4:00 PM - 9:00 PM',
          'Friday': '4:00 PM - 10:00 PM',
          'Saturday': '12:00 PM - 10:00 PM',
          'Sunday': '12:00 PM - 9:00 PM',
        },
        specialOffers: [
          'Family style dinners',
          '2-for-1 wine bottles on Tuesday',
        ],
        menuHighlights: const MenuHighlightsModel(
          signatureDishes: [
            'Osso Buco',
            'Homemade Gnocchi',
            'Margherita Pizza',
          ],
          popularItems: ['Bruschetta', 'Fettuccine Alfredo', 'Tiramisu'],
        ),
        createdAt: DateTime.now().subtract(const Duration(days: 60)),
      ),
    ];
  }

  // Mock user data
  static UserModel getMockUser(String id, String email, String name) {
    return UserModel(
      id: id,
      email: email,
      name: name,
      profileImageUrl: null,
      phoneNumber: null,
      createdAt: DateTime.now().subtract(const Duration(days: 30)),
      stats: const UserStatsModel(
        totalReservations: 12,
        currentStreak: 3,
        totalLikes: 45,
        rewardPoints: 1250,
        membershipTier: 'Gold',
      ),
      favoriteRestaurants: ['rest_2'],
      preferences: const UserPreferencesModel(
        cuisinePreferences: ['Japanese', 'Italian', 'Contemporary'],
        priceRangePreference: '\$\$',
        emailNotifications: true,
        pushNotifications: true,
        locationPreference: 'Downtown',
      ),
    );
  }

  // Mock reservations data
  static List<ReservationModel> getMockReservations(String userId) {
    return [
      ReservationModel(
        id: 'res_1',
        userId: userId,
        restaurantId: 'rest_1',
        restaurantName: 'The Elegant Table',
        restaurantImageUrl:
            'https://images.unsplash.com/photo-1517248135467-4c7edcad34c4?w=800&h=600&fit=crop',
        dateTime: DateTime.now().add(const Duration(days: 3, hours: 19)),
        partySize: 2,
        status: ReservationStatus.confirmed,
        specialRequests: 'Anniversary dinner',
        tablePreference: 'Window seat',
        occasion: 'Anniversary',
        createdAt: DateTime.now().subtract(const Duration(days: 1)),
        confirmationNumber: 'ET2024',
        contact: const ReservationContactModel(
          name: 'John Doe',
          email: 'john.doe@email.com',
          phone: '+1 (555) 123-4567',
        ),
      ),

      ReservationModel(
        id: 'res_2',
        userId: userId,
        restaurantId: 'rest_2',
        restaurantName: 'Sakura Sushi',
        restaurantImageUrl:
            'https://images.unsplash.com/photo-1579952363873-27d3bfad9c0d?w=800&h=600&fit=crop',
        dateTime: DateTime.now().add(
          const Duration(days: 7, hours: 18, minutes: 30),
        ),
        partySize: 4,
        status: ReservationStatus.pending,
        specialRequests: 'Vegetarian options needed',
        createdAt: DateTime.now().subtract(const Duration(hours: 2)),
        confirmationNumber: 'SS2024',
        contact: const ReservationContactModel(
          name: 'John Doe',
          email: 'john.doe@email.com',
          phone: '+1 (555) 123-4567',
        ),
      ),
    ];
  }

  static List<String> getMockRecentSearches() {
    return [
      'Italian restaurants',
      'Sushi near me',
      'Fine dining',
      'Pizza delivery',
      'Romantic dinner',
    ];
  }
}
