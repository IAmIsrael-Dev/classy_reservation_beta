import 'package:flutter/material.dart';
import 'rewards_constants.dart';
import '../../../core/theme/app_theme.dart';

class RewardsUtils {
  // Tier helper methods
  static int getTierIndex(String tier) {
    switch (tier.toLowerCase()) {
      case 'bronze':
        return 0;
      case 'silver':
        return 1;
      case 'gold':
        return 2;
      case 'platinum':
        return 3;
      default:
        return 0;
    }
  }

  static String getNextTier(String currentTier) {
    switch (currentTier.toLowerCase()) {
      case 'bronze':
        return 'Silver';
      case 'silver':
        return 'Gold';
      case 'gold':
        return 'Platinum';
      default:
        return 'Max Level';
    }
  }

  static int getNextTierPoints(String currentTier) {
    switch (currentTier.toLowerCase()) {
      case 'bronze':
        return RewardsConstants.tierPoints['silver']!;
      case 'silver':
        return RewardsConstants.tierPoints['gold']!;
      case 'gold':
        return RewardsConstants.tierPoints['platinum']!;
      default:
        return 0; // Max tier reached
    }
  }

  static IconData getTierIcon(String tier) {
    return RewardsConstants.tierIcons[tier.toLowerCase()] ?? Icons.shield;
  }

  static Color getTierColor(String tier) {
    return RewardsConstants.tierColors[tier.toLowerCase()] ??
        const Color(0xFFCD7F32);
  }

  static LinearGradient getTierGradient(String tier) {
    switch (tier.toLowerCase()) {
      case 'silver':
        return const LinearGradient(
          colors: [Color(0xFF9E9E9E), Color(0xFF757575)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        );
      case 'gold':
        return const LinearGradient(
          colors: [Color(0xFFFFD700), Color(0xFFB8860B)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        );
      case 'platinum':
        return const LinearGradient(
          colors: [Color(0xFFE5E4E2), Color(0xFF999999)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        );
      default: // bronze
        return const LinearGradient(
          colors: [Color(0xFFCD7F32), Color(0xFF8B4513)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        );
    }
  }

  // Rewards helper methods
  static List<Map<String, dynamic>> getAvailableRewards() {
    return RewardsConstants.availableRewards;
  }

  static List<Map<String, dynamic>> getEarningOpportunities() {
    return RewardsConstants.earningOpportunities;
  }

  static bool canRedeemReward(Map<String, dynamic> reward, int userPoints) {
    return userPoints >= (reward['points'] as int);
  }

  // Progress calculations
  static double calculateTierProgress(String currentTier, int currentPoints) {
    final nextTierPoints = getNextTierPoints(currentTier);
    if (nextTierPoints <= 0) return 1.0; // Max tier reached

    final currentTierMinPoints = getCurrentTierMinPoints(currentTier);
    final progressPoints = currentPoints - currentTierMinPoints;
    final totalPointsNeeded = nextTierPoints - currentTierMinPoints;

    return (progressPoints / totalPointsNeeded).clamp(0.0, 1.0);
  }

  static int getCurrentTierMinPoints(String tier) {
    return RewardsConstants.tierPoints[tier.toLowerCase()] ?? 0;
  }

  static int getPointsToNextTier(String currentTier, int currentPoints) {
    final nextTierPoints = getNextTierPoints(currentTier);
    if (nextTierPoints <= 0) return 0; // Max tier reached
    return (nextTierPoints - currentPoints).clamp(0, nextTierPoints);
  }

  // UI helper methods
  static String formatPoints(int points) {
    if (points >= 1000000) {
      return '${(points / 1000000).toStringAsFixed(1)}M';
    } else if (points >= 1000) {
      return '${(points / 1000).toStringAsFixed(1)}K';
    }
    return points.toString();
  }

  static Color getRewardStatusColor(
    Map<String, dynamic> reward,
    int userPoints,
  ) {
    return canRedeemReward(reward, userPoints)
        ? AppTheme.secondaryColor
        : AppTheme.surfaceColor;
  }

  static String getRewardStatusText(
    Map<String, dynamic> reward,
    int userPoints,
  ) {
    return canRedeemReward(reward, userPoints) ? 'Redeem' : 'Not Available';
  }
}
