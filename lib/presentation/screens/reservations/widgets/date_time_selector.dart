import 'package:flutter/material.dart';
import '../../../../core/theme/app_theme.dart';
import '../reservation_constants.dart';

class DateTimeSelector extends StatelessWidget {
  final DateTime? selectedDate;
  final TimeOfDay? selectedTime;
  final VoidCallback onDateTap;
  final VoidCallback onTimeTap;

  const DateTimeSelector({
    super.key,
    required this.selectedDate,
    required this.selectedTime,
    required this.onDateTap,
    required this.onTimeTap,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // Date Selection
        GestureDetector(
          onTap: onDateTap,
          child: Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: AppTheme.surfaceColor,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: AppTheme.dividerColor, width: 1),
            ),
            child: Row(
              children: [
                Icon(
                  Icons.calendar_today,
                  color: AppTheme.mutedColor,
                  size: 20,
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        ReservationConstants.dateLabel,
                        style: TextStyle(
                          fontSize: 12,
                          color: AppTheme.mutedColor,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        selectedDate != null
                            ? _formatDate(selectedDate!)
                            : ReservationConstants.selectDatePlaceholder,
                        style: TextStyle(
                          fontSize: 16,
                          color: selectedDate != null
                              ? AppTheme.onSurfaceColor
                              : AppTheme.mutedColor,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                ),
                Icon(Icons.chevron_right, color: AppTheme.mutedColor, size: 20),
              ],
            ),
          ),
        ),
        const SizedBox(height: 16),

        // Time Selection
        GestureDetector(
          onTap: onTimeTap,
          child: Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: AppTheme.surfaceColor,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: AppTheme.dividerColor, width: 1),
            ),
            child: Row(
              children: [
                Icon(Icons.access_time, color: AppTheme.mutedColor, size: 20),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        ReservationConstants.timeLabel,
                        style: TextStyle(
                          fontSize: 12,
                          color: AppTheme.mutedColor,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        selectedTime != null
                            ? selectedTime!.format(context)
                            : ReservationConstants.selectTimePlaceholder,
                        style: TextStyle(
                          fontSize: 16,
                          color: selectedTime != null
                              ? AppTheme.onSurfaceColor
                              : AppTheme.mutedColor,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                ),
                Icon(Icons.chevron_right, color: AppTheme.mutedColor, size: 20),
              ],
            ),
          ),
        ),
      ],
    );
  }

  String _formatDate(DateTime date) {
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
    return '${months[date.month - 1]} ${date.day}, ${date.year}';
  }
}
