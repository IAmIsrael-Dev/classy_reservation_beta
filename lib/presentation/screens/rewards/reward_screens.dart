import 'package:flutter/material.dart';
import 'package:classy_reservation_beta/presentation/theme/app_theme.dart';

class RewardsScreen extends StatefulWidget {
  const RewardsScreen({super.key});

  @override
  State<RewardsScreen> createState() => _RewardsScreenState();
}

class _RewardsScreenState extends State<RewardsScreen> {
  final int _currentPoints = 2485;
  final String _currentTier = 'Silver';
  final int _pointsToNextTier = 515;
  final int _totalReservations = 24;
  final int _currentStreak = 12;
  final List<Achievement> _achievements = [
    Achievement(
      id: 'foodie_explorer',
      name: 'Foodie Explorer',
      description: 'Dined at 10 different cuisines',
      icon: Icons.explore,
      isEarned: true,
      earnedDate: DateTime.now().subtract(const Duration(days: 30)),
      points: 250,
    ),
    Achievement(
      id: 'review_master',
      name: 'Review Master',
      description: 'Left 25 helpful reviews',
      icon: Icons.star,
      isEarned: true,
      earnedDate: DateTime.now().subtract(const Duration(days: 15)),
      points: 500,
    ),
    Achievement(
      id: 'social_butterfly',
      name: 'Social Butterfly',
      description: 'Shared 5 dining experiences',
      icon: Icons.people,
      isEarned: false,
      points: 300,
      progress: 3,
      target: 5,
    ),
    Achievement(
      id: 'early_bird',
      name: 'Early Bird',
      description: 'Made 5 breakfast reservations',
      icon: Icons.wb_sunny,
      isEarned: false,
      points: 200,
      progress: 2,
      target: 5,
    ),
  ];

