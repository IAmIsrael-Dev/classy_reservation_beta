import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/theme/app_theme.dart';
import '../../providers/auth_provider.dart';
import '../../providers/restaurant_provider.dart';
import '../../providers/data_mode_provider.dart';

import '../../widgets/data_mode_toggle.dart';
import '../../widgets/restaurant_card.dart';
import '../search/search_screen.dart';
import '../restaurant/restaurant_detail_screen.dart';

class HomeScreen extends ConsumerStatefulWidget {
  const HomeScreen({super.key});

  @override
  ConsumerState<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends ConsumerState<HomeScreen> {
  @override
  void initState() {
    super.initState();
    // Load restaurants when screen initializes
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref.read(restaurantStateProvider.notifier).loadRestaurants(limit: 6);
      ref
          .read(restaurantStateProvider.notifier)
          .loadTrendingRestaurants(limit: 4);
    });
  }

  @override
  Widget build(BuildContext context) {
    final authState = ref.watch(authStateProvider);
    final restaurantState = ref.watch(restaurantStateProvider);
    final user = authState.user;

    return Scaffold(
      backgroundColor: AppTheme.backgroundColor,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Data Mode Toggle (Compact)
              Row(
                children: [
                  const Spacer(),
                  const DataModeToggle(isCompact: true),
                ],
              ),
              const SizedBox(height: 16),

              // Hero Section with Dynamic Gradient
              _buildHeroSection(user),
              const SizedBox(height: 24),

              // Search Box
              _buildSearchBox(context),
              const SizedBox(height: 24),

              // Featured Restaurants Section
              _buildFeaturedRestaurants(restaurantState),
              const SizedBox(height: 24),

              // Trending Restaurants Section
              _buildTrendingRestaurants(restaurantState),
              const SizedBox(height: 24),

              // Recent Activity Section
              if (user != null) ...[
                _buildRecentActivity(user),
                const SizedBox(height: 24),
              ],

              // Personalized Offers
              if (user != null) ...[_buildPersonalizedOffers(user)],
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeroSection(user) {
    final timeGreeting = _getTimeBasedGreeting();
    final userStats = user?.stats;

    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        gradient: timeGreeting['gradient'] as LinearGradient,
      ),
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          color: timeGreeting['overlay'] as Color,
        ),
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header with greeting and weather
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Icon(
                            timeGreeting['icon'] as IconData,
                            color: Colors.white.withOpacity(0.9),
                            size: 20,
                          ),
                          const SizedBox(width: 8),
                          Text(
                            "${timeGreeting['greeting']}, ${user?.name.split(' ').first ?? 'Guest'}!",
                            style: TextStyle(
                              color: Colors.white.withOpacity(0.9),
                              fontSize: 16,
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      const Text(
                        'Ready for your next culinary adventure?',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 24,
                          fontWeight: FontWeight.w600,
                          height: 1.2,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        'Discover amazing restaurants in Downtown Seattle',
                        style: TextStyle(
                          color: Colors.white.withOpacity(0.8),
                          fontSize: 14,
                        ),
                      ),
                    ],
                  ),
                ),
                // Weather Info
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          Icons.wb_sunny_outlined,
                          color: Colors.white.withOpacity(0.9),
                          size: 16,
                        ),
                        const SizedBox(width: 4),
                        const Text(
                          '72°F',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 14,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 2),
                    Text(
                      'Perfect for dining!',
                      style: TextStyle(
                        color: Colors.white.withOpacity(0.7),
                        fontSize: 12,
                      ),
                    ),
                  ],
                ),
              ],
            ),

            const SizedBox(height: 20),

            // Stats Cards
            if (user != null && userStats != null)
              Row(
                children: [
                  Expanded(
                    child: _buildStatCard(
                      'Points',
                      userStats.rewardPoints.toString(),
                      Icons.stars_rounded,
                      Colors.yellow.shade300,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: _buildStatCard(
                      'Status',
                      userStats.membershipTier,
                      Icons.diamond_outlined,
                      Colors.yellow.shade300,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: _buildStatCard(
                      'Streak',
                      '${userStats.currentStreak} days',
                      Icons.local_fire_department_rounded,
                      Colors.orange.shade300,
                    ),
                  ),
                ],
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildStatCard(
    String label,
    String value,
    IconData icon,
    Color iconColor,
  ) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.15),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: Colors.white.withOpacity(0.2), width: 0.5),
      ),
      child: Column(
        children: [
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(icon, color: iconColor, size: 16),
              const SizedBox(width: 4),
              Text(
                label,
                style: TextStyle(
                  color: Colors.white.withOpacity(0.8),
                  fontSize: 10,
                  fontWeight: FontWeight.w400,
                ),
              ),
            ],
          ),
          const SizedBox(height: 4),
          Text(
            value,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 18,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSearchBox(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.of(
          context,
        ).push(MaterialPageRoute(builder: (context) => const SearchScreen()));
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
              'Search for restaurants...',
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

  Widget _buildRecentActivity(user) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Recent Activity',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w600,
            color: AppTheme.onBackgroundColor,
          ),
        ),
        const SizedBox(height: 16),
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: AppTheme.cardColor,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: AppTheme.dividerColor, width: 1),
          ),
          child: Column(
            children: [
              Icon(
                Icons.restaurant_menu,
                size: 48,
                color: AppTheme.primaryColor.withOpacity(0.7),
              ),
              const SizedBox(height: 12),
              Text(
                'Welcome back!',
                style: TextStyle(
                  fontSize: 16,
                  color: AppTheme.onBackgroundColor,
                  fontWeight: FontWeight.w500,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                'Book your next dining experience and start building your streak.',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 14, color: AppTheme.mutedColor),
              ),
              const SizedBox(height: 16),
              ElevatedButton(
                onPressed: () {
                  Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (context) => const SearchScreen(),
                    ),
                  );
                },
                child: const Text('Find Restaurants'),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildPersonalizedOffers(user) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Just for You',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w600,
            color: AppTheme.onBackgroundColor,
          ),
        ),
        const SizedBox(height: 16),
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                AppTheme.primaryColor.withOpacity(0.1),
                AppTheme.secondaryColor.withOpacity(0.1),
              ],
            ),
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: AppTheme.primaryColor.withOpacity(0.3),
              width: 1,
            ),
          ),
          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: AppTheme.primaryColor.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Icon(
                  Icons.local_offer,
                  color: AppTheme.primaryColor,
                  size: 24,
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Special Offers Available',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: AppTheme.onBackgroundColor,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'Exclusive deals based on your preferences',
                      style: TextStyle(
                        fontSize: 14,
                        color: AppTheme.mutedColor,
                      ),
                    ),
                  ],
                ),
              ),
              Icon(
                Icons.arrow_forward_ios,
                color: AppTheme.primaryColor,
                size: 16,
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildFeaturedRestaurants(RestaurantState restaurantState) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text(
              'Featured Restaurants',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w600,
                color: AppTheme.onBackgroundColor,
              ),
            ),
            TextButton(
              onPressed: () {
                Navigator.of(context).push(
                  MaterialPageRoute(builder: (context) => const SearchScreen()),
                );
              },
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    'View All',
                    style: TextStyle(
                      color: AppTheme.primaryColor,
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  const SizedBox(width: 4),
                  Icon(
                    Icons.arrow_forward_ios,
                    color: AppTheme.primaryColor,
                    size: 12,
                  ),
                ],
              ),
            ),
          ],
        ),
        const SizedBox(height: 16),

        if (restaurantState.isLoadingRestaurants)
          _buildRestaurantLoadingState()
        else if (restaurantState.error != null)
          _buildRestaurantErrorState(restaurantState.error!, () {
            ref
                .read(restaurantStateProvider.notifier)
                .loadRestaurants(limit: 6);
          })
        else if (restaurantState.restaurants.isEmpty)
          _buildRestaurantEmptyState()
        else
          _buildRestaurantVerticalList(
            restaurantState.restaurants.take(6).toList(),
          ),
      ],
    );
  }

  Widget _buildTrendingRestaurants(RestaurantState restaurantState) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              children: [
                Icon(Icons.trending_up, color: Colors.orange, size: 20),
                const SizedBox(width: 8),
                const Text(
                  'Trending Now',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                    color: AppTheme.onBackgroundColor,
                  ),
                ),
              ],
            ),
            TextButton(
              onPressed: () {
                Navigator.of(context).push(
                  MaterialPageRoute(builder: (context) => const SearchScreen()),
                );
              },
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    'View All',
                    style: TextStyle(
                      color: AppTheme.primaryColor,
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  const SizedBox(width: 4),
                  Icon(
                    Icons.arrow_forward_ios,
                    color: AppTheme.primaryColor,
                    size: 12,
                  ),
                ],
              ),
            ),
          ],
        ),
        const SizedBox(height: 16),

        if (restaurantState.isLoadingTrending)
          _buildRestaurantLoadingState()
        else if (restaurantState.error != null)
          _buildRestaurantErrorState(restaurantState.error!, () {
            ref
                .read(restaurantStateProvider.notifier)
                .loadTrendingRestaurants(limit: 4);
          })
        else if (restaurantState.trendingRestaurants.isEmpty)
          _buildRestaurantEmptyState()
        else
          _buildRestaurantVerticalList(
            restaurantState.trendingRestaurants.take(4).toList(),
          ),
      ],
    );
  }

  Widget _buildRestaurantVerticalList(List<dynamic> restaurants) {
    return Column(
      children: restaurants.map((restaurant) {
        return Padding(
          padding: const EdgeInsets.only(bottom: 16),
          child: RestaurantCard(
            restaurant: restaurant,
            onTap: () {
              Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (context) =>
                      RestaurantDetailScreen(restaurantId: restaurant.id),
                ),
              );
            },
          ),
        );
      }).toList(),
    );
  }

  Widget _buildRestaurantLoadingState() {
    return Column(
      children: List.generate(
        3,
        (index) => Container(
          margin: const EdgeInsets.only(bottom: 16),
          height: 120,
          width: double.infinity,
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

  Widget _buildRestaurantErrorState(String error, VoidCallback onRetry) {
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
          Icon(Icons.error_outline, color: AppTheme.errorColor, size: 48),
          const SizedBox(height: 16),
          Text(
            'Failed to load restaurants',
            style: TextStyle(
              fontSize: 16,
              color: AppTheme.onBackgroundColor,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Please check your connection and try again',
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 14, color: AppTheme.mutedColor),
          ),
          const SizedBox(height: 16),
          ElevatedButton(
            onPressed: onRetry,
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

  Widget _buildRestaurantEmptyState() {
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
          Icon(Icons.restaurant_menu, color: AppTheme.mutedColor, size: 48),
          const SizedBox(height: 16),
          Text(
            'No restaurants available',
            style: TextStyle(
              fontSize: 16,
              color: AppTheme.onBackgroundColor,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Check back later or try searching for restaurants in your area.',
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 14, color: AppTheme.mutedColor),
          ),
        ],
      ),
    );
  }

  Map<String, dynamic> _getTimeBasedGreeting() {
    final hour = DateTime.now().hour;

    if (hour < 12) {
      return {
        'greeting': 'Good morning',
        'icon': Icons.wb_sunny_outlined,
        'gradient': const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            Color(0xFFF59E0B), // amber-500
            Color(0xFFF97316), // orange-500
            Color(0xFFFBBF24), // yellow-400
          ],
        ),
        'overlay': Colors.black.withOpacity(0.25),
      };
    } else if (hour < 17) {
      return {
        'greeting': 'Good afternoon',
        'icon': Icons.wb_sunny,
        'gradient': const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            Color(0xFF3B82F6), // blue-500
            Color(0xFF2563EB), // blue-600
            Color(0xFF1E40AF), // blue-800
          ],
        ),
        'overlay': Colors.black.withOpacity(0.30),
      };
    } else if (hour < 20) {
      return {
        'greeting': 'Good evening',
        'icon': Icons.wb_twilight,
        'gradient': const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            Color(0xFFF97316), // orange-500
            Color(0xFFEF4444), // red-500
            Color(0xFF9333EA), // purple-600
          ],
        ),
        'overlay': Colors.black.withOpacity(0.25),
      };
    } else {
      return {
        'greeting': 'Good night',
        'icon': Icons.nightlight_round,
        'gradient': const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            Color(0xFF312E81), // indigo-900
            Color(0xFF581C87), // purple-900
            Color(0xFF000000), // black
          ],
        ),
        'overlay': Colors.black.withOpacity(0.40),
      };
    }
  }
}
