import 'package:flutter/material.dart';

class RewardsConstants {
  // Tier configurations
  static const Map<String, int> tierPoints = {
    'bronze': 0,
    'silver': 1000,
    'gold': 5000,
    'platinum': 15000,
  };

  static const Map<String, IconData> tierIcons = {
    'bronze': Icons.shield,
    'silver': Icons.military_tech,
    'gold': Icons.emoji_events,
    'platinum': Icons.diamond,
  };

  static const Map<String, Color> tierColors = {
    'bronze': Color(0xFFCD7F32),
    'silver': Color(0xFF9E9E9E),
    'gold': Color(0xFFFFD700),
    'platinum': Color(0xFFE5E4E2),
  };

  // Available rewards
  static final List<Map<String, dynamic>> availableRewards = [
    {
      'id': 'free_appetizer',
      'title': 'Free Appetizer',
      'description':
          'Get a complimentary appetizer at any participating restaurant',
      'points': 500,
      'icon': Icons.restaurant_menu,
    },
    {
      'id': 'discount_10',
      'title': '10% Off Your Bill',
      'description': 'Save 10% on your total bill (up to \$20 discount)',
      'points': 750,
      'icon': Icons.percent,
    },
    {
      'id': 'priority_booking',
      'title': 'Priority Booking',
      'description': 'Skip the waitlist and get priority booking for 30 days',
      'points': 1000,
      'icon': Icons.schedule,
    },
    {
      'id': 'free_dessert',
      'title': 'Free Dessert',
      'description': 'Enjoy a complimentary dessert with your meal',
      'points': 300,
      'icon': Icons.cake,
    },
    {
      'id': 'vip_experience',
      'title': 'VIP Dining Experience',
      'description': 'Premium table, complimentary wine, and special service',
      'points': 2500,
      'icon': Icons.star,
    },
    {
      'id': 'free_delivery',
      'title': 'Free Delivery',
      'description': 'Free delivery on your next 5 orders',
      'points': 400,
      'icon': Icons.delivery_dining,
    },
  ];

  // Earning opportunities
  static final List<Map<String, dynamic>> earningOpportunities = [
    {
      'id': 'make_reservation',
      'title': 'Make a Reservation',
      'description': 'Earn points for every confirmed reservation',
      'points': 50,
      'icon': Icons.event_available,
    },
    {
      'id': 'complete_dining',
      'title': 'Complete Your Dining',
      'description': 'Get bonus points when you show up and dine',
      'points': 100,
      'icon': Icons.restaurant,
    },
    {
      'id': 'write_review',
      'title': 'Write a Review',
      'description': 'Share your experience and earn points',
      'points': 25,
      'icon': Icons.rate_review,
    },
    {
      'id': 'refer_friend',
      'title': 'Refer a Friend',
      'description':
          'Invite friends and earn when they make their first reservation',
      'points': 200,
      'icon': Icons.person_add,
    },
    {
      'id': 'social_share',
      'title': 'Share on Social Media',
      'description': 'Share your dining experience on social platforms',
      'points': 15,
      'icon': Icons.share,
    },
    {
      'id': 'birthday_bonus',
      'title': 'Birthday Bonus',
      'description': 'Special points bonus during your birthday month',
      'points': 500,
      'icon': Icons.cake_outlined,
    },
  ];
}
