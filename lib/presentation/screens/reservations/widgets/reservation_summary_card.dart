import 'package:flutter/material.dart';
import '../../../../core/theme/app_theme.dart';
import '../reservation_constants.dart';

class ReservationSummaryCard extends StatelessWidget {
  final DateTime? selectedDate;
  final TimeOfDay? selectedTime;
  final String partySize;
  final String restaurantName;

  const ReservationSummaryCard({
    super.key,
    required this.selectedDate,
    required this.selectedTime,
    required this.partySize,
    required this.restaurantName,
  });

  @override
  Widget build(BuildContext context) {
    if (selectedDate == null || selectedTime == null) {
      return const SizedBox.shrink();
    }

    final reservationDateTime = DateTime(
      selectedDate!.year,
      selectedDate!.month,
      selectedDate!.day,
      selectedTime!.hour,
      selectedTime!.minute,
    );

    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppTheme.primaryColor.withOpacity(0.05),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: AppTheme.primaryColor.withOpacity(0.2),
          width: 1,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            ReservationConstants.reservationSummaryTitle,
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w600,
              color: AppTheme.primaryColor,
            ),
          ),
          const SizedBox(height: 16),

          _buildSummaryRow(Icons.event, _formatDateTime(reservationDateTime)),
          const SizedBox(height: 8),

          _buildSummaryRow(
            Icons.people,
            '$partySize ${int.tryParse(partySize) == 1 ? 'person' : 'people'}',
          ),
          const SizedBox(height: 8),

          _buildSummaryRow(Icons.restaurant, restaurantName),
        ],
      ),
    );
  }

  Widget _buildSummaryRow(IconData icon, String text) {
    return Row(
      children: [
        Icon(icon, size: 16, color: AppTheme.primaryColor),
        const SizedBox(width: 8),
        Expanded(
          child: Text(
            text,
            style: const TextStyle(
              fontSize: 14,
              color: AppTheme.onBackgroundColor,
            ),
          ),
        ),
      ],
    );
  }

  String _formatDateTime(DateTime dateTime) {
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
    final dateString =
        '${months[dateTime.month - 1]} ${dateTime.day}, ${dateTime.year}';

    final hour = dateTime.hour == 0
        ? 12
        : (dateTime.hour > 12 ? dateTime.hour - 12 : dateTime.hour);
    final minute = dateTime.minute.toString().padLeft(2, '0');
    final amPm = dateTime.hour >= 12 ? 'PM' : 'AM';

    return '$dateString at $hour:$minute $amPm';
  }
}
