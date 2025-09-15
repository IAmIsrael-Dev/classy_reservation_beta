import 'dart:math' as math;
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/error/failures.dart';
import '../../../core/usecase/usecase.dart';
import '../../../presentation/providers/data_mode_provider.dart';
import '../../models/restaurant_model.dart';
import '../local/mock_data_service.dart';

abstract class RestaurantService {
  Future<Result<List<RestaurantModel>>> getRestaurants({
    int? limit,
    String? lastDocumentId,
  });

  Future<Result<List<RestaurantModel>>> getTrendingRestaurants({int? limit});

  Future<Result<List<RestaurantModel>>> searchRestaurants({
    required String query,
    String? cuisine,
    String? priceRange,
    double? latitude,
    double? longitude,
    double? radiusKm,
    int? limit,
  });

  Future<Result<RestaurantModel>> getRestaurantById({
    required String restaurantId,
  });
}

class RestaurantServiceImpl implements RestaurantService {
  final FirebaseFirestore _firestore;
  final Ref _ref;

  RestaurantServiceImpl({required Ref ref, FirebaseFirestore? firestore})
    : _ref = ref,
      _firestore = firestore ?? FirebaseFirestore.instance;

  bool get _useMockData => _ref.read(dataModeProvider) == DataMode.mock;

  @override
  Future<Result<List<RestaurantModel>>> getRestaurants({
    int? limit,
    String? lastDocumentId,
  }) async {
    try {
      // If in mock mode, return mock data immediately
      if (_useMockData) {
        final mockRestaurants = MockDataService.getMockRestaurants();
        List<RestaurantModel> restaurants = mockRestaurants
            .cast<RestaurantModel>();
        if (limit != null && restaurants.length > limit) {
          restaurants = restaurants.take(limit).toList();
        }
        return (data: restaurants, error: null);
      }

      // Firebase mode - fetch from Firestore
      Query query = _firestore
          .collection('restaurants')
          .orderBy('createdAt', descending: true);

      if (limit != null) {
        query = query.limit(limit);
      }

      if (lastDocumentId != null) {
        final lastDoc = await _firestore
            .collection('restaurants')
            .doc(lastDocumentId)
            .get();
        if (lastDoc.exists) {
          query = query.startAfterDocument(lastDoc);
        }
      }

      final querySnapshot = await query.get();
      List<RestaurantModel> restaurants = querySnapshot.docs
          .map(
            (doc) => RestaurantModel.fromFirestore(
              doc.data() as Map<String, dynamic>,
              doc.id,
            ),
          )
          .toList();

      return (data: restaurants, error: null);
    } catch (e) {
      return (
        data: null,
        error: ServerFailure('Failed to get restaurants: ${e.toString()}'),
      );
    }
  }

  @override
  Future<Result<List<RestaurantModel>>> getTrendingRestaurants({
    int? limit,
  }) async {
    try {
      // If in mock mode, return mock trending data immediately
      if (_useMockData) {
        final mockRestaurants = MockDataService.getMockRestaurants()
            .where((restaurant) => restaurant.isTrending)
            .cast<RestaurantModel>()
            .toList();
        List<RestaurantModel> restaurants = mockRestaurants;
        if (limit != null && restaurants.length > limit) {
          restaurants = restaurants.take(limit).toList();
        }
        return (data: restaurants, error: null);
      }

      // Firebase mode - fetch from Firestore
      Query query = _firestore
          .collection('restaurants')
          .where('isTrending', isEqualTo: true)
          .orderBy('rating', descending: true);

      if (limit != null) {
        query = query.limit(limit);
      }

      final querySnapshot = await query.get();
      List<RestaurantModel> restaurants = querySnapshot.docs
          .map(
            (doc) => RestaurantModel.fromFirestore(
              doc.data() as Map<String, dynamic>,
              doc.id,
            ),
          )
          .toList();

      // In Firebase mode, return the results from Firebase (even if empty)
      return (data: restaurants, error: null);
    } catch (e) {
      return (
        data: null,
        error: ServerFailure(
          'Failed to get trending restaurants: ${e.toString()}',
        ),
      );
    }
  }

