import 'package:flutter/material.dart';
import 'package:classy_reservation_beta/presentation/theme/app_theme.dart';
import 'package:classy_reservation_beta/data/models/restaurant_model.dart';

class RestaurantCard extends StatelessWidget {
  final Restaurant restaurant;
  final VoidCallback? onTap;
  final VoidCallback? onFavoriteToggle;
  final bool showTimeSlots;
  final List<String>? availableTimeSlots;
  final Function(String)? onTimeSlotTap;
  final bool isUpcoming;
  final String? statusBadgeText;
  final Color? statusBadgeColor;
  final Widget? additionalInfo;
  final List<Widget>? actionButtons;

  const RestaurantCard({
    super.key,
    required this.restaurant,
    this.onTap,
    this.onFavoriteToggle,
    this.showTimeSlots = false,
    this.availableTimeSlots,
    this.onTimeSlotTap,
    this.isUpcoming = false,
    this.statusBadgeText,
    this.statusBadgeColor,
    this.additionalInfo,
    this.actionButtons,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: AppTheme.cardDecoration,
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(12),
          onTap: onTap,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              // Restaurant Image with minimal overlay
              ClipRRect(
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(12),
                  topRight: Radius.circular(12),
                ),
                child: Stack(
                  children: [
                    Container(
                      height: 140,
                      width: double.infinity,
                      decoration: BoxDecoration(
                        image: DecorationImage(
                          image: NetworkImage(restaurant.imageUrl),
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                    // Light gradient overlay
                    Container(
                      height: 140,
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                          colors: [
                            Colors.transparent,
                            Colors.black.withOpacity(0.1),
                            Colors.black.withOpacity(0.4),
                          ],
                        ),
                      ),
                    ),
                    // Top row - Status and Favorite only
                    Positioned(
                      top: 8,
                      left: 8,
                      right: 8,
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          // Simple status badge
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 6,
                              vertical: 3,
                            ),
                            decoration: BoxDecoration(
                              color: restaurant.isOpen
                                  ? Colors.green.withOpacity(0.9)
                                  : Colors.red.withOpacity(0.9),
                              borderRadius: BorderRadius.circular(4),
                            ),
                            child: Text(
                              restaurant.isOpen ? 'Open' : 'Closed',
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 10,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                          // Favorite button
                          if (onFavoriteToggle != null)
                            Container(
                              width: 28,
                              height: 28,
                              decoration: BoxDecoration(
                                color: Colors.black.withOpacity(0.3),
                                borderRadius: BorderRadius.circular(14),
                              ),
                              child: IconButton(
                                padding: EdgeInsets.zero,
                                icon: Icon(
                                  restaurant.isFavorite
                                      ? Icons.favorite
                                      : Icons.favorite_border,
                                  color: restaurant.isFavorite
                                      ? Colors.red
                                      : Colors.white,
                                  size: 16,
                                ),
                                onPressed: onFavoriteToggle,
                              ),
                            ),
                        ],
                      ),
                    ),
                    // Bottom info - Rating only
                    Positioned(
                      bottom: 8,
                      left: 8,
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 6,
                          vertical: 3,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.black.withOpacity(0.5),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const Icon(
                              Icons.star,
                              color: Colors.amber,
                              size: 10,
                            ),
                            const SizedBox(width: 2),
                            Text(
                              restaurant.rating.toString(),
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 10,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              // Restaurant Details - Simplified
              Padding(
                padding: const EdgeInsets.all(12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    // Name and cuisine in one row
                    Row(
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                restaurant.name,
                                style: TextStyle(
                                  color: AppTheme.textPrimary,
                                  fontSize: 14,
                                  fontWeight: FontWeight.w600,
                                ),
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              ),
                              const SizedBox(height: 2),
                              Text(
                                '${restaurant.cuisine} • ${restaurant.priceRange}',
                                style: TextStyle(
                                  color: AppTheme.textSecondary,
                                  fontSize: 12,
                                ),
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ],
                          ),
                        ),
                        // Distance
                        Text(
                          restaurant.distance,
                          style: TextStyle(
                            color: AppTheme.textSecondary,
                            fontSize: 11,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    // Wait time info
                    Row(
                      children: [
                        Icon(
                          Icons.access_time,
                          color: AppTheme.textSecondary,
                          size: 12,
                        ),
                        const SizedBox(width: 4),
                        Text(
                          restaurant.waitTime,
                          style: TextStyle(
                            color: AppTheme.textSecondary,
                            fontSize: 11,
                          ),
                        ),
                        if (restaurant.isTrending) ...[
                          const Spacer(),
                          Icon(
                            Icons.local_fire_department,
                            color: Colors.orange,
                            size: 12,
                          ),
                          const SizedBox(width: 2),
                          Text(
                            'Trending',
                            style: TextStyle(
                              color: Colors.orange,
                              fontSize: 10,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ],
                    ),
                    // Time Slots - Simplified
                    if (showTimeSlots &&
                        availableTimeSlots != null &&
                        availableTimeSlots!.isNotEmpty) ...[
                      const SizedBox(height: 8),
                      SizedBox(
                        height: 28,
                        child: ListView.builder(
                          scrollDirection: Axis.horizontal,
                          itemCount: availableTimeSlots!.length.clamp(
                            0,
                            3,
                          ), // Show max 3 slots
                          itemBuilder: (context, index) {
                            final timeSlot = availableTimeSlots![index];
                            final isPopular = index == 1;

                            return Padding(
                              padding: EdgeInsets.only(
                                right:
                                    index < 2 &&
                                        index < availableTimeSlots!.length - 1
                                    ? 6
                                    : 0,
                              ),
                              child: ElevatedButton(
                                onPressed: () => onTimeSlotTap?.call(timeSlot),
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
                                          color: AppTheme.divider.withOpacity(
                                            0.3,
                                          ),
                                          width: 1,
                                        ),
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 12,
                                    vertical: 4,
                                  ),
                                  minimumSize: const Size(0, 28),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(6),
                                  ),
                                ),
                                child: Text(
                                  timeSlot,
                                  style: const TextStyle(
                                    fontSize: 10,
                                    fontWeight: FontWeight.w500,
                                  ),
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                            );
                          },
                        ),
                      ),
                    ],
                    // Simplified action buttons
                    if (actionButtons != null) ...[
                      const SizedBox(height: 8),
                      Wrap(spacing: 6, runSpacing: 6, children: actionButtons!),
                    ] else ...[
                      const SizedBox(height: 8),
                      // Single action button
                      SizedBox(
                        width: double.infinity,
                        child: OutlinedButton(
                          onPressed: onTap,
                          style: OutlinedButton.styleFrom(
                            foregroundColor: AppTheme.primary,
                            side: BorderSide(
                              color: AppTheme.primary.withOpacity(0.3),
                            ),
                            padding: const EdgeInsets.symmetric(vertical: 8),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(6),
                            ),
                          ),
                          child: const Text(
                            'View Details',
                            style: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                      ),
                    ],
                    // Additional info if provided
                    if (additionalInfo != null) ...[
                      const SizedBox(height: 8),
                      additionalInfo!,
                    ],
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
