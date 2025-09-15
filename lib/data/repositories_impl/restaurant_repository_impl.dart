import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../domain/entities/restaurant.dart';
import '../../domain/repositories/restaurant_repository.dart';
import '../../core/error/failures.dart';
import '../../core/usecase/usecase.dart';
import '../datasources/remote/restaurant_service.dart';
import '../datasources/local/local_storage_service.dart';
import '../models/restaurant_model.dart';

class RestaurantRepositoryImpl implements RestaurantRepository {
  final RestaurantService _restaurantService;
  final LocalStorageService _localStorageService;
  final Ref _ref;

  RestaurantRepositoryImpl({
    required RestaurantService restaurantService,
    required LocalStorageService localStorageService,
    required Ref ref,
  }) : _restaurantService = restaurantService,
       _localStorageService = localStorageService,
       _ref = ref;

  @override
  Future<Result<List<Restaurant>>> getRestaurants({
    int? limit,
    String? lastDocumentId,
  }) async {
    return await _restaurantService.getRestaurants(
      limit: limit,
      lastDocumentId: lastDocumentId,
    );
  }

  @override
  Future<Result<List<Restaurant>>> getTrendingRestaurants({int? limit}) async {
    return await _restaurantService.getTrendingRestaurants(limit: limit);
  }

  @override
  Future<Result<List<Restaurant>>> searchRestaurants({
    required String query,
    String? cuisine,
    String? priceRange,
    double? latitude,
    double? longitude,
    double? radiusKm,
    int? limit,
  }) async {
    return await _restaurantService.searchRestaurants(
      query: query,
      cuisine: cuisine,
      priceRange: priceRange,
      latitude: latitude,
      longitude: longitude,
      radiusKm: radiusKm,
      limit: limit,
    );
  }

  @override
  Future<Result<Restaurant>> getRestaurantById({
    required String restaurantId,
  }) async {
    return await _restaurantService.getRestaurantById(
      restaurantId: restaurantId,
    );
  }

  @override
  Future<Result<List<Restaurant>>> getFavoriteRestaurants({
    required String userId,
  }) async {
    try {
      // Get user's favorite restaurant IDs from Firestore
      final userDoc = await FirebaseFirestore.instance
          .collection('users')
          .doc(userId)
          .get();

      if (!userDoc.exists) {
        return (data: <Restaurant>[], error: null);
      }

      final userData = userDoc.data()!;
      final favoriteIds = List<String>.from(
        userData['favoriteRestaurants'] ?? [],
      );

      if (favoriteIds.isEmpty) {
        return (data: <Restaurant>[], error: null);
      }

      // Get restaurant details for each favorite
      final List<Restaurant> favoriteRestaurants = [];
      for (final restaurantId in favoriteIds) {
        final result = await getRestaurantById(restaurantId: restaurantId);
        if (result.data != null) {
          favoriteRestaurants.add(result.data!);
        }
      }

      return (data: favoriteRestaurants, error: null);
    } catch (e) {
      return (
        data: null,
        error: ServerFailure(
          'Failed to get favorite restaurants: ${e.toString()}',
        ),
      );
    }
  }

  @override
  Future<Result<void>> toggleFavoriteRestaurant({
    required String userId,
    required String restaurantId,
  }) async {
    try {
      final userRef = FirebaseFirestore.instance
          .collection('users')
          .doc(userId);
      final userDoc = await userRef.get();

      if (!userDoc.exists) {
        return (data: null, error: const ServerFailure('User not found'));
      }

      final userData = userDoc.data()!;
      final favoriteIds = List<String>.from(
        userData['favoriteRestaurants'] ?? [],
      );

      if (favoriteIds.contains(restaurantId)) {
        favoriteIds.remove(restaurantId);
      } else {
        favoriteIds.add(restaurantId);
      }

      await userRef.update({'favoriteRestaurants': favoriteIds});
      return (data: null, error: null);
    } catch (e) {
      return (
        data: null,
        error: ServerFailure('Failed to toggle favorite: ${e.toString()}'),
      );
    }
  }

  @override
  Future<Result<List<Restaurant>>> getRecommendedRestaurants({
    required String userId,
    int? limit,
  }) async {
    // Simple recommendation based on user's favorite cuisines and high-rated restaurants
    try {
      final userDoc = await FirebaseFirestore.instance
          .collection('users')
          .doc(userId)
          .get();

      if (!userDoc.exists) {
        // Fallback to trending restaurants
        return await getTrendingRestaurants(limit: limit);
      }

      final userData = userDoc.data()!;
      final preferences =
          userData['preferences'] as Map<String, dynamic>? ?? {};
      final cuisinePreferences = List<String>.from(
        preferences['cuisinePreferences'] ?? [],
      );

      if (cuisinePreferences.isEmpty) {
        // Fallback to trending restaurants
        return await getTrendingRestaurants(limit: limit);
      }

      // Get restaurants that match user's cuisine preferences
      Query query = FirebaseFirestore.instance
          .collection('restaurants')
          .where('cuisine', whereIn: cuisinePreferences)
          .orderBy('rating', descending: true);

      if (limit != null) {
        query = query.limit(limit);
      }

      final querySnapshot = await query.get();
      final restaurants = querySnapshot.docs
          .map(
            (doc) => RestaurantModel.fromFirestore(
              doc.data() as Map<String, dynamic>,
              doc.id,
            ),
          )
          .cast<Restaurant>()
          .toList();

      return (data: restaurants, error: null);
    } catch (e) {
      return (
        data: null,
        error: ServerFailure('Failed to get recommendations: ${e.toString()}'),
      );
    }
  }

  @override
  Future<Result<List<String>>> getRecentSearches({
    required String userId,
  }) async {
    try {
      final searches = await _localStorageService.getRecentSearches(userId);
      return (data: searches, error: null);
    } catch (e) {
      return (
        data: null,
        error: CacheFailure('Failed to get recent searches: ${e.toString()}'),
      );
    }
  }

  @override
  Future<Result<void>> addToRecentSearches({
    required String userId,
    required String searchQuery,
  }) async {
    try {
      await _localStorageService.addToRecentSearches(userId, searchQuery);
      return (data: null, error: null);
    } catch (e) {
      return (
        data: null,
        error: CacheFailure(
          'Failed to add to recent searches: ${e.toString()}',
        ),
      );
    }
  }

  @override
  Future<Result<void>> clearRecentSearches({required String userId}) async {
    try {
      await _localStorageService.clearRecentSearches(userId);
      return (data: null, error: null);
    } catch (e) {
      return (
        data: null,
        error: CacheFailure('Failed to clear recent searches: ${e.toString()}'),
      );
    }
  }
}
