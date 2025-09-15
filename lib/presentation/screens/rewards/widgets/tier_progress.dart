import 'package:flutter/material.dart';
import '../../../../core/theme/app_theme.dart';

class TierProgress extends StatelessWidget {
  final dynamic user;

  const TierProgress({super.key, required this.user});

  @override
  Widget build(BuildContext context) {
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
          const Text(
            'Tier Progress',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w600,
              color: AppTheme.onBackgroundColor,
            ),
          ),
          const SizedBox(height: 16),
          const Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Gold',
                style: TextStyle(
                  fontSize: 14,
                  color: AppTheme.mutedColor,
                  fontWeight: FontWeight.w500,
                ),
              ),
              Text(
                'Platinum',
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
            value: 0.5,
            backgroundColor: AppTheme.dividerColor,
            valueColor: AlwaysStoppedAnimation<Color>(AppTheme.secondaryColor),
            minHeight: 8,
          ),
          const SizedBox(height: 12),
          Text(
            '1250 points to Platinum',
            style: TextStyle(fontSize: 14, color: AppTheme.mutedColor),
          ),
        ],
      ),
    );
  }
}
