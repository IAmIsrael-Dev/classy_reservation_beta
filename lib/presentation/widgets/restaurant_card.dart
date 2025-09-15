import 'package:flutter/material.dart';
import '../../core/theme/app_theme.dart';
import '../../domain/entities/restaurant.dart';

class RestaurantCard extends StatelessWidget {
  final Restaurant restaurant;
  final VoidCallback onTap;

  const RestaurantCard({
    super.key,
    required this.restaurant,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: AppTheme.cardColor,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: AppTheme.dividerColor, width: 1),
        ),
        child: Row(
          children: [
            // Restaurant Image
            Container(
              width: 80,
              height: 80,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(8),
                color: AppTheme.surfaceColor,
              ),
              child: restaurant.imageUrl.isNotEmpty
                  ? ClipRRect(
                      borderRadius: BorderRadius.circular(8),
                      child: Image.network(
                        restaurant.imageUrl,
                        fit: BoxFit.cover,
                        errorBuilder: (context, error, stackTrace) {
                          return const Icon(
                            Icons.restaurant,
                            color: AppTheme.mutedColor,
                            size: 32,
                          );
                        },
                      ),
                    )
                  : const Icon(
                      Icons.restaurant,
                      color: AppTheme.mutedColor,
                      size: 32,
                    ),
            ),
            const SizedBox(width: 16),

            // Restaurant Details
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Name and badges
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          restaurant.name,
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                            color: AppTheme.onBackgroundColor,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      if (restaurant.isTrending)
                        Container(
                          margin: const EdgeInsets.only(left: 8),
                          padding: const EdgeInsets.symmetric(
                            horizontal: 6,
                            vertical: 2,
                          ),
                          decoration: BoxDecoration(
                            color: AppTheme.primaryColor.withOpacity(0.1),
                            borderRadius: BorderRadius.circular(4),
                          ),
                          child: Text(
                            'TRENDING',
                            style: TextStyle(
                              fontSize: 10,
                              fontWeight: FontWeight.w600,
                              color: AppTheme.primaryColor,
                            ),
                          ),
                        ),
                    ],
                  ),
                  const SizedBox(height: 4),

                  // Cuisine and Price Range
                  Text(
                    '${restaurant.cuisine} • ${restaurant.priceRange}',
                    style: TextStyle(
                      fontSize: 14,
                      color: AppTheme.mutedColor,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                  const SizedBox(height: 8),

                  // Rating, Distance, and Wait Time
                  Row(
                    children: [
                      // Rating
                      Row(
                        children: [
                          Icon(Icons.star, size: 16, color: Colors.amber),
                          const SizedBox(width: 4),
                          Text(
                            restaurant.rating.toStringAsFixed(1),
                            style: const TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w500,
                              color: AppTheme.onBackgroundColor,
                            ),
                          ),
                          Text(
                            ' (${restaurant.reviewCount})',
                            style: TextStyle(
                              fontSize: 14,
                              color: AppTheme.mutedColor,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(width: 12),

                      // Distance (if available)
                      if (restaurant.distance != null) ...[
                        Icon(
                          Icons.location_on,
                          size: 16,
                          color: AppTheme.mutedColor,
                        ),
                        const SizedBox(width: 4),
                        Text(
                          '${restaurant.distance!.toStringAsFixed(1)} km',
                          style: TextStyle(
                            fontSize: 14,
                            color: AppTheme.mutedColor,
                          ),
                        ),
                      ],
                    ],
                  ),
                  const SizedBox(height: 4),

                  // Wait Time and Status
                  Row(
                    children: [
                      Icon(
                        Icons.access_time,
                        size: 16,
                        color: restaurant.isOpen
                            ? AppTheme.secondaryColor
                            : AppTheme.errorColor,
                      ),
                      const SizedBox(width: 4),
                      Text(
                        restaurant.isOpen ? restaurant.waitTime : 'Closed',
                        style: TextStyle(
                          fontSize: 14,
                          color: restaurant.isOpen
                              ? AppTheme.secondaryColor
                              : AppTheme.errorColor,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      if (restaurant.hasDeals) ...[
                        const SizedBox(width: 12),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 6,
                            vertical: 2,
                          ),
                          decoration: BoxDecoration(
                            color: AppTheme.secondaryColor.withOpacity(0.1),
                            borderRadius: BorderRadius.circular(4),
                          ),
                          child: Text(
                            'DEALS',
                            style: TextStyle(
                              fontSize: 10,
                              fontWeight: FontWeight.w600,
                              color: AppTheme.secondaryColor,
                            ),
                          ),
                        ),
                      ],
                    ],
                  ),
                ],
              ),
            ),

            // Favorite Button
            IconButton(
              onPressed: () {
                // TODO: Toggle favorite
              },
              icon: Icon(
                restaurant.isFavorite ? Icons.favorite : Icons.favorite_border,
                color: restaurant.isFavorite
                    ? AppTheme.errorColor
                    : AppTheme.mutedColor,
                size: 24,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