  final List<Reward> _availableRewards = [
    Reward(
      id: 'free_appetizer',
      name: 'Free Appetizer',
      description: 'Get a complimentary appetizer at participating restaurants',
      pointsCost: 500,
      category: 'Food',
      icon: Icons.restaurant,
      isAvailable: true,
    ),
    Reward(
      id: 'priority_booking',
      name: 'Priority Booking',
      description: '24-hour advance booking at premium restaurants',
      pointsCost: 1000,
      category: 'Service',
      icon: Icons.flash_on,
      isAvailable: true,
    ),
    Reward(
      id: 'free_dessert',
      name: 'Free Dessert',
      description: 'Enjoy a complimentary dessert with any main course',
      pointsCost: 300,
      category: 'Food',
      icon: Icons.cake,
      isAvailable: true,
    ),
    Reward(
      id: 'vip_experience',
      name: 'VIP Experience',
      description: 'Private dining room for your next special occasion',
      pointsCost: 2500,
      category: 'Premium',
      icon: Icons.diamond,
      isAvailable: true,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.background,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              // Header with User Status
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      AppTheme.primary.withOpacity(0.1),
                      AppTheme.secondary.withOpacity(0.1),
                    ],
                  ),
                ),
                child: Column(
                  children: [
                    // Points and Tier
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.auto_awesome,
                          color: AppTheme.primary,
                          size: 20,
                        ),
                        const SizedBox(width: 8),
                        Text(
                          'Rewards & Points',
                          style: TextStyle(
                            color: AppTheme.textPrimary,
                            fontSize: 18,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 20),
                    // Main Points Display
                    Container(
                      padding: const EdgeInsets.all(24),
                      decoration: BoxDecoration(
                        color: AppTheme.surface,
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(
                          color: AppTheme.primary.withOpacity(0.2),
                          width: 1,
                        ),
                      ),
                      child: Column(
                        children: [
                          Text(
                            _currentPoints.toString(),
                            style: TextStyle(
                              color: AppTheme.primary,
                              fontSize: 36,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            'Total Points',
                            style: TextStyle(
                              color: AppTheme.textSecondary,
                              fontSize: 14,
                            ),
                          ),
                          const SizedBox(height: 16),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 12,
                                  vertical: 6,
                                ),
                                decoration: BoxDecoration(
                                  gradient: LinearGradient(
                                    colors: [
                                      Colors.amber.withOpacity(0.2),
                                      Colors.amber.withOpacity(0.3),
                                    ],
                                  ),
                                  borderRadius: BorderRadius.circular(16),
                                ),
                                child: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Icon(
                                      _getTierIcon(_currentTier),
                                      color: Colors.amber[700],
                                      size: 16,
                                    ),
                                    const SizedBox(width: 6),
                                    Text(
                                      '$_currentTier Member',
                                      style: TextStyle(
                                        color: Colors.amber[800],
                                        fontSize: 14,
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 20),
                    // Progress to Next Tier
                    Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: AppTheme.surface,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(
                          color: AppTheme.divider.withOpacity(0.3),
                          width: 1,
                        ),
                      ),
                      child: Column(
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                'Progress to Gold',
                                style: TextStyle(
                                  color: AppTheme.textPrimary,
                                  fontSize: 14,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              Text(
                                '$_pointsToNextTier points to go',
                                style: TextStyle(
                                  color: AppTheme.textSecondary,
                                  fontSize: 12,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 8),
                          LinearProgressIndicator(
                            value: (_currentPoints % 3000) / 3000,
                            backgroundColor: AppTheme.muted,
                            valueColor: AlwaysStoppedAnimation<Color>(
                              AppTheme.primary,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              // Stats Cards
              Padding(
                padding: const EdgeInsets.all(16),
                child: Row(
                  children: [
                    Expanded(
                      child: _buildStatCard(
                        'Reservations',
                        _totalReservations.toString(),
                        Icons.calendar_today,
                        AppTheme.primary,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: _buildStatCard(
                        'Current Streak',
                        '$_currentStreak days',
                        Icons.local_fire_department,
                        Colors.orange,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: _buildStatCard(
                        'Achievements',
                        '${_achievements.where((a) => a.isEarned).length}/${_achievements.length}',
                        Icons.emoji_events,
                        AppTheme.secondary,
                      ),
                    ),
                  ],
                ),
              ),
              // Achievements Section
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'Achievements',
                          style: TextStyle(
                            color: AppTheme.textPrimary,
                            fontSize: 18,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        TextButton(
                          onPressed: () {},
                          child: Text(
                            'View All',
                            style: TextStyle(
                              color: AppTheme.primary,
                              fontSize: 14,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    SizedBox(
                      height: 120,
                      child: ListView.builder(
                        scrollDirection: Axis.horizontal,
                        itemCount: _achievements.length,
                        itemBuilder: (context, index) {
                          return Padding(
                            padding: EdgeInsets.only(
                              right: index < _achievements.length - 1 ? 12 : 0,
                            ),
                            child: _buildAchievementCard(_achievements[index]),
                          );
                        },
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),
              // Available Rewards Section
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Available Rewards',
                      style: TextStyle(
                        color: AppTheme.textPrimary,
                        fontSize: 18,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 16),
                    ..._availableRewards.map(
                      (reward) => Padding(
                        padding: const EdgeInsets.only(bottom: 12),
                        child: _buildRewardCard(reward),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildStatCard(
    String label,
    String value,
    IconData icon,
    Color color,
  ) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppTheme.surface,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: color.withOpacity(0.2), width: 1),
      ),
      child: Column(
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: color.withOpacity(0.1),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Icon(icon, color: color, size: 20),
          ),
          const SizedBox(height: 8),
          Text(
            value,
            style: TextStyle(
              color: color,
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            label,
            style: TextStyle(color: AppTheme.textSecondary, fontSize: 12),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  Widget _buildAchievementCard(Achievement achievement) {
    return Container(
      width: 100,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppTheme.surface,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: achievement.isEarned
              ? AppTheme.secondary.withOpacity(0.3)
              : AppTheme.divider.withOpacity(0.3),
          width: 1,
        ),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            width: 30,
            height: 30,
            decoration: BoxDecoration(
              color: achievement.isEarned
                  ? AppTheme.secondary.withOpacity(0.1)
                  : AppTheme.muted,
              borderRadius: BorderRadius.circular(20),
            ),
            child: Icon(
              achievement.icon,
              color: achievement.isEarned
                  ? AppTheme.secondary
                  : AppTheme.textSecondary,
              size: 18,
            ),
          ),
          const SizedBox(height: 5),
          Text(
            achievement.name,
            style: TextStyle(
              color: achievement.isEarned
                  ? AppTheme.textPrimary
                  : AppTheme.textSecondary,
              fontSize: 12,
              fontWeight: FontWeight.w600,
            ),
            textAlign: TextAlign.center,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
          if (!achievement.isEarned && achievement.progress != null) ...[
            const SizedBox(height: 4),
            Text(
              '${achievement.progress}/${achievement.target}',
              style: TextStyle(
                color: AppTheme.primary,
                fontSize: 10,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildRewardCard(Reward reward) {
    final canAfford = _currentPoints >= reward.pointsCost;

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppTheme.surface,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: canAfford
              ? AppTheme.primary.withOpacity(0.3)
              : AppTheme.divider.withOpacity(0.3),
          width: 1,
        ),
      ),
      child: Row(
        children: [
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              color: _getRewardCategoryColor(reward.category).withOpacity(0.1),
              borderRadius: BorderRadius.circular(24),
            ),
            child: Icon(
              reward.icon,
              color: _getRewardCategoryColor(reward.category),
              size: 24,
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      reward.name,
                      style: TextStyle(
                        color: AppTheme.textPrimary,
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 2,
                      ),
                      decoration: BoxDecoration(
                        color: _getRewardCategoryColor(
                          reward.category,
                        ).withOpacity(0.1),
                        borderRadius: BorderRadius.circular(4),
                      ),
                      child: Text(
                        reward.category,
                        style: TextStyle(
                          color: _getRewardCategoryColor(reward.category),
                          fontSize: 10,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 4),
                Text(
                  reward.description,
                  style: TextStyle(color: AppTheme.textSecondary, fontSize: 14),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 8),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        Icon(
                          Icons.auto_awesome,
                          color: AppTheme.primary,
                          size: 16,
                        ),
                        const SizedBox(width: 4),
                        Text(
                          '${reward.pointsCost} points',
                          style: TextStyle(
                            color: AppTheme.primary,
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                    ElevatedButton(
                      onPressed: canAfford ? () => _redeemReward(reward) : null,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: canAfford
                            ? AppTheme.primary
                            : AppTheme.muted,
                        foregroundColor: canAfford
                            ? Colors.black
                            : AppTheme.textSecondary,
                        padding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 8,
                        ),
                        minimumSize: const Size(0, 32),
                      ),
                      child: Text(
                        canAfford
                            ? 'Redeem'
                            : 'Need ${reward.pointsCost - _currentPoints}',
                        style: const TextStyle(fontSize: 12),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  IconData _getTierIcon(String tier) {
    switch (tier.toLowerCase()) {
      case 'bronze':
        return Icons.looks_3;
      case 'silver':
        return Icons.looks_two;
      case 'gold':
        return Icons.looks_one;
      case 'platinum':
        return Icons.diamond;
      default:
        return Icons.star;
    }
  }

  Color _getRewardCategoryColor(String category) {
    switch (category.toLowerCase()) {
      case 'food':
        return Colors.orange;
      case 'service':
        return AppTheme.primary;
      case 'premium':
        return Colors.purple;
      default:
        return AppTheme.secondary;
    }
  }

  void _redeemReward(Reward reward) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Redeem Reward'),
        content: Text(
          'Are you sure you want to redeem "${reward.name}" for ${reward.pointsCost} points?',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              _showRedemptionSuccess(reward);
            },
            child: const Text('Redeem'),
          ),
        ],
      ),
    );
  }

  void _showRedemptionSuccess(Reward reward) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Successfully redeemed ${reward.name}!'),
        backgroundColor: Colors.green,
      ),
    );
  }
}

// Data Models
class Achievement {
  final String id;
  final String name;
  final String description;
  final IconData icon;
  final bool isEarned;
  final DateTime? earnedDate;
  final int points;
  final int? progress;
  final int? target;

  Achievement({
    required this.id,
    required this.name,
    required this.description,
    required this.icon,
    required this.isEarned,
    this.earnedDate,
    required this.points,
    this.progress,
    this.target,
  });
}

class Reward {
  final String id;
  final String name;
  final String description;
  final int pointsCost;
  final String category;
  final IconData icon;
  final bool isAvailable;

  Reward({
    required this.id,
    required this.name,
    required this.description,
    required this.pointsCost,
    required this.category,
    required this.icon,
    required this.isAvailable,
  });
}
