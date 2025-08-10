import 'package:flutter/material.dart';
import 'package:classy_reservation_beta/presentation/theme/app_theme.dart';
import 'package:classy_reservation_beta/data/models/restaurant_model.dart';
import 'package:classy_reservation_beta/data/dataSources/remote/restaurant_service.dart';
import 'package:classy_reservation_beta/presentation/widgets/quick_action_card.dart';

class RestaurantDetailScreen extends StatefulWidget {
  final String restaurantId;

  const RestaurantDetailScreen({super.key, required this.restaurantId});

  @override
  State<RestaurantDetailScreen> createState() => _RestaurantDetailScreenState();
}

class _RestaurantDetailScreenState extends State<RestaurantDetailScreen> {
  final RestaurantService _restaurantService = RestaurantService();
  Restaurant? _restaurant;
  bool _isLoading = true;
  bool _isFavorite = false;
  // int _currentPhotoIndex = 0;
  List<String> _availableTimeSlots = [];

  @override
  void initState() {
    super.initState();
    _loadRestaurantDetails();
  }

  void _loadRestaurantDetails() async {
    try {
      final restaurant = await _restaurantService.getRestaurantById(
        widget.restaurantId,
      );
      if (restaurant != null) {
        final timeSlots = await _restaurantService.getTimeSlots(
          widget.restaurantId,
          DateTime.now(),
        );

        setState(() {
          _restaurant = restaurant;
          _isFavorite = restaurant.isFavorite;
          _availableTimeSlots = timeSlots;
          _isLoading = false;
        });
      }
    } catch (e) {
      setState(() {
        _isLoading = false;
      });
    }
  }

  void _toggleFavorite() async {
    try {
      final newFavoriteStatus = await _restaurantService.toggleFavorite(
        widget.restaurantId,
      );
      setState(() {
        _isFavorite = newFavoriteStatus;
      });
    } catch (e) {
      // Handle error
    }
  }

