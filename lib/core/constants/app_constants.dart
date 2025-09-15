class AppConstants {
  // App Colors (matching the React app)
  static const String primaryColor = '#5B86FC';
  static const String primaryVariantColor = '#3700B3';
  static const String secondaryColor = '#03DAC5';
  static const String errorColor = '#CF6679';
  static const String backgroundColor = '#121212';

  // Firebase Collections
  static const String usersCollection = 'users';
  static const String restaurantsCollection = 'restaurants';
  static const String reservationsCollection = 'reservations';

  // Storage Paths
  static const String profileImagesPath = 'profile_images';
  static const String restaurantImagesPath = 'restaurant_images';

  // Shared Preferences Keys
  static const String userDataKey = 'user_data';
  static const String recentSearchesKey = 'recent_searches';
  static const String onboardingCompletedKey = 'onboarding_completed';

  // API Endpoints (if needed)
  static const String baseUrl = 'https://api.classyreservations.com';

  // Validation
  static const int minPasswordLength = 6;
  static const int maxNameLength = 50;
  static const int maxDescriptionLength = 500;

  // UI Constants
  static const double defaultPadding = 16.0;
  static const double smallPadding = 8.0;
  static const double largePadding = 24.0;
  static const double defaultRadius = 8.0;

  // Search
  static const int maxRecentSearches = 10;
  static const int searchResultsLimit = 20;

  // Reservations
  static const int maxPartySize = 12;
  static const int defaultReservationDurationMinutes = 120;

  // Rewards
  static const int pointsPerReservation = 100;
  static const int pointsPerDollarSpent = 10;
}
