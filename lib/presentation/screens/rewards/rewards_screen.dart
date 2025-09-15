import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/theme/app_theme.dart';
import '../../providers/auth_provider.dart';

class RewardsScreen extends ConsumerWidget {
  const RewardsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final authState = ref.watch(authStateProvider);
    final user = authState.user;

    return Scaffold(
      backgroundColor: AppTheme.backgroundColor,
      appBar: AppBar(
        backgroundColor: AppTheme.backgroundColor,
        elevation: 0,
        title: const Text(
          'Rewards & Points',
          style: TextStyle(
            color: AppTheme.onBackgroundColor,
            fontSize: 18,
            fontWeight: FontWeight.w600,
          ),
        ),
        centerTitle: true,
      ),
      body: SafeArea(
        child: user != null
            ? SingleChildScrollView(
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: [
                    // Points card
                    _buildPointsCard(user),

                    const SizedBox(height: 24),

                    // Tier progress
                    _buildTierProgress(user),

                    const SizedBox(height: 24),

                    // Available rewards
                    _buildRewardsList(user),

                    const SizedBox(height: 24),

                    // Earning opportunities
                    _buildEarningOpportunities(),
                  ],
                ),
              )
            : _buildSignInPrompt(),
      ),
    );
  }

  Widget _buildPointsCard(user) {
    final stats = user.stats;
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [AppTheme.primaryColor, AppTheme.primaryVariantColor],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Your Points',
                style: TextStyle(
                  fontSize: 16,
                  color: Colors.white70,
                  fontWeight: FontWeight.w500,
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 6,
                ),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  stats.membershipTier,
                  style: const TextStyle(
                    fontSize: 12,
                    color: Colors.white,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            '${stats.rewardPoints}',
            style: const TextStyle(
              fontSize: 36,
              color: Colors.white,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              Icon(
                Icons.local_fire_department,
                color: AppTheme.errorColor,
                size: 20,
              ),
              const SizedBox(width: 8),
              Text(
                '${stats.currentStreak} day streak',
                style: const TextStyle(
                  fontSize: 14,
                  color: Colors.white,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildTierProgress(user) {
    final stats = user.stats;
    final currentPoints = stats.rewardPoints;
    int nextTierPoints;
    String nextTier;

    // Determine next tier based on current points
    if (currentPoints < 1000) {
      nextTierPoints = 1000;
      nextTier = 'Silver';
    } else if (currentPoints < 2500) {
      nextTierPoints = 2500;
      nextTier = 'Gold';
    } else {
      nextTierPoints = 5000;
      nextTier = 'Platinum';
    }

    final progress = currentPoints / nextTierPoints;
    final pointsNeeded = nextTierPoints - currentPoints;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppTheme.cardColor,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppTheme.dividerColor, width: 1),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Tier Progress',
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w600,
              color: AppTheme.onBackgroundColor,
            ),
          ),
          const SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                stats.membershipTier,
                style: TextStyle(
                  fontSize: 14,
                  color: AppTheme.mutedColor,
                  fontWeight: FontWeight.w500,
                ),
              ),
              Text(
                nextTier,
                style: TextStyle(
                  fontSize: 14,
                  color: AppTheme.mutedColor,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          LinearProgressIndicator(
            value: progress.clamp(0.0, 1.0),
            backgroundColor: AppTheme.dividerColor,
            valueColor: AlwaysStoppedAnimation<Color>(AppTheme.secondaryColor),
            minHeight: 8,
          ),
          const SizedBox(height: 12),
          if (pointsNeeded > 0)
            Text(
              '$pointsNeeded points to $nextTier',
              style: TextStyle(fontSize: 14, color: AppTheme.mutedColor),
            )
          else
            Text(
              'Congratulations! You\'ve reached the highest tier!',
              style: TextStyle(
                fontSize: 14,
                color: AppTheme.secondaryColor,
                fontWeight: FontWeight.w500,
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildRewardsList(user) {
    final rewards = _getAvailableRewards(user.stats.rewardPoints);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Available Rewards',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w600,
            color: AppTheme.onBackgroundColor,
          ),
        ),
        const SizedBox(height: 16),
        ...rewards.map((reward) => _buildRewardItem(reward)),
      ],
    );
  }

  Widget _buildRewardItem(Map<String, dynamic> reward) {
    final canRedeem = reward['canRedeem'] as bool;

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppTheme.cardColor,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: canRedeem ? AppTheme.secondaryColor : AppTheme.dividerColor,
          width: 1,
        ),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: canRedeem
                  ? AppTheme.secondaryColor.withOpacity(0.1)
                  : AppTheme.dividerColor.withOpacity(0.1),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(
              reward['icon'] as IconData,
              color: canRedeem ? AppTheme.secondaryColor : AppTheme.mutedColor,
              size: 24,
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  reward['title'] as String,
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                    color: canRedeem
                        ? AppTheme.onBackgroundColor
                        : AppTheme.mutedColor,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  reward['description'] as String,
                  style: TextStyle(fontSize: 14, color: AppTheme.mutedColor),
                ),
              ],
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                '${reward['points']} pts',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: canRedeem
                      ? AppTheme.secondaryColor
                      : AppTheme.mutedColor,
                ),
              ),
              const SizedBox(height: 8),
              if (canRedeem)
                ElevatedButton(
                  onPressed: () {
                    // TODO: Redeem reward
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppTheme.secondaryColor,
                    foregroundColor: AppTheme.onSecondaryColor,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 8,
                    ),
                    minimumSize: Size.zero,
                  ),
                  child: const Text('Redeem', style: TextStyle(fontSize: 12)),
                )
              else
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 6,
                  ),
                  decoration: BoxDecoration(
                    color: AppTheme.dividerColor.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    'Locked',
                    style: TextStyle(fontSize: 12, color: AppTheme.mutedColor),
                  ),
                ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildEarningOpportunities() {
    final opportunities = [
      {
        'title': 'Complete Your Profile',
        'description': 'Add your preferences and details',
        'points': 50,
        'icon': Icons.person,
        'completed': false,
      },
      {
        'title': 'Leave Your First Review',
        'description': 'Share your dining experience',
        'points': 100,
        'icon': Icons.star,
        'completed': false,
      },
      {
        'title': 'Make 5 Reservations',
        'description': 'Discover new restaurants',
        'points': 250,
        'icon': Icons.restaurant,
        'completed': false,
      },
      {
        'title': 'Refer a Friend',
        'description': 'Invite friends to join',
        'points': 500,
        'icon': Icons.people,
        'completed': false,
      },
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Earn More Points',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w600,
            color: AppTheme.onBackgroundColor,
          ),
        ),
        const SizedBox(height: 16),
        ...opportunities.map(
          (opportunity) => _buildOpportunityItem(opportunity),
        ),
      ],
    );
  }

  Widget _buildOpportunityItem(Map<String, dynamic> opportunity) {
    final completed = opportunity['completed'] as bool;

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppTheme.cardColor,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppTheme.dividerColor, width: 1),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: completed
                  ? AppTheme.secondaryColor.withOpacity(0.1)
                  : AppTheme.primaryColor.withOpacity(0.1),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(
              completed ? Icons.check : opportunity['icon'] as IconData,
              color: completed
                  ? AppTheme.secondaryColor
                  : AppTheme.primaryColor,
              size: 24,
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  opportunity['title'] as String,
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                    color: completed
                        ? AppTheme.mutedColor
                        : AppTheme.onBackgroundColor,
                    decoration: completed ? TextDecoration.lineThrough : null,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  opportunity['description'] as String,
                  style: TextStyle(fontSize: 14, color: AppTheme.mutedColor),
                ),
              ],
            ),
          ),
          Text(
            '+${opportunity['points']} pts',
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w600,
              color: completed ? AppTheme.mutedColor : AppTheme.primaryColor,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSignInPrompt() {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.stars, size: 64, color: AppTheme.mutedColor),
            const SizedBox(height: 16),
            Text(
              'Sign in to view rewards',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w500,
                color: AppTheme.mutedColor,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'Earn points with every reservation and unlock amazing rewards.',
              style: TextStyle(fontSize: 14, color: AppTheme.mutedColor),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 24),
            ElevatedButton(
              onPressed: () {
                // Navigate to login
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: AppTheme.primaryColor,
                foregroundColor: AppTheme.onPrimaryColor,
                padding: const EdgeInsets.symmetric(
                  horizontal: 24,
                  vertical: 12,
                ),
              ),
              child: const Text('Sign In'),
            ),
          ],
        ),
      ),
    );
  }

  List<Map<String, dynamic>> _getAvailableRewards(int currentPoints) {
    return [
      {
        'title': 'Free Appetizer',
        'description': 'Get a complimentary appetizer',
        'points': 250,
        'icon': Icons.local_dining,
        'canRedeem': currentPoints >= 250,
      },
      {
        'title': '10% Off Next Meal',
        'description': 'Save on your next reservation',
        'points': 500,
        'icon': Icons.percent,
        'canRedeem': currentPoints >= 500,
      },
      {
        'title': 'Free Dessert',
        'description': 'Enjoy a complimentary dessert',
        'points': 750,
        'icon': Icons.cake,
        'canRedeem': currentPoints >= 750,
      },
      {
        'title': 'Priority Seating',
        'description': 'Skip the wait with priority booking',
        'points': 1000,
        'icon': Icons.event_seat,
        'canRedeem': currentPoints >= 1000,
      },
      {
        'title': 'Free Main Course',
        'description': 'Get a complimentary main dish',
        'points': 1500,
        'icon': Icons.restaurant_menu,
        'canRedeem': currentPoints >= 1500,
      },
    ];
  }
}