  @override
  Future<Result<List<RestaurantModel>>> searchRestaurants({
    required String query,
    String? cuisine,
    String? priceRange,
    double? latitude,
    double? longitude,
    double? radiusKm,
    int? limit,
  }) async {
    try {
      // If in mock mode, search mock data immediately
      if (_useMockData) {
        final mockRestaurants = MockDataService.getMockRestaurants();
        List<RestaurantModel> restaurants = mockRestaurants
            .where((restaurant) {
              final matchesQuery =
                  query.isEmpty ||
                  restaurant.name.toLowerCase().contains(query.toLowerCase()) ||
                  restaurant.cuisine.toLowerCase().contains(
                    query.toLowerCase(),
                  ) ||
                  restaurant.description.toLowerCase().contains(
                    query.toLowerCase(),
                  );

              final matchesCuisine =
                  cuisine == null ||
                  cuisine.isEmpty ||
                  restaurant.cuisine.toLowerCase().contains(
                    cuisine.toLowerCase(),
                  );

              final matchesPriceRange =
                  priceRange == null ||
                  priceRange.isEmpty ||
                  restaurant.priceRange.contains(priceRange);

              return matchesQuery && matchesCuisine && matchesPriceRange;
            })
            .cast<RestaurantModel>()
            .toList();

        if (limit != null && restaurants.length > limit) {
          restaurants = restaurants.take(limit).toList();
        }
        return (data: restaurants, error: null);
      }

      // Firebase mode - search Firestore
      Query firestoreQuery = _firestore.collection('restaurants');

      // Text search (simplified - in production, use Algolia or similar)
      if (query.isNotEmpty) {
        // This is a basic implementation. For better search, consider using:
        // - Algolia Search
        // - ElasticSearch
        // - Firebase's new full-text search features
        firestoreQuery = firestoreQuery
            .where('name', isGreaterThanOrEqualTo: query)
            .where('name', isLessThanOrEqualTo: query + '\uf8ff');
      }

      if (cuisine != null && cuisine.isNotEmpty) {
        firestoreQuery = firestoreQuery.where('cuisine', isEqualTo: cuisine);
      }

      if (priceRange != null && priceRange.isNotEmpty) {
        firestoreQuery = firestoreQuery.where(
          'priceRange',
          isEqualTo: priceRange,
        );
      }

      if (limit != null) {
        firestoreQuery = firestoreQuery.limit(limit);
      }

      final querySnapshot = await firestoreQuery.get();
      List<RestaurantModel> restaurants = querySnapshot.docs
          .map(
            (doc) => RestaurantModel.fromFirestore(
              doc.data() as Map<String, dynamic>,
              doc.id,
            ),
          )
          .toList();

      // Apply distance filter if coordinates are provided
      if (latitude != null && longitude != null && radiusKm != null) {
        restaurants = restaurants.where((restaurant) {
          final distance = _calculateDistance(
            latitude,
            longitude,
            restaurant.latitude,
            restaurant.longitude,
          );
          return distance <= radiusKm;
        }).toList();
      }

      // In Firebase mode, return the results from Firebase (even if empty)
      return (data: restaurants, error: null);
    } catch (e) {
      return (
        data: null,
        error: ServerFailure('Failed to search restaurants: ${e.toString()}'),
      );
    }
  }

  @override
  Future<Result<RestaurantModel>> getRestaurantById({
    required String restaurantId,
  }) async {
    try {
      // If in mock mode, get restaurant from mock data
      if (_useMockData) {
        final mockRestaurants = MockDataService.getMockRestaurants();
        final restaurant = mockRestaurants.cast<RestaurantModel>().firstWhere(
          (r) => r.id == restaurantId,
          orElse: () => throw Exception('Restaurant not found'),
        );
        return (data: restaurant, error: null);
      }

      // Firebase mode - fetch from Firestore
      final doc = await _firestore
          .collection('restaurants')
          .doc(restaurantId)
          .get();

      if (!doc.exists) {
        return (data: null, error: const ServerFailure('Restaurant not found'));
      }

      final restaurant = RestaurantModel.fromFirestore(doc.data()!, doc.id);
      return (data: restaurant, error: null);
    } catch (e) {
      return (
        data: null,
        error: ServerFailure('Failed to get restaurant: ${e.toString()}'),
      );
    }
  }

  // Helper method to calculate distance between two points
  double _calculateDistance(
    double lat1,
    double lon1,
    double lat2,
    double lon2,
  ) {
    // Simplified distance calculation using Haversine formula
    // In a real app, you might want to use a more robust library
    const double earthRadius = 6371; // Earth's radius in kilometers

    final double dLat = _degreesToRadians(lat2 - lat1);
    final double dLon = _degreesToRadians(lon2 - lon1);

    final double a =
        math.sin(dLat / 2) * math.sin(dLat / 2) +
        math.cos(_degreesToRadians(lat1)) *
            math.cos(_degreesToRadians(lat2)) *
            math.sin(dLon / 2) *
            math.sin(dLon / 2);

    final double c = 2 * math.atan2(math.sqrt(a), math.sqrt(1 - a));
    final double distance = earthRadius * c;

    return distance;
  }

  double _degreesToRadians(double degrees) {
    return degrees * (math.pi / 180);
  }
}
