import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/theme/app_theme.dart';
import '../../../domain/entities/reservation.dart';
import '../../providers/auth_provider.dart';
import '../search/search_screen.dart';

class ReservationsScreen extends ConsumerStatefulWidget {
  const ReservationsScreen({super.key});

  @override
  ConsumerState<ReservationsScreen> createState() => _ReservationsScreenState();
}

class _ReservationsScreenState extends ConsumerState<ReservationsScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final authState = ref.watch(authStateProvider);
    final user = authState.user;

    return Scaffold(
      backgroundColor: AppTheme.backgroundColor,
      appBar: AppBar(
        backgroundColor: AppTheme.backgroundColor,
        elevation: 0,
        title: const Text(
          'My Reservations',
          style: TextStyle(
            color: AppTheme.onBackgroundColor,
            fontSize: 18,
            fontWeight: FontWeight.w600,
          ),
        ),
        bottom: TabBar(
          controller: _tabController,
          labelColor: AppTheme.primaryColor,
          unselectedLabelColor: AppTheme.mutedColor,
          indicatorColor: AppTheme.primaryColor,
          labelStyle: const TextStyle(
            fontWeight: FontWeight.w600,
            fontSize: 14,
          ),
          unselectedLabelStyle: const TextStyle(
            fontWeight: FontWeight.w500,
            fontSize: 14,
          ),
          tabs: const [
            Tab(text: 'Upcoming'),
            Tab(text: 'Past'),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          _buildUpcomingReservations(user?.id),
          _buildPastReservations(user?.id),
        ],
      ),
    );
  }

  Widget _buildUpcomingReservations(String? userId) {
    if (userId == null) {
      return _buildAuthRequiredState();
    }

    // Mock data for now - in real implementation, this would fetch from repository
    final upcomingReservations = <Reservation>[];

    if (upcomingReservations.isEmpty) {
      return _buildEmptyUpcomingState();
    }

    return _buildReservationsList(upcomingReservations);
  }

  Widget _buildPastReservations(String? userId) {
    if (userId == null) {
      return _buildAuthRequiredState();
    }

    // Mock data for now - in real implementation, this would fetch from repository
    final pastReservations = <Reservation>[];

    if (pastReservations.isEmpty) {
      return _buildEmptyPastState();
    }

    return _buildReservationsList(pastReservations);
  }

  Widget _buildAuthRequiredState() {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.person_outline, size: 64, color: AppTheme.mutedColor),
            const SizedBox(height: 16),
            Text(
              'Sign in required',
              style: TextStyle(
                fontSize: 18,
                color: AppTheme.onBackgroundColor,
                fontWeight: FontWeight.w500,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'Please sign in to view your reservations.',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 14, color: AppTheme.mutedColor),
            ),
            const SizedBox(height: 24),
            ElevatedButton(
              onPressed: () {
                // Navigate to login screen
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

  Widget _buildEmptyUpcomingState() {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.calendar_today_outlined,
              size: 64,
              color: AppTheme.mutedColor,
            ),
            const SizedBox(height: 16),
            Text(
              'No upcoming reservations',
              style: TextStyle(
                fontSize: 18,
                color: AppTheme.onBackgroundColor,
                fontWeight: FontWeight.w500,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'Ready to discover amazing restaurants? Start by searching for your next dining experience.',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 14, color: AppTheme.mutedColor),
            ),
            const SizedBox(height: 24),
            ElevatedButton(
              onPressed: () {
                Navigator.of(context).push(
                  MaterialPageRoute(builder: (context) => const SearchScreen()),
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: AppTheme.primaryColor,
                foregroundColor: AppTheme.onPrimaryColor,
                padding: const EdgeInsets.symmetric(
                  horizontal: 24,
                  vertical: 12,
                ),
              ),
              child: const Text('Find Restaurants'),
            ),
            const SizedBox(height: 12),
            OutlinedButton(
              onPressed: () {
                // Navigate to browse popular restaurants
              },
              style: OutlinedButton.styleFrom(
                foregroundColor: AppTheme.primaryColor,
                side: const BorderSide(color: AppTheme.primaryColor),
                padding: const EdgeInsets.symmetric(
                  horizontal: 24,
                  vertical: 12,
                ),
              ),
              child: const Text('Browse Popular'),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildEmptyPastState() {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.history, size: 64, color: AppTheme.mutedColor),
            const SizedBox(height: 16),
            Text(
              'No past reservations',
              style: TextStyle(
                fontSize: 18,
                color: AppTheme.onBackgroundColor,
                fontWeight: FontWeight.w500,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'Your dining history will appear here after you complete your first reservation.',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 14, color: AppTheme.mutedColor),
            ),
            const SizedBox(height: 24),
            ElevatedButton(
              onPressed: () {
                Navigator.of(context).push(
                  MaterialPageRoute(builder: (context) => const SearchScreen()),
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: AppTheme.primaryColor,
                foregroundColor: AppTheme.onPrimaryColor,
                padding: const EdgeInsets.symmetric(
                  horizontal: 24,
                  vertical: 12,
                ),
              ),
              child: const Text('Make Your First Reservation'),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildReservationsList(List<Reservation> reservations) {
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: reservations.length,
      itemBuilder: (context, index) {
        final reservation = reservations[index];
        return Padding(
          padding: const EdgeInsets.only(bottom: 16),
          child: _buildReservationCard(reservation),
        );
      },
    );
  }

  Widget _buildReservationCard(Reservation reservation) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppTheme.cardColor,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppTheme.dividerColor, width: 1),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Restaurant info and status
          Row(
            children: [
              // Restaurant image
              Container(
                width: 60,
                height: 60,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(8),
                  color: AppTheme.surfaceColor,
                ),
                child: reservation.restaurantImageUrl.isNotEmpty
                    ? ClipRRect(
                        borderRadius: BorderRadius.circular(8),
                        child: Image.network(
                          reservation.restaurantImageUrl,
                          fit: BoxFit.cover,
                          errorBuilder: (context, error, stackTrace) {
                            return const Icon(
                              Icons.restaurant,
                              color: AppTheme.mutedColor,
                              size: 24,
                            );
                          },
                        ),
                      )
                    : const Icon(
                        Icons.restaurant,
                        color: AppTheme.mutedColor,
                        size: 24,
                      ),
              ),
              const SizedBox(width: 12),

              // Restaurant name and details
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      reservation.restaurantName,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: AppTheme.onBackgroundColor,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      '${reservation.partySize} ${reservation.partySize == 1 ? 'person' : 'people'}',
                      style: TextStyle(
                        fontSize: 14,
                        color: AppTheme.mutedColor,
                      ),
                    ),
                  ],
                ),
              ),

              // Status badge
              _buildStatusBadge(reservation.status),
            ],
          ),

          const SizedBox(height: 16),

          // Date and time
          Row(
            children: [
              Icon(Icons.access_time, size: 16, color: AppTheme.mutedColor),
              const SizedBox(width: 8),
              Text(
                _formatDateTime(reservation.dateTime),
                style: TextStyle(
                  fontSize: 14,
                  color: AppTheme.onBackgroundColor,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),

          if (reservation.confirmationNumber?.isNotEmpty == true) ...[
            const SizedBox(height: 8),
            Row(
              children: [
                Icon(
                  Icons.confirmation_number_outlined,
                  size: 16,
                  color: AppTheme.mutedColor,
                ),
                const SizedBox(width: 8),
                Text(
                  'Confirmation: ${reservation.confirmationNumber}',
                  style: TextStyle(fontSize: 14, color: AppTheme.mutedColor),
                ),
              ],
            ),
          ],

          // Action buttons
          if (reservation.canBeCancelled || reservation.canBeModified) ...[
            const SizedBox(height: 16),
            Row(
              children: [
                if (reservation.canBeModified)
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () {
                        // Navigate to modify reservation
                      },
                      style: OutlinedButton.styleFrom(
                        foregroundColor: AppTheme.primaryColor,
                        side: const BorderSide(color: AppTheme.primaryColor),
                      ),
                      child: const Text('Modify'),
                    ),
                  ),
                if (reservation.canBeCancelled && reservation.canBeModified)
                  const SizedBox(width: 12),
                if (reservation.canBeCancelled)
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () {
                        _showCancelDialog(reservation);
                      },
                      style: OutlinedButton.styleFrom(
                        foregroundColor: AppTheme.errorColor,
                        side: const BorderSide(color: AppTheme.errorColor),
                      ),
                      child: const Text('Cancel'),
                    ),
                  ),
              ],
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildStatusBadge(ReservationStatus status) {
    Color backgroundColor;
    Color textColor;

    switch (status) {
      case ReservationStatus.confirmed:
        backgroundColor = AppTheme.secondaryColor.withOpacity(0.1);
        textColor = AppTheme.secondaryColor;
        break;
      case ReservationStatus.pending:
        backgroundColor = Colors.orange.withOpacity(0.1);
        textColor = Colors.orange;
        break;
      case ReservationStatus.cancelled:
        backgroundColor = AppTheme.errorColor.withOpacity(0.1);
        textColor = AppTheme.errorColor;
        break;
      case ReservationStatus.completed:
        backgroundColor = Colors.green.withOpacity(0.1);
        textColor = Colors.green;
        break;
      case ReservationStatus.noShow:
        backgroundColor = AppTheme.mutedColor.withOpacity(0.1);
        textColor = AppTheme.mutedColor;
        break;
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Text(
        status.name.toUpperCase(),
        style: TextStyle(
          fontSize: 10,
          fontWeight: FontWeight.w600,
          color: textColor,
        ),
      ),
    );
  }

  void _showCancelDialog(Reservation reservation) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          backgroundColor: AppTheme.cardColor,
          title: const Text(
            'Cancel Reservation',
            style: TextStyle(color: AppTheme.onBackgroundColor),
          ),
          content: Text(
            'Are you sure you want to cancel your reservation at ${reservation.restaurantName}?',
            style: TextStyle(color: AppTheme.mutedColor),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: Text(
                'Keep Reservation',
                style: TextStyle(color: AppTheme.mutedColor),
              ),
            ),
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
                // TODO: Implement cancellation logic
              },
              child: const Text(
                'Cancel Reservation',
                style: TextStyle(color: AppTheme.errorColor),
              ),
            ),
          ],
        );
      },
    );
  }

  String _formatDateTime(DateTime dateTime) {
    final now = DateTime.now();
    final tomorrow = DateTime(now.year, now.month, now.day + 1);
    final date = DateTime(dateTime.year, dateTime.month, dateTime.day);

    String dateString;
    if (date == DateTime(now.year, now.month, now.day)) {
      dateString = 'Today';
    } else if (date == tomorrow) {
      dateString = 'Tomorrow';
    } else {
      final months = [
        'Jan',
        'Feb',
        'Mar',
        'Apr',
        'May',
        'Jun',
        'Jul',
        'Aug',
        'Sep',
        'Oct',
        'Nov',
        'Dec',
      ];
      dateString = '${months[dateTime.month - 1]} ${dateTime.day}';
    }

    final hour = dateTime.hour == 0
        ? 12
        : (dateTime.hour > 12 ? dateTime.hour - 12 : dateTime.hour);
    final minute = dateTime.minute.toString().padLeft(2, '0');
    final amPm = dateTime.hour >= 12 ? 'PM' : 'AM';

    return '$dateString at $hour:$minute $amPm';
  }
}
