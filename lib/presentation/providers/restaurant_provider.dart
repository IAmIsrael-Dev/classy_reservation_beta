import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../domain/entities/restaurant.dart';
import '../../domain/usecases/restaurants/get_restaurants.dart';
import '../../domain/usecases/restaurants/get_trending_restaurants.dart';
import '../../domain/usecases/restaurants/search_restaurants.dart';
import '../../core/usecase/usecase.dart';
import '../../core/error/failures.dart';
import '../../data/datasources/local/local_storage_service.dart';
import '../../data/datasources/local/mock_data_service.dart';
import '../../core/providers/repository_providers.dart';
import 'data_mode_provider.dart';

// Providers for use cases
final getRestaurantsProvider = Provider<GetRestaurants>((ref) {
  final restaurantRepository = ref.read(restaurantRepositoryProvider);
  return GetRestaurants(restaurantRepository);
});

final getTrendingRestaurantsProvider = Provider<GetTrendingRestaurants>((ref) {
  final restaurantRepository = ref.read(restaurantRepositoryProvider);
  return GetTrendingRestaurants(restaurantRepository);
});

final searchRestaurantsProvider = Provider<SearchRestaurants>((ref) {
  final restaurantRepository = ref.read(restaurantRepositoryProvider);
  return SearchRestaurants(restaurantRepository);
});

// Restaurant state provider
final restaurantStateProvider =
    StateNotifierProvider<RestaurantNotifier, RestaurantState>((ref) {
      final getRestaurants = ref.read(getRestaurantsProvider);
      final getTrendingRestaurants = ref.read(getTrendingRestaurantsProvider);
      final searchRestaurants = ref.read(searchRestaurantsProvider);

      final notifier = RestaurantNotifier(
        getRestaurants: getRestaurants,
        getTrendingRestaurants: getTrendingRestaurants,
        searchRestaurants: searchRestaurants,
      );

      // Listen to data mode changes
      ref.listen(dataModeProvider, (previous, next) {
        if (previous != next) {
          // Reload data when data mode changes
          notifier.loadRestaurants(limit: 6);
          notifier.loadTrendingRestaurants(limit: 4);
        }
      });

      return notifier;
    });

// Trending restaurants provider
final trendingRestaurantsProvider = FutureProvider<List<Restaurant>>((
  ref,
) async {
  final getTrendingRestaurants = ref.read(getTrendingRestaurantsProvider);
  final result = await getTrendingRestaurants(
    const GetTrendingRestaurantsParams(limit: 10),
  );

  if (result.error != null) {
    throw Exception(result.error!.toString());
  }

  return result.data ?? [];
});

// Recent searches provider
final recentSearchesProvider =
    StateNotifierProvider<RecentSearchesNotifier, List<String>>((ref) {
      final localStorageService = ref.read(localStorageServiceProvider);
      // For now, use a default user ID. In a real app, this would come from auth state
      const defaultUserId = 'default_user';
      return RecentSearchesNotifier(localStorageService, defaultUserId);
    });

class RestaurantState {
  final List<Restaurant> restaurants;
  final List<Restaurant> trendingRestaurants;
  final List<Restaurant> searchResults;
  final bool isLoadingRestaurants;
  final bool isLoadingTrending;
  final bool isSearching;
  final String? error;
  final String currentSearchQuery;

  const RestaurantState({
    this.restaurants = const [],
    this.trendingRestaurants = const [],
    this.searchResults = const [],
    this.isLoadingRestaurants = false,
    this.isLoadingTrending = false,
    this.isSearching = false,
    this.error,
    this.currentSearchQuery = '',
  });

  RestaurantState copyWith({
    List<Restaurant>? restaurants,
    List<Restaurant>? trendingRestaurants,
    List<Restaurant>? searchResults,
    bool? isLoadingRestaurants,
    bool? isLoadingTrending,
    bool? isSearching,
    String? error,
    String? currentSearchQuery,
  }) {
    return RestaurantState(
      restaurants: restaurants ?? this.restaurants,
      trendingRestaurants: trendingRestaurants ?? this.trendingRestaurants,
      searchResults: searchResults ?? this.searchResults,
      isLoadingRestaurants: isLoadingRestaurants ?? this.isLoadingRestaurants,
      isLoadingTrending: isLoadingTrending ?? this.isLoadingTrending,
      isSearching: isSearching ?? this.isSearching,
      error: error,
      currentSearchQuery: currentSearchQuery ?? this.currentSearchQuery,
    );
  }
}

class RestaurantNotifier extends StateNotifier<RestaurantState> {
  final GetRestaurants _getRestaurants;
  final GetTrendingRestaurants _getTrendingRestaurants;
  final SearchRestaurants _searchRestaurants;

