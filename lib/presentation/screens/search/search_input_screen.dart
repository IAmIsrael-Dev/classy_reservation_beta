import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/theme/app_theme.dart';
import '../../providers/restaurant_provider.dart';
import '../../widgets/restaurant_card.dart';

class SearchInputScreen extends ConsumerStatefulWidget {
  final String? initialQuery;

  const SearchInputScreen({super.key, this.initialQuery});

  @override
  ConsumerState<SearchInputScreen> createState() => _SearchInputScreenState();
}

class _SearchInputScreenState extends ConsumerState<SearchInputScreen> {
  late TextEditingController _searchController;
  late FocusNode _searchFocusNode;

  @override
  void initState() {
    super.initState();
    _searchController = TextEditingController(text: widget.initialQuery ?? '');
    _searchFocusNode = FocusNode();

    // Auto-focus and perform search if initial query is provided
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _searchFocusNode.requestFocus();
      if (widget.initialQuery != null && widget.initialQuery!.isNotEmpty) {
        _performSearch(widget.initialQuery!);
      }
    });
  }

  @override
  void dispose() {
    _searchController.dispose();
    _searchFocusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final restaurantState = ref.watch(restaurantStateProvider);

    return Scaffold(
      backgroundColor: AppTheme.backgroundColor,
      appBar: AppBar(
        backgroundColor: AppTheme.backgroundColor,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: AppTheme.onBackgroundColor),
          onPressed: () => Navigator.of(context).pop(),
        ),
        title: _buildSearchInput(),
      ),
      body: Column(
        children: [
          // Search filters (optional)
          if (restaurantState.currentSearchQuery.isNotEmpty)
            _buildSearchFilters(),

          // Search results
          Expanded(child: _buildSearchResults(restaurantState)),
        ],
      ),
    );
  }

  Widget _buildSearchInput() {
    return Container(
      height: 40,
      decoration: BoxDecoration(
        color: AppTheme.surfaceColor,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppTheme.dividerColor, width: 1),
      ),
      child: TextField(
        controller: _searchController,
        focusNode: _searchFocusNode,
        style: const TextStyle(color: AppTheme.onSurfaceColor, fontSize: 16),
        decoration: InputDecoration(
          hintText: 'Search restaurants, cuisines...',
          hintStyle: TextStyle(color: AppTheme.mutedColor, fontSize: 16),
          prefixIcon: Icon(Icons.search, color: AppTheme.mutedColor, size: 20),
          suffixIcon: _searchController.text.isNotEmpty
              ? IconButton(
                  icon: Icon(Icons.clear, color: AppTheme.mutedColor, size: 20),
                  onPressed: () {
                    _searchController.clear();
                    ref
                        .read(restaurantStateProvider.notifier)
                        .clearSearchResults();
                  },
                )
              : null,
          border: InputBorder.none,
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 16,
            vertical: 10,
          ),
        ),
        onChanged: (value) {
          setState(() {});
          if (value.trim().isNotEmpty) {
            _debounceSearch(value);
          } else {
            ref.read(restaurantStateProvider.notifier).clearSearchResults();
          }
        },
        onSubmitted: (value) {
          if (value.trim().isNotEmpty) {
            _performSearch(value);
          }
        },
      ),
    );
  }

  Widget _buildSearchFilters() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Row(
          children: [
            _buildFilterChip('All', true),
            const SizedBox(width: 8),
            _buildFilterChip('Italian', false),
            const SizedBox(width: 8),
            _buildFilterChip('Asian', false),
            const SizedBox(width: 8),
            _buildFilterChip('American', false),
            const SizedBox(width: 8),
            _buildFilterChip('Mexican', false),
            const SizedBox(width: 8),
            _buildFilterChip('\$', false),
            const SizedBox(width: 8),
            _buildFilterChip('\$\$', false),
            const SizedBox(width: 8),
            _buildFilterChip('\$\$\$', false),
          ],
        ),
      ),
    );
  }

  Widget _buildFilterChip(String label, bool isSelected) {
    return GestureDetector(
      onTap: () {
        // Handle filter selection
      },
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
        decoration: BoxDecoration(
          color: isSelected ? AppTheme.primaryColor : AppTheme.surfaceColor,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: isSelected ? AppTheme.primaryColor : AppTheme.dividerColor,
            width: 1,
          ),
        ),
        child: Text(
          label,
          style: TextStyle(
            fontSize: 14,
            color: isSelected
                ? AppTheme.onPrimaryColor
                : AppTheme.onSurfaceColor,
            fontWeight: FontWeight.w500,
          ),
        ),
      ),
    );
  }

  Widget _buildSearchResults(RestaurantState restaurantState) {
    if (restaurantState.currentSearchQuery.isEmpty) {
      return _buildEmptySearchState();
    }

    if (restaurantState.isSearching) {
      return _buildLoadingState();
    }

    if (restaurantState.error != null) {
      return _buildErrorState(restaurantState.error!);
    }

    if (restaurantState.searchResults.isEmpty) {
      return _buildNoResultsState(restaurantState.currentSearchQuery);
    }

    return _buildResultsList(restaurantState.searchResults);
  }

  Widget _buildEmptySearchState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.search, size: 64, color: AppTheme.mutedColor),
          const SizedBox(height: 16),
          Text(
            'Start typing to search',
            style: TextStyle(
              fontSize: 18,
              color: AppTheme.mutedColor,
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Find restaurants, cuisines, and more',
            style: TextStyle(fontSize: 14, color: AppTheme.mutedColor),
          ),
        ],
      ),
    );
  }

  Widget _buildLoadingState() {
    return const Center(
      child: CircularProgressIndicator(color: AppTheme.primaryColor),
    );
  }

  Widget _buildErrorState(String error) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.error_outline, size: 64, color: AppTheme.errorColor),
            const SizedBox(height: 16),
            Text(
              'Search failed',
              style: TextStyle(
                fontSize: 18,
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
                if (_searchController.text.isNotEmpty) {
                  _performSearch(_searchController.text);
                }
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: AppTheme.primaryColor,
                foregroundColor: AppTheme.onPrimaryColor,
              ),
              child: const Text('Retry'),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildNoResultsState(String query) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.search_off, size: 64, color: AppTheme.mutedColor),
            const SizedBox(height: 16),
            Text(
              'No results found',
              style: TextStyle(
                fontSize: 18,
                color: AppTheme.onBackgroundColor,
                fontWeight: FontWeight.w500,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'Try searching for "$query" with different keywords',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 14, color: AppTheme.mutedColor),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildResultsList(List<dynamic> restaurants) {
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: restaurants.length,
      itemBuilder: (context, index) {
        final restaurant = restaurants[index];
        return Padding(
          padding: const EdgeInsets.only(bottom: 16),
          child: RestaurantCard(
            restaurant: restaurant,
            onTap: () {
              // Navigate to restaurant details
            },
          ),
        );
      },
    );
  }

  void _performSearch(String query) {
    // Add to recent searches
    ref.read(recentSearchesProvider.notifier).addSearch(query);

    // Perform the search
    ref.read(restaurantStateProvider.notifier).searchRestaurants(query: query);
  }

  void _debounceSearch(String query) {
    // Simple debounce implementation
    Future.delayed(const Duration(milliseconds: 500), () {
      if (_searchController.text == query && query.trim().isNotEmpty) {
        _performSearch(query);
      }
    });
  }
}