  void _makeReservation(String timeSlot) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Make Reservation'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text('Book a table at ${_restaurant?.name}'),
            const SizedBox(height: 8),
            Text('Time: $timeSlot'),
            const SizedBox(height: 8),
            const Text('Party size: 2 guests'),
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
              _showBookingConfirmation(timeSlot);
            },
            child: const Text('Confirm'),
          ),
        ],
      ),
    );
  }

  void _showBookingConfirmation(String timeSlot) {
    final confirmationNumber =
        'CR${DateTime.now().millisecondsSinceEpoch.toString().substring(8)}';

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Row(
          children: [
            Icon(Icons.check_circle, color: Colors.green),
            SizedBox(width: 8),
            Text('Booking Confirmed!'),
          ],
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Your table at ${_restaurant?.name} has been reserved.'),
            const SizedBox(height: 16),
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.green.withOpacity(0.1),
                border: Border.all(color: Colors.green.withOpacity(0.3)),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildDetailRow('Restaurant:', _restaurant?.name ?? ''),
                  _buildDetailRow(
                    'Date:',
                    DateTime.now().toString().split(' ')[0],
                  ),
                  _buildDetailRow('Time:', timeSlot),
                  _buildDetailRow('Party size:', '2 guests'),
                  _buildDetailRow('Confirmation:', confirmationNumber),
                ],
              ),
            ),
          ],
        ),
        actions: [
          ElevatedButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Done'),
          ),
        ],
      ),
    );
  }

  Widget _buildDetailRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 2),
      child: Row(
        children: [
          SizedBox(
            width: 100,
            child: Text(
              label,
              style: TextStyle(color: AppTheme.textSecondary, fontSize: 12),
            ),
          ),
          Expanded(
            child: Text(
              value,
              style: TextStyle(
                color: AppTheme.textPrimary,
                fontSize: 12,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.background,
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : _restaurant == null
          ? Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.error_outline,
                    color: AppTheme.textSecondary,
                    size: 48,
                  ),
                  const SizedBox(height: 16),
                  Text(
                    'Restaurant not found',
                    style: TextStyle(
                      color: AppTheme.textPrimary,
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'The restaurant you\'re looking for doesn\'t exist.',
                    style: TextStyle(
                      color: AppTheme.textSecondary,
                      fontSize: 14,
                    ),
                  ),
                ],
              ),
            )
          : CustomScrollView(
              slivers: [
                // App Bar with Image
                SliverAppBar(
                  expandedHeight: 300,
                  pinned: true,
                  backgroundColor: AppTheme.surface,
                  leading: Container(
                    margin: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: Colors.black.withOpacity(0.5),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: IconButton(
                      icon: const Icon(Icons.arrow_back, color: Colors.white),
                      onPressed: () => Navigator.pop(context),
                    ),
                  ),
                  actions: [
                    Container(
                      margin: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: Colors.black.withOpacity(0.5),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: IconButton(
                        icon: Icon(
                          _isFavorite ? Icons.favorite : Icons.favorite_border,
                          color: _isFavorite ? Colors.red : Colors.white,
                        ),
                        onPressed: _toggleFavorite,
                      ),
                    ),
                    Container(
                      margin: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: Colors.black.withOpacity(0.5),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: IconButton(
                        icon: const Icon(Icons.share, color: Colors.white),
                        onPressed: () {},
                      ),
                    ),
                  ],
                  flexibleSpace: FlexibleSpaceBar(
                    background: Stack(
                      fit: StackFit.expand,
                      children: [
                        // Main Image
                        Image.network(_restaurant!.imageUrl, fit: BoxFit.cover),
                        // Gradient Overlay
                        Container(
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              begin: Alignment.topCenter,
                              end: Alignment.bottomCenter,
                              colors: [
                                Colors.transparent,
                                Colors.black.withOpacity(0.3),
                                Colors.black.withOpacity(0.7),
                              ],
                            ),
                          ),
                        ),
                        // Bottom Info
                        Positioned(
                          bottom: 20,
                          left: 20,
                          right: 20,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  Container(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 8,
                                      vertical: 4,
                                    ),
                                    decoration: BoxDecoration(
                                      color: _restaurant!.isOpen
                                          ? Colors.green.withOpacity(0.9)
                                          : Colors.red.withOpacity(0.9),
                                      borderRadius: BorderRadius.circular(6),
                                    ),
                                    child: Text(
                                      _restaurant!.isOpen
                                          ? 'Open Now'
                                          : 'Closed',
                                      style: const TextStyle(
                                        color: Colors.white,
                                        fontSize: 12,
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                  ),
                                  if (_restaurant!.isTrending) ...[
                                    const SizedBox(width: 8),
                                    Container(
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 8,
                                        vertical: 4,
                                      ),
                                      decoration: BoxDecoration(
                                        color: Colors.orange.withOpacity(0.9),
                                        borderRadius: BorderRadius.circular(6),
                                      ),
                                      child: const Row(
                                        mainAxisSize: MainAxisSize.min,
                                        children: [
                                          Icon(
                                            Icons.local_fire_department,
                                            color: Colors.white,
                                            size: 12,
                                          ),
                                          SizedBox(width: 4),
                                          Text(
                                            'Trending',
                                            style: TextStyle(
                                              color: Colors.white,
                                              fontSize: 12,
                                              fontWeight: FontWeight.w600,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ],
                                ],
                              ),
                              const SizedBox(height: 12),
                              Text(
                                _restaurant!.name,
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 24,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Row(
                                children: [
                                  const Icon(
                                    Icons.star,
                                    color: Colors.amber,
                                    size: 16,
                                  ),
                                  const SizedBox(width: 4),
                                  Text(
                                    '${_restaurant!.rating}',
                                    style: const TextStyle(
                                      color: Colors.white,
                                      fontSize: 14,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                  const SizedBox(width: 4),
                                  Text(
                                    '(${_restaurant!.reviewCount} reviews)',
                                    style: TextStyle(
                                      color: Colors.white.withOpacity(0.8),
                                      fontSize: 12,
                                    ),
                                  ),
                                  const SizedBox(width: 12),
                                  const Icon(
                                    Icons.location_on,
                                    color: Colors.white,
                                    size: 14,
                                  ),
                                  const SizedBox(width: 4),
                                  Text(
                                    _restaurant!.distance,
                                    style: const TextStyle(
                                      color: Colors.white,
                                      fontSize: 12,
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                // Content
                SliverToBoxAdapter(
                  child: Padding(
                    padding: const EdgeInsets.all(20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Quick Info Row
                        Row(
                          children: [
                            InfoChip(
                              label: _restaurant!.cuisine,
                              icon: Icons.restaurant,
                              color: AppTheme.primary,
                              isSelected: true,
                            ),
                            const SizedBox(width: 8),
                            InfoChip(
                              label: _restaurant!.priceRange,
                              icon: Icons.attach_money,
                            ),
                            const SizedBox(width: 8),
                            InfoChip(
                              label: _restaurant!.waitTime,
                              icon: Icons.schedule,
                            ),
                          ],
                        ),
                        const SizedBox(height: 20),
                        // Description
                        Text(
                          'About',
                          style: TextStyle(
                            color: AppTheme.textPrimary,
                            fontSize: 18,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          _restaurant!.description,
                          style: TextStyle(
                            color: AppTheme.textSecondary,
                            fontSize: 14,
                            height: 1.5,
                          ),
                        ),
                        const SizedBox(height: 24),
                        // Contact Info
                        Text(
                          'Contact Information',
                          style: TextStyle(
                            color: AppTheme.textPrimary,
                            fontSize: 18,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        const SizedBox(height: 12),
                        Row(
                          children: [
                            Expanded(
                              child: QuickActionCard(
                                title: 'Call Restaurant',
                                subtitle: _restaurant!.phone.isNotEmpty
                                    ? _restaurant!.phone
                                    : '+1 (555) 123-4567',
                                icon: Icons.phone,
                                iconColor: Colors.green,
                                onTap: () {},
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: QuickActionCard(
                                title: 'Get Directions',
                                subtitle: _restaurant!.address.isNotEmpty
                                    ? _restaurant!.address
                                    : _restaurant!.distance,
                                icon: Icons.directions,
                                iconColor: Colors.blue,
                                onTap: () {},
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 24),
                        // Amenities
                        if (_restaurant!.amenities != null &&
                            _restaurant!.amenities!.isNotEmpty) ...[
                          Text(
                            'Amenities',
                            style: TextStyle(
                              color: AppTheme.textPrimary,
                              fontSize: 18,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          const SizedBox(height: 12),
                          Wrap(
                            spacing: 8,
                            runSpacing: 8,
                            children: _restaurant!.amenities!
                                .map(
                                  (amenity) => InfoChip(
                                    label: amenity,
                                    icon: _getAmenityIcon(amenity),
                                  ),
                                )
                                .toList(),
                          ),
                          const SizedBox(height: 24),
                        ],
                        // Available Times
                        if (_availableTimeSlots.isNotEmpty) ...[
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                'Available Today',
                                style: TextStyle(
                                  color: AppTheme.textPrimary,
                                  fontSize: 18,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              Text(
                                'Tap to book',
                                style: TextStyle(
                                  color: AppTheme.textSecondary,
                                  fontSize: 12,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 12),
                          SizedBox(
                            height: 45,
                            child: ListView.builder(
                              scrollDirection: Axis.horizontal,
                              itemCount: _availableTimeSlots.length,
                              itemBuilder: (context, index) {
                                final timeSlot = _availableTimeSlots[index];
                                final isPopular = index == 1 || index == 2;

                                return Padding(
                                  padding: EdgeInsets.only(
                                    right:
                                        index < _availableTimeSlots.length - 1
                                        ? 12
                                        : 0,
                                  ),
                                  child: ElevatedButton(
                                    onPressed: () => _makeReservation(timeSlot),
                                    style: ElevatedButton.styleFrom(
                                      backgroundColor: isPopular
                                          ? AppTheme.primary
                                          : Colors.transparent,
                                      foregroundColor: isPopular
                                          ? AppTheme.onPrimary
                                          : AppTheme.textSecondary,
                                      elevation: 0,
                                      side: isPopular
                                          ? null
                                          : BorderSide(
                                              color: AppTheme.divider
                                                  .withOpacity(0.3),
                                              width: 1,
                                            ),
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 20,
                                        vertical: 12,
                                      ),
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(8),
                                      ),
                                    ),
                                    child: Stack(
                                      children: [
                                        Text(
                                          timeSlot,
                                          style: const TextStyle(
                                            fontSize: 14,
                                            fontWeight: FontWeight.w500,
                                          ),
                                        ),
                                        if (isPopular)
                                          Positioned(
                                            top: -8,
                                            right: -8,
                                            child: Container(
                                              width: 8,
                                              height: 8,
                                              decoration: BoxDecoration(
                                                color: AppTheme.secondary,
                                                borderRadius:
                                                    BorderRadius.circular(4),
                                              ),
                                            ),
                                          ),
                                      ],
                                    ),
                                  ),
                                );
                              },
                            ),
                          ),
                          const SizedBox(height: 32),
                        ],
                        // Special Offers
                        if (_restaurant!.specialOffers != null &&
                            _restaurant!.specialOffers!.isNotEmpty) ...[
                          Text(
                            'Special Offers',
                            style: TextStyle(
                              color: AppTheme.textPrimary,
                              fontSize: 18,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          const SizedBox(height: 12),
                          ..._restaurant!.specialOffers!.map(
                            (offer) => Container(
                              width: double.infinity,
                              margin: const EdgeInsets.only(bottom: 8),
                              padding: const EdgeInsets.all(12),
                              decoration: BoxDecoration(
                                color: AppTheme.secondary.withOpacity(0.1),
                                border: Border.all(
                                  color: AppTheme.secondary.withOpacity(0.3),
                                ),
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: Row(
                                children: [
                                  Icon(
                                    Icons.card_giftcard,
                                    color: AppTheme.secondary,
                                    size: 20,
                                  ),
                                  const SizedBox(width: 12),
                                  Expanded(
                                    child: Text(
                                      offer,
                                      style: TextStyle(
                                        color: AppTheme.textPrimary,
                                        fontSize: 14,
                                        fontWeight: FontWeight.w500,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                          const SizedBox(height: 32),
                        ],
                      ],
                    ),
                  ),
                ),
              ],
            ),
      // Bottom Action Bar
      bottomNavigationBar: _restaurant != null
          ? Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: AppTheme.surface,
                border: Border(
                  top: BorderSide(
                    color: AppTheme.divider.withOpacity(0.3),
                    width: 1,
                  ),
                ),
              ),
              child: SafeArea(
                child: Row(
                  children: [
                    ActionButton(
                      label: 'Call',
                      icon: Icons.phone,
                      color: Colors.green,
                      onPressed: () {},
                    ),
                    const SizedBox(width: 12),
                    ActionButton(
                      label: 'Directions',
                      icon: Icons.directions,
                      color: Colors.blue,
                      onPressed: () {},
                      isExpanded: true,
                    ),
                    const SizedBox(width: 12),
                    ActionButton(
                      label: 'Reserve Table',
                      icon: Icons.calendar_today,
                      color: AppTheme.primary,
                      isOutlined: false,
                      onPressed: () {
                        if (_availableTimeSlots.isNotEmpty) {
                          _makeReservation(_availableTimeSlots.first);
                        }
                      },
                      isExpanded: true,
                    ),
                  ],
                ),
              ),
            )
          : null,
    );
  }

  IconData _getAmenityIcon(String amenity) {
    switch (amenity.toLowerCase()) {
      case 'wifi':
        return Icons.wifi;
      case 'parking':
        return Icons.local_parking;
      case 'outdoor seating':
        return Icons.deck;
      case 'takeout':
        return Icons.takeout_dining;
      case 'delivery':
        return Icons.delivery_dining;
      case 'bar':
        return Icons.local_bar;
      case 'valet parking':
        return Icons.car_rental;
      case 'private dining':
        return Icons.meeting_room;
      case 'wine cellar':
        return Icons.wine_bar;
      case 'waterfront view':
        return Icons.water;
      case 'sushi bar':
        return Icons.restaurant;
      case 'private rooms':
        return Icons.meeting_room;
      case 'organic':
        return Icons.eco;
      case 'spicy options':
        return Icons.local_fire_department;
      case 'wine pairing':
        return Icons.wine_bar;
      case 'romantic':
        return Icons.favorite;
      default:
        return Icons.check_circle;
    }
  }
}