  RestaurantNotifier({
    required GetRestaurants getRestaurants,
    required GetTrendingRestaurants getTrendingRestaurants,
    required SearchRestaurants searchRestaurants,
  }) : _getRestaurants = getRestaurants,
       _getTrendingRestaurants = getTrendingRestaurants,
       _searchRestaurants = searchRestaurants,
       super(const RestaurantState()) {
    loadTrendingRestaurants();
  }

  Future<void> loadRestaurants({int? limit, String? lastDocumentId}) async {
    state = state.copyWith(isLoadingRestaurants: true, error: null);

    final result = await _getRestaurants(
      GetRestaurantsParams(limit: limit, lastDocumentId: lastDocumentId),
    );

    if (result.error != null) {
      state = state.copyWith(
        isLoadingRestaurants: false,
        error: _getErrorMessage(result.error!),
      );
    } else {
      final newRestaurants = result.data ?? [];
      final updatedRestaurants = lastDocumentId == null
          ? newRestaurants
          : [...state.restaurants, ...newRestaurants];

      state = state.copyWith(
        restaurants: updatedRestaurants,
        isLoadingRestaurants: false,
        error: null,
      );
    }
  }

  Future<void> loadTrendingRestaurants({int? limit}) async {
    state = state.copyWith(isLoadingTrending: true, error: null);

    final result = await _getTrendingRestaurants(
      GetTrendingRestaurantsParams(limit: limit ?? 10),
    );

    if (result.error != null) {
      state = state.copyWith(
        isLoadingTrending: false,
        error: _getErrorMessage(result.error!),
      );
    } else {
      state = state.copyWith(
        trendingRestaurants: result.data ?? [],
        isLoadingTrending: false,
        error: null,
      );
    }
  }

  Future<void> searchRestaurants({
    required String query,
    String? cuisine,
    String? priceRange,
    double? latitude,
    double? longitude,
    double? radiusKm,
    int? limit,
  }) async {
    if (query.trim().isEmpty) {
      state = state.copyWith(
        searchResults: [],
        currentSearchQuery: '',
        isSearching: false,
      );
      return;
    }

    state = state.copyWith(
      isSearching: true,
      error: null,
      currentSearchQuery: query,
    );

    final result = await _searchRestaurants(
      SearchRestaurantsParams(
        query: query,
        cuisine: cuisine,
        priceRange: priceRange,
        latitude: latitude,
        longitude: longitude,
        radiusKm: radiusKm,
        limit: limit ?? 20,
      ),
    );

    if (result.error != null) {
      state = state.copyWith(
        isSearching: false,
        error: _getErrorMessage(result.error!),
      );
    } else {
      state = state.copyWith(
        searchResults: result.data ?? [],
        isSearching: false,
        error: null,
      );
    }
  }

  void clearSearchResults() {
    state = state.copyWith(
      searchResults: [],
      currentSearchQuery: '',
      isSearching: false,
    );
  }

  void clearError() {
    state = state.copyWith(error: null);
  }

  String _getErrorMessage(Failure failure) {
    if (failure is ServerFailure) {
      return failure.message;
    } else if (failure is NetworkFailure) {
      return 'Network error. Please check your connection.';
    } else if (failure is CacheFailure) {
      return failure.message;
    } else {
      return 'An unexpected error occurred.';
    }
  }
}

class RecentSearchesNotifier extends StateNotifier<List<String>> {
  final LocalStorageService _localStorageService;
  final String _userId;

  RecentSearchesNotifier(this._localStorageService, this._userId) : super([]) {
    _loadRecentSearches();
  }

  Future<void> _loadRecentSearches() async {
    try {
      final searches = await _localStorageService.getRecentSearches(_userId);
      state = searches;
    } catch (e) {
      // If loading fails, use mock data
      state = MockDataService.getMockRecentSearches();
    }
  }

  Future<void> addSearch(String query) async {
    if (query.trim().isEmpty) return;

    try {
      await _localStorageService.addToRecentSearches(_userId, query);
      await _loadRecentSearches();
    } catch (e) {
      // Fallback to in-memory update
      final updatedSearches = [
        query,
        ...state.where((search) => search != query),
      ];

      // Keep only the most recent 10 searches
      if (updatedSearches.length > 10) {
        updatedSearches.removeRange(10, updatedSearches.length);
      }

      state = updatedSearches;
    }
  }

  Future<void> clearSearches() async {
    try {
      await _localStorageService.clearRecentSearches(_userId);
      state = [];
    } catch (e) {
      state = [];
    }
  }

  void removeSearch(String query) {
    state = state.where((search) => search != query).toList();
  }
}
