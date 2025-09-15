import '../../../core/theme/app_theme.dart';

class ReservationConstants {
  static const int defaultPartySize = 2;
  static const int maxAdvanceDays = 90;
  static const int minAdvanceHours = 2;
  static const int defaultReservationHour = 19;
  static const int defaultReservationMinute = 0;

  // Messages
  static const String selectDateMessage = 'Please select a date';
  static const String selectTimeMessage = 'Please select a time';
  static const String reservationSuccessMessage =
      'Reservation created successfully!';
  static const String reservationFailedMessage =
      'Failed to create reservation. Please try again.';

  // Form Labels
  static const String dateLabel = 'Date';
  static const String timeLabel = 'Time';
  static const String partySizeLabel = 'Party Size';
  static const String partySizeHint = 'Number of guests';
  static const String specialRequestsLabel = 'Special Requests (Optional)';
  static const String specialRequestsHint =
      'Any dietary restrictions, seating preferences, etc.';
  static const String selectDatePlaceholder = 'Select date';
  static const String selectTimePlaceholder = 'Select time';

  // Summary Labels
  static const String reservationSummaryTitle = 'Reservation Summary';
  static const String makeReservationButtonText = 'Make Reservation';
  static const String processingText = 'Processing...';
}
