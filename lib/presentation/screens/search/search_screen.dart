import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/theme/app_theme.dart';
import '../../providers/restaurant_provider.dart';
import '../../widgets/restaurant_card.dart';
import 'search_input_screen.dart';

class SearchScreen extends ConsumerStatefulWidget {
  const SearchScreen({super.key});

  @override
  ConsumerState<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends ConsumerState<SearchScreen> {
  @override
  void initState() {
    super.initState();
    // Load trending restaurants when screen is opened
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref.read(restaurantStateProvider.notifier).loadTrendingRestaurants();
    });
  }

  @override
  Widget build(BuildContext context) {
    final restaurantState = ref.watch(restaurantStateProvider);
    final recentSearches = ref.watch(recentSearchesProvider);

    return Scaffold(
      backgroundColor: AppTheme.backgroundColor,
      appBar: AppBar(
        backgroundColor: AppTheme.backgroundColor,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: AppTheme.onBackgroundColor),
          onPressed: () => Navigator.of(context).pop(),
        ),
        title: const Text(
          'Search',
          style: TextStyle(
            color: AppTheme.onBackgroundColor,
            fontSize: 18,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Search Input
            _buildSearchInput(context),
            const SizedBox(height: 24),

            // Recent Searches Section
            if (recentSearches.isNotEmpty) ...[
              _buildRecentSearches(recentSearches),
              const SizedBox(height: 24),
            ],

            // Trending Restaurants Section
            _buildTrendingRestaurants(restaurantState),
          ],
        ),
      ),
    );
  }

  Widget _buildSearchInput(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.of(context).push(
          MaterialPageRoute(builder: (context) => const SearchInputScreen()),
        );
      },
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
        decoration: BoxDecoration(
          color: AppTheme.surfaceColor,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: AppTheme.dividerColor, width: 1),
        ),
        child: Row(
          children: [
            Icon(Icons.search, color: AppTheme.mutedColor, size: 20),
            const SizedBox(width: 12),
            Text(
              'Search restaurants, cuisines...',
              style: TextStyle(
                fontSize: 16,
                color: AppTheme.mutedColor,
                fontWeight: FontWeight.w400,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildRecentSearches(List<String> recentSearches) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text(
              'Recent Searches',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w600,
                color: AppTheme.onBackgroundColor,
              ),
            ),
            TextButton(
              onPressed: () {
                ref.read(recentSearchesProvider.notifier).clearSearches();
              },
              child: Text(
                'Clear All',
                style: TextStyle(
                  color: AppTheme.primaryColor,
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: recentSearches.take(6).map((search) {
            return GestureDetector(
              onTap: () {
                _performSearch(search);
              },
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 8,
                ),
                decoration: BoxDecoration(
                  color: AppTheme.surfaceColor,
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: AppTheme.dividerColor, width: 1),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(Icons.history, size: 16, color: AppTheme.mutedColor),
                    const SizedBox(width: 6),
                    Text(
                      search,
                      style: TextStyle(
                        fontSize: 14,
                        color: AppTheme.onSurfaceColor,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                    const SizedBox(width: 6),
                    GestureDetector(
                      onTap: () {
                        ref
                            .read(recentSearchesProvider.notifier)
                            .removeSearch(search);
                      },
                      child: Icon(
                        Icons.close,
                        size: 16,
                        color: AppTheme.mutedColor,
                      ),
                    ),
                  ],
                ),
              ),
            );
          }).toList(),
        ),
      ],
    );
  }

  Widget _buildTrendingRestaurants(RestaurantState restaurantState) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Trending Restaurants',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w600,
            color: AppTheme.onBackgroundColor,
          ),
        ),
        const SizedBox(height: 16),

        if (restaurantState.isLoadingTrending)
          _buildLoadingState()
        else if (restaurantState.error != null)
          _buildErrorState(restaurantState.error!)
        else if (restaurantState.trendingRestaurants.isEmpty)
          _buildEmptyState()
        else
          _buildRestaurantsList(restaurantState.trendingRestaurants),
      ],
    );
  }

  Widget _buildLoadingState() {
    return Column(
      children: List.generate(
        3,
        (index) => Container(
          margin: const EdgeInsets.only(bottom: 16),
          height: 120,
          decoration: BoxDecoration(
            color: AppTheme.surfaceColor,
            borderRadius: BorderRadius.circular(12),
          ),
          child: const Center(
            child: CircularProgressIndicator(color: AppTheme.primaryColor),
          ),
        ),
      ),
    );
  }

  Widget _buildErrorState(String error) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: AppTheme.cardColor,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppTheme.dividerColor, width: 1),
      ),
      child: Column(
        children: [
          Icon(Icons.error_outline, size: 48, color: AppTheme.errorColor),
          const SizedBox(height: 12),
          Text(
            'Error loading restaurants',
            style: TextStyle(
              fontSize: 16,
              color: AppTheme.onBackgroundColor,
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            error,
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 14, color: AppTheme.mutedColor),
          ),
          const SizedBox(height: 16),
          ElevatedButton(
            onPressed: () {
              ref
                  .read(restaurantStateProvider.notifier)
                  .loadTrendingRestaurants();
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: AppTheme.primaryColor,
              foregroundColor: AppTheme.onPrimaryColor,
            ),
            child: const Text('Retry'),
          ),
        ],
      ),
    );
  }

  Widget _buildEmptyState() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: AppTheme.cardColor,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppTheme.dividerColor, width: 1),
      ),
      child: Column(
        children: [
          Icon(Icons.restaurant, size: 48, color: AppTheme.mutedColor),
          const SizedBox(height: 12),
          Text(
            'No trending restaurants',
            style: TextStyle(
              fontSize: 16,
              color: AppTheme.mutedColor,
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Check back later for trending restaurants in your area.',
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 14, color: AppTheme.mutedColor),
          ),
        ],
      ),
    );
  }

  Widget _buildRestaurantsList(List<dynamic> restaurants) {
    return Column(
      children: restaurants.map((restaurant) {
        return Padding(
          padding: const EdgeInsets.only(bottom: 16),
          child: RestaurantCard(
            restaurant: restaurant,
            onTap: () {
              // Navigate to restaurant details
            },
          ),
        );
      }).toList(),
    );
  }

  void _performSearch(String query) {
    // Add to recent searches
    ref.read(recentSearchesProvider.notifier).addSearch(query);

    // Navigate to search input screen with the query
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (context) => SearchInputScreen(initialQuery: query),
      ),
    );
  }
}
