import 'package:flutter/material.dart';
import 'package:classy_reservation_beta/presentation/theme/app_theme.dart';
import 'package:classy_reservation_beta/data/models/restaurant_model.dart';
import 'package:classy_reservation_beta/data/dataSources/remote/restaurant_service.dart';
import 'package:classy_reservation_beta/presentation/widgets/restaurant_card.dart';
import 'package:classy_reservation_beta/presentation/screens/restaurant/restaurant_detail_screen.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final TextEditingController _searchController = TextEditingController();
  final RestaurantService _restaurantService = RestaurantService();
  List<Restaurant> _restaurants = [];
  List<Restaurant> _filteredRestaurants = [];
  bool _isLoading = true;
  String _selectedFilter = 'All';

  final List<String> _filters = [
    'All',
    'Near Me',
    'Open Now',
    'Top Rated',
    'Deals',
  ];

  @override
  void initState() {
    super.initState();
    _loadRestaurants();
    _searchController.addListener(_onSearchChanged);
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _loadRestaurants() async {
    try {
      final restaurants = await _restaurantService.getRestaurants();
      setState(() {
        _restaurants = restaurants;
        _filteredRestaurants = restaurants;
        _isLoading = false;
      });
    } catch (e) {
      setState(() {
        _isLoading = false;
      });
    }
  }

  void _onSearchChanged() {
    final query = _searchController.text.toLowerCase();
    setState(() {
      if (query.isEmpty) {
        _applyCurrentFilter();
      } else {
        _filteredRestaurants = _restaurants.where((restaurant) {
          return restaurant.name.toLowerCase().contains(query) ||
              restaurant.cuisine.toLowerCase().contains(query);
        }).toList();
        _applyCurrentFilterToResults();
      }
    });
  }

  void _onFilterChanged(String filter) {
    setState(() {
      _selectedFilter = filter;
      _applyCurrentFilter();
    });
  }

  void _applyCurrentFilter() {
    List<Restaurant> baseList = _searchController.text.isEmpty
        ? _restaurants
        : _restaurants.where((restaurant) {
            final query = _searchController.text.toLowerCase();
            return restaurant.name.toLowerCase().contains(query) ||
                restaurant.cuisine.toLowerCase().contains(query);
          }).toList();

    _applyFilterToList(baseList);
  }

  void _applyCurrentFilterToResults() {
    _applyFilterToList(_filteredRestaurants);
  }

  void _applyFilterToList(List<Restaurant> sourceList) {
    switch (_selectedFilter) {
      case 'Open Now':
        _filteredRestaurants = sourceList.where((r) => r.isOpen).toList();
        break;
      case 'Top Rated':
        _filteredRestaurants = sourceList
            .where((r) => r.rating >= 4.5)
            .toList();
        break;
      case 'Deals':
        _filteredRestaurants = sourceList.where((r) => r.hasDeals).toList();
        break;
      case 'Near Me':
        // Sort by distance (assuming distance string format like "0.5 mi")
        _filteredRestaurants = List.from(sourceList);
        _filteredRestaurants.sort((a, b) {
          double getDistanceValue(String distance) {
            final parts = distance.split(' ');
            return double.tryParse(parts[0]) ?? 999.0;
          }

          return getDistanceValue(
            a.distance,
          ).compareTo(getDistanceValue(b.distance));
        });
        break;
      default:
        _filteredRestaurants = sourceList;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.background,
      appBar: AppBar(
        backgroundColor: AppTheme.surface,
        foregroundColor: AppTheme.textPrimary,
        elevation: 0,
        title: Text(
          'Search Restaurants',
          style: TextStyle(
            color: AppTheme.textPrimary,
            fontSize: 18,
            fontWeight: FontWeight.w600,
          ),
        ),
        centerTitle: true,
      ),
      body: Column(
        children: [
          // Search Header
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: AppTheme.surface,
              border: Border(
                bottom: BorderSide(
                  color: AppTheme.divider.withOpacity(0.3),
                  width: 0.5,
                ),
              ),
            ),
            child: Column(
              children: [
                // Search Bar
                Container(
                  height: 48,
                  decoration: AppTheme.inputDecoration,
                  child: TextField(
                    controller: _searchController,
                    style: TextStyle(color: AppTheme.textPrimary, fontSize: 16),
                    decoration: InputDecoration(
                      hintText: 'Search restaurants, cuisines...',
                      hintStyle: TextStyle(
                        color: AppTheme.textSecondary,
                        fontSize: 16,
                      ),
                      prefixIcon: Icon(
                        Icons.search,
                        color: AppTheme.textSecondary,
                        size: 20,
                      ),
                      suffixIcon: _searchController.text.isNotEmpty
                          ? IconButton(
                              icon: Icon(
                                Icons.clear,
                                color: AppTheme.textSecondary,
                                size: 20,
                              ),
                              onPressed: () {
                                _searchController.clear();
                              },
                            )
                          : IconButton(
                              icon: Icon(
                                Icons.mic,
                                color: AppTheme.textSecondary,
                                size: 20,
                              ),
                              onPressed: () {
                                // Voice search functionality
                              },
                            ),
                      border: InputBorder.none,
                      contentPadding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 12,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 12),
                // Filter Tags
                SizedBox(
                  height: 36,
                  child: ListView.builder(
                    scrollDirection: Axis.horizontal,
                    itemCount: _filters.length,
                    itemBuilder: (context, index) {
                      final filter = _filters[index];
                      final isSelected = filter == _selectedFilter;
                      return Padding(
                        padding: EdgeInsets.only(
                          right: index < _filters.length - 1 ? 8 : 0,
                        ),
                        child: FilterChip(
                          label: Text(
                            filter,
                            style: TextStyle(
                              color: isSelected
                                  ? AppTheme.primary
                                  : AppTheme.textSecondary,
                              fontSize: 14,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                          selected: isSelected,
                          onSelected: (_) => _onFilterChanged(filter),
                          backgroundColor: Colors.transparent,
                          selectedColor: AppTheme.primary.withOpacity(0.1),
                          side: BorderSide(
                            color: isSelected
                                ? AppTheme.primary.withOpacity(0.3)
                                : AppTheme.divider.withOpacity(0.3),
                            width: 1,
                          ),
                          showCheckmark: false,
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
          // Results Header
          Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Text(
                    _searchController.text.isEmpty
                        ? 'Perfect for You'
                        : 'Results for "${_searchController.text}"',
                    style: TextStyle(
                      color: AppTheme.textPrimary,
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                const SizedBox(width: 8),
                Row(
                  children: [
                    Icon(
                      Icons.bar_chart,
                      color: AppTheme.textSecondary,
                      size: 14,
                    ),
                    const SizedBox(width: 4),
                    Text(
                      '${_filteredRestaurants.length} found',
                      style: TextStyle(
                        color: AppTheme.textSecondary,
                        fontSize: 14,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          // Restaurant List
          Expanded(
            child: _isLoading
                ? const Center(child: CircularProgressIndicator())
                : _filteredRestaurants.isEmpty
                ? _buildNoResultsState()
                : ListView.builder(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    itemCount: _filteredRestaurants.length,
                    itemBuilder: (context, index) {
                      final restaurant = _filteredRestaurants[index];
                      return Padding(
                        padding: const EdgeInsets.only(bottom: 12),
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
                          onFavoriteToggle: () async {
                            try {
                              await _restaurantService.toggleFavorite(
                                restaurant.id,
                              );
                              setState(() {
                                restaurant.isFavorite = !restaurant.isFavorite;
                              });
                            } catch (e) {
                              // Handle error
                            }
                          },
                          showTimeSlots: true,
                          availableTimeSlots: ['6:00 PM', '7:30 PM', '9:00 PM'],
                          onTimeSlotTap: (timeSlot) {
                            _showBookingDialog(restaurant, timeSlot);
                          },
                          statusBadgeText: restaurant.hasDeals
                              ? 'Special Deal'
                              : null,
                          statusBadgeColor: restaurant.hasDeals
                              ? AppTheme.secondary
                              : null,
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }

  void _showBookingDialog(Restaurant restaurant, String timeSlot) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Quick Booking'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Restaurant: ${restaurant.name}'),
            const SizedBox(height: 8),
            Text('Time: $timeSlot'),
            const SizedBox(height: 8),
            const Text('Party size: 2 guests'),
            const SizedBox(height: 8),
            const Text('Date: Today'),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(
                    'Table booked for $timeSlot at ${restaurant.name}!',
                  ),
                  backgroundColor: Colors.green,
                ),
              );
            },
            child: const Text('Book Now'),
          ),
        ],
      ),
    );
  }

  Widget _buildNoResultsState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.search_off, color: AppTheme.textSecondary, size: 64),
          const SizedBox(height: 16),
          Text(
            'No restaurants found',
            style: TextStyle(
              color: AppTheme.textPrimary,
              fontSize: 18,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            _searchController.text.isEmpty
                ? 'Try adjusting your filters'
                : 'Try a different search term or filters',
            style: TextStyle(color: AppTheme.textSecondary, fontSize: 14),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 24),
          ElevatedButton(
            onPressed: () {
              _searchController.clear();
              _onFilterChanged('All');
            },
            child: const Text('Clear Search'),
          ),
        ],
      ),
    );
  }
}
