import '../entities/restaurant.dart';
import '../../core/error/failures.dart';
import '../../core/usecase/usecase.dart';

abstract class RestaurantRepository {
  Future<Result<List<Restaurant>>> getRestaurants({
    int? limit,
    String? lastDocumentId,
  });

  Future<Result<List<Restaurant>>> getTrendingRestaurants({int? limit});

  Future<Result<List<Restaurant>>> searchRestaurants({
    required String query,
    String? cuisine,
    String? priceRange,
    double? latitude,
    double? longitude,
    double? radiusKm,
    int? limit,
  });

  Future<Result<Restaurant>> getRestaurantById({required String restaurantId});

  Future<Result<List<Restaurant>>> getFavoriteRestaurants({
    required String userId,
  });

  Future<Result<void>> toggleFavoriteRestaurant({
    required String userId,
    required String restaurantId,
  });

  Future<Result<List<Restaurant>>> getRecommendedRestaurants({
    required String userId,
    int? limit,
  });

  Future<Result<List<String>>> getRecentSearches({required String userId});

  Future<Result<void>> addToRecentSearches({
    required String userId,
    required String searchQuery,
  });

  Future<Result<void>> clearRecentSearches({required String userId});
}
