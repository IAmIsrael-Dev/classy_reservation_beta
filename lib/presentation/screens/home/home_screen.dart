import 'package:flutter/material.dart';
import 'package:classy_reservation_beta/data/dataSources/remote/auth_service.dart';
import 'package:classy_reservation_beta/data/dataSources/remote/restaurant_service.dart';
import 'package:classy_reservation_beta/data/models/user_model.dart';
import 'package:classy_reservation_beta/data/models/restaurant_model.dart';
import 'package:classy_reservation_beta/presentation/theme/app_theme.dart';
import 'package:classy_reservation_beta/presentation/widgets/restaurant_card.dart';
import 'package:classy_reservation_beta/presentation/widgets/quick_action_card.dart';
import 'package:classy_reservation_beta/presentation/screens/restaurant/restaurant_detail_screen.dart';
import 'package:classy_reservation_beta/presentation/screens/search/search_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final _authService = AuthService();
  final _restaurantService = RestaurantService();

  User? _user;
  List<Restaurant> _recommendedRestaurants = [];
  List<Restaurant> _trendingRestaurants = [];
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadData();
  }

  Future<void> _loadData() async {
    setState(() {
      _isLoading = true;
    });

    _user = _authService.currentUser;

    try {
      // Load recommended restaurants based on user preferences
      final allRestaurants = await _restaurantService.getRestaurants();

      _recommendedRestaurants = allRestaurants
          .where(
            (restaurant) =>
                _user?.preferences.cuisines.contains(restaurant.cuisine) ??
                false,
          )
          .take(5)
          .toList();

      if (_recommendedRestaurants.isEmpty) {
        _recommendedRestaurants = allRestaurants.take(5).toList();
      }

      _trendingRestaurants = allRestaurants
          .where((restaurant) => restaurant.isTrending)
          .take(5)
          .toList();
    } catch (e) {
      // Handle error
    } finally {
      setState(() {
        _isLoading = false;
      });
    }
  }

  String _getGreeting() {
    final hour = DateTime.now().hour;
    if (hour < 12) return 'Good morning';
    if (hour < 17) return 'Good afternoon';
    if (hour < 20) return 'Good evening';
    return 'Good night';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.background,
      body: SafeArea(child: _isLoading ? _buildLoadingView() : _buildContent()),
    );
  }

  Widget _buildLoadingView() {
    return const Center(
      child: CircularProgressIndicator(
        valueColor: AlwaysStoppedAnimation<Color>(AppTheme.primary),
      ),
    );
  }

  Widget _buildContent() {
    return CustomScrollView(
      slivers: [
        // Header with greeting and search
        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.all(20.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Greeting and user info
                Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            '${_getGreeting()}, ${_user?.name.split(' ').first ?? 'Guest'}',
                            style: TextStyle(
                              fontSize: 24,
                              fontWeight: FontWeight.bold,
                              color: AppTheme.textPrimary,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            _user?.location ?? 'Seattle, WA',
                            style: TextStyle(
                              fontSize: 16,
                              color: AppTheme.textSecondary,
                            ),
                          ),
                        ],
                      ),
                    ),
                    // User tier badge
                    if (_user != null)
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 6,
                        ),
                        decoration: BoxDecoration(
                          gradient: const LinearGradient(
                            colors: [AppTheme.primary, AppTheme.secondary],
                          ),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const Icon(
                              Icons.star,
                              size: 16,
                              color: Colors.black,
                            ),
                            const SizedBox(width: 4),
                            Text(
                              _user!.tierName,
                              style: const TextStyle(
                                color: Colors.black,
                                fontWeight: FontWeight.bold,
                                fontSize: 12,
                              ),
                            ),
                          ],
                        ),
                      ),
                  ],
                ),

                const SizedBox(height: 24),

                // Search bar
                GestureDetector(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const SearchScreen(),
                      ),
                    );
                  },
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 12,
                    ),
                    decoration: AppTheme.inputDecoration,
                    child: Row(
                      children: [
                        Icon(Icons.search, color: AppTheme.textSecondary),
                        const SizedBox(width: 12),
                        Text(
                          'Search restaurants, cuisines...',
                          style: TextStyle(
                            color: AppTheme.textSecondary,
                            fontSize: 16,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),

        // Quick actions
        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Quick Actions',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: AppTheme.textPrimary,
                  ),
                ),
                const SizedBox(height: 16),
                Row(
                  children: [
                    Expanded(
                      child: QuickActionCard(
                        title: 'Quick Reserve',
                        subtitle: 'Book a table now',
                        icon: Icons.event_available,
                        iconColor: AppTheme.primary,
                        isVertical: true,
                        height: 150,
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => const SearchScreen(),
                            ),
                          );
                        },
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: QuickActionCard(
                        title: 'Trending',
                        subtitle: 'Popular spots',
                        icon: Icons.local_fire_department,
                        iconColor: AppTheme.warning,
                        isVertical: true,
                        height: 150,
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => const SearchScreen(),
                            ),
                          );
                        },
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),

        const SliverToBoxAdapter(child: SizedBox(height: 32)),

        // Recommended for you
        if (_recommendedRestaurants.isNotEmpty) ...[
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20.0),
              child: Text(
                'Recommended for You',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: AppTheme.textPrimary,
                ),
              ),
            ),
          ),

          const SliverToBoxAdapter(child: SizedBox(height: 16)),

          SliverToBoxAdapter(
            child: SizedBox(
              height: 340,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 20),
                itemCount: _recommendedRestaurants.length,
                itemBuilder: (context, index) {
                  final restaurant = _recommendedRestaurants[index];
                  return Padding(
                    padding: EdgeInsets.only(
                      right: index < _recommendedRestaurants.length - 1
                          ? 16
                          : 0,
                    ),
                    child: SizedBox(
                      width: 300,
                      child: RestaurantCard(
                        restaurant: restaurant,
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => RestaurantDetailScreen(
                                restaurantId: restaurant.id,
                              ),
                            ),
                          );
                        },
                        onFavoriteToggle: () {
                          // Handle favorite toggle
                        },
                        showTimeSlots: true,
                        availableTimeSlots: ['6:00 PM', '7:30 PM', '9:00 PM'],
                        onTimeSlotTap: (timeSlot) {
                          // Handle time slot booking
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text(
                                'Booking table for $timeSlot at ${restaurant.name}',
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                  );
                },
              ),
            ),
          ),

          const SliverToBoxAdapter(child: SizedBox(height: 32)),
        ],

        // Trending restaurants
        if (_trendingRestaurants.isNotEmpty) ...[
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20.0),
              child: Row(
                children: [
                  Icon(Icons.trending_up, color: AppTheme.warning, size: 20),
                  const SizedBox(width: 8),
                  Text(
                    'Trending Now',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: AppTheme.textPrimary,
                    ),
                  ),
                ],
              ),
            ),
          ),

          const SliverToBoxAdapter(child: SizedBox(height: 16)),

          SliverList(
            delegate: SliverChildBuilderDelegate((context, index) {
              final restaurant = _trendingRestaurants[index];
              return Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 8,
                ),
                child: RestaurantCard(
                  restaurant: restaurant,
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) =>
                            RestaurantDetailScreen(restaurantId: restaurant.id),
                      ),
                    );
                  },
                  onFavoriteToggle: () {
                    // Handle favorite toggle
                  },
                  showTimeSlots: true,
                  availableTimeSlots: ['6:00 PM', '7:30 PM', '9:00 PM'],
                  onTimeSlotTap: (timeSlot) {
                    // Handle time slot booking
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(
                          'Booking table for $timeSlot at ${restaurant.name}',
                        ),
                      ),
                    );
                  },
                  statusBadgeText: 'Trending',
                  statusBadgeColor: Colors.orange,
                ),
              );
            }, childCount: _trendingRestaurants.length),
          ),
        ],

        const SliverToBoxAdapter(child: SizedBox(height: 32)),
      ],
    );
  }
}
