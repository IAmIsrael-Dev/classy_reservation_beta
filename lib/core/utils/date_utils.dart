import 'package:intl/intl.dart';

class AppDateUtils {
  // Date Formatters
  static final DateFormat _dateFormat = DateFormat('MMM dd, yyyy');
  static final DateFormat _timeFormat = DateFormat('h:mm a');
  static final DateFormat _dateTimeFormat = DateFormat(
    'MMM dd, yyyy at h:mm a',
  );
  static final DateFormat _shortDateFormat = DateFormat('MM/dd/yy');
  static final DateFormat _apiDateFormat = DateFormat('yyyy-MM-dd');
  static final DateFormat _apiDateTimeFormat = DateFormat(
    'yyyy-MM-ddTHH:mm:ss.SSSZ',
  );
  static final DateFormat _dayOfWeekFormat = DateFormat('EEEE');
  static final DateFormat _monthDayFormat = DateFormat('MMM dd');
  static final DateFormat _timeOnlyFormat = DateFormat('HH:mm');

  // Current date and time getters
  static DateTime get now => DateTime.now();
  static DateTime get today => DateTime(now.year, now.month, now.day);
  static DateTime get tomorrow => today.add(const Duration(days: 1));
  static DateTime get yesterday => today.subtract(const Duration(days: 1));

  // Format date to display string
  static String formatDate(DateTime date) {
    return _dateFormat.format(date);
  }

  // Format time to display string
  static String formatTime(DateTime dateTime) {
    return _timeFormat.format(dateTime);
  }

  // Format date and time to display string
  static String formatDateTime(DateTime dateTime) {
    return _dateTimeFormat.format(dateTime);
  }

  // Format date to short display string
  static String formatShortDate(DateTime date) {
    return _shortDateFormat.format(date);
  }

  // Format date for API requests
  static String formatApiDate(DateTime date) {
    return _apiDateFormat.format(date);
  }

  // Format date and time for API requests
  static String formatApiDateTime(DateTime dateTime) {
    return _apiDateTimeFormat.format(dateTime);
  }

  // Parse API date string to DateTime
  static DateTime? parseApiDate(String dateString) {
    try {
      return _apiDateFormat.parse(dateString);
    } catch (e) {
      return null;
    }
  }

  // Parse API date time string to DateTime
  static DateTime? parseApiDateTime(String dateTimeString) {
    try {
      return _apiDateTimeFormat.parse(dateTimeString);
    } catch (e) {
      return null;
    }
  }

  // Get relative date string (Today, Tomorrow, Yesterday, or formatted date)
  static String getRelativeDateString(DateTime date) {
    final targetDate = DateTime(date.year, date.month, date.day);

    if (targetDate == today) {
      return 'Today';
    } else if (targetDate == tomorrow) {
      return 'Tomorrow';
    } else if (targetDate == yesterday) {
      return 'Yesterday';
    } else if (targetDate.isAfter(today) &&
        targetDate.isBefore(today.add(const Duration(days: 7)))) {
      return _dayOfWeekFormat.format(date);
    } else {
      return formatDate(date);
    }
  }

  // Get relative date and time string
  static String getRelativeDateTimeString(DateTime dateTime) {
    final dateString = getRelativeDateString(dateTime);
    final timeString = formatTime(dateTime);

    if (dateString == 'Today' ||
        dateString == 'Tomorrow' ||
        dateString == 'Yesterday') {
      return '$dateString at $timeString';
    } else {
      return '$dateString, $timeString';
    }
  }

  // Get time ago string (2 minutes ago, 1 hour ago, etc.)
  static String getTimeAgoString(DateTime dateTime) {
    final difference = now.difference(dateTime);

    if (difference.inDays > 7) {
      return formatDate(dateTime);
    } else if (difference.inDays > 0) {
      return '${difference.inDays} ${difference.inDays == 1 ? 'day' : 'days'} ago';
    } else if (difference.inHours > 0) {
      return '${difference.inHours} ${difference.inHours == 1 ? 'hour' : 'hours'} ago';
    } else if (difference.inMinutes > 0) {
      return '${difference.inMinutes} ${difference.inMinutes == 1 ? 'minute' : 'minutes'} ago';
    } else {
      return 'Just now';
    }
  }

  // Get remaining time string (in 2 hours, in 3 days, etc.)
  static String getRemainingTimeString(DateTime dateTime) {
    final difference = dateTime.difference(now);

    if (difference.isNegative) {
      return 'Past due';
    } else if (difference.inDays > 0) {
      return 'in ${difference.inDays} ${difference.inDays == 1 ? 'day' : 'days'}';
    } else if (difference.inHours > 0) {
      return 'in ${difference.inHours} ${difference.inHours == 1 ? 'hour' : 'hours'}';
    } else if (difference.inMinutes > 0) {
      return 'in ${difference.inMinutes} ${difference.inMinutes == 1 ? 'minute' : 'minutes'}';
    } else {
      return 'Now';
    }
  }

  // Check if date is today
  static bool isToday(DateTime date) {
    return DateTime(date.year, date.month, date.day) == today;
  }

  // Check if date is tomorrow
  static bool isTomorrow(DateTime date) {
    return DateTime(date.year, date.month, date.day) == tomorrow;
  }

  // Check if date is yesterday
  static bool isYesterday(DateTime date) {
    return DateTime(date.year, date.month, date.day) == yesterday;
  }

  // Check if date is this week
  static bool isThisWeek(DateTime date) {
    final startOfWeek = today.subtract(Duration(days: today.weekday - 1));
    final endOfWeek = startOfWeek.add(const Duration(days: 6));
    final targetDate = DateTime(date.year, date.month, date.day);

    return targetDate.isAtSameMomentAs(startOfWeek) ||
        (targetDate.isAfter(startOfWeek) && targetDate.isBefore(endOfWeek)) ||
        targetDate.isAtSameMomentAs(endOfWeek);
  }

  // Check if date is this month
  static bool isThisMonth(DateTime date) {
    return date.year == now.year && date.month == now.month;
  }

  // Check if date is this year
  static bool isThisYear(DateTime date) {
    return date.year == now.year;
  }

  // Get start of day
  static DateTime startOfDay(DateTime date) {
    return DateTime(date.year, date.month, date.day);
  }

  // Get end of day
  static DateTime endOfDay(DateTime date) {
    return DateTime(date.year, date.month, date.day, 23, 59, 59, 999);
  }

  // Get start of week (Monday)
  static DateTime startOfWeek(DateTime date) {
    final startOfDay = DateTime(date.year, date.month, date.day);
    return startOfDay.subtract(Duration(days: date.weekday - 1));
  }

  // Get end of week (Sunday)
  static DateTime endOfWeek(DateTime date) {
    return startOfWeek(date).add(
      const Duration(
        days: 6,
        hours: 23,
        minutes: 59,
        seconds: 59,
        milliseconds: 999,
      ),
    );
  }

  // Get start of month
  static DateTime startOfMonth(DateTime date) {
    return DateTime(date.year, date.month, 1);
  }

  // Get end of month
  static DateTime endOfMonth(DateTime date) {
    return DateTime(date.year, date.month + 1, 0, 23, 59, 59, 999);
  }

  // Add business days (skipping weekends)
  static DateTime addBusinessDays(DateTime date, int days) {
    DateTime result = date;
    int remainingDays = days.abs();
    final increment = days > 0 ? 1 : -1;

    while (remainingDays > 0) {
      result = result.add(Duration(days: increment));
      if (result.weekday < 6) {
        // Monday = 1, Sunday = 7
        remainingDays--;
      }
    }

    return result;
  }

  // Check if date is a weekend
  static bool isWeekend(DateTime date) {
    return date.weekday == DateTime.saturday || date.weekday == DateTime.sunday;
  }

  // Check if date is a weekday
  static bool isWeekday(DateTime date) {
    return !isWeekend(date);
  }

  // Get age from birth date
  static int getAge(DateTime birthDate) {
    final today = DateTime.now();
    int age = today.year - birthDate.year;

    if (today.month < birthDate.month ||
        (today.month == birthDate.month && today.day < birthDate.day)) {
      age--;
    }

    return age;
  }

  // Get duration between two dates in human readable format
  static String getDurationString(DateTime start, DateTime end) {
    final duration = end.difference(start);

    if (duration.inDays > 0) {
      return '${duration.inDays} ${duration.inDays == 1 ? 'day' : 'days'}';
    } else if (duration.inHours > 0) {
      return '${duration.inHours} ${duration.inHours == 1 ? 'hour' : 'hours'}';
    } else if (duration.inMinutes > 0) {
      return '${duration.inMinutes} ${duration.inMinutes == 1 ? 'minute' : 'minutes'}';
    } else {
      return 'Less than a minute';
    }
  }

  // Format month and day only
  static String formatMonthDay(DateTime date) {
    return _monthDayFormat.format(date);
  }

  // Format time in 24-hour format
  static String formatTime24Hour(DateTime dateTime) {
    return _timeOnlyFormat.format(dateTime);
  }

  // Get day of week name
  static String getDayOfWeekName(DateTime date) {
    return _dayOfWeekFormat.format(date);
  }

  // Check if time is in business hours (9 AM - 10 PM by default)
  static bool isBusinessHours(
    DateTime dateTime, {
    int startHour = 9,
    int endHour = 22,
  }) {
    final hour = dateTime.hour;
    return hour >= startHour && hour < endHour;
  }

  // Get next business day
  static DateTime getNextBusinessDay(DateTime date) {
    DateTime nextDay = date.add(const Duration(days: 1));
    while (isWeekend(nextDay)) {
      nextDay = nextDay.add(const Duration(days: 1));
    }
    return nextDay;
  }

  // Get previous business day
  static DateTime getPreviousBusinessDay(DateTime date) {
    DateTime previousDay = date.subtract(const Duration(days: 1));
    while (isWeekend(previousDay)) {
      previousDay = previousDay.subtract(const Duration(days: 1));
    }
    return previousDay;
  }

  // Round time to nearest interval (e.g., 15 minutes)
  static DateTime roundToNearestInterval(
    DateTime dateTime,
    int intervalMinutes,
  ) {
    final minutes = dateTime.minute;
    final remainder = minutes % intervalMinutes;

    if (remainder == 0) {
      return dateTime;
    }

    final roundedMinutes = remainder < intervalMinutes / 2
        ? minutes - remainder
        : minutes + (intervalMinutes - remainder);

    return DateTime(
      dateTime.year,
      dateTime.month,
      dateTime.day,
      dateTime.hour,
      roundedMinutes,
    );
  }

  // Get list of dates in a range
  static List<DateTime> getDateRange(DateTime start, DateTime end) {
    final dates = <DateTime>[];
    DateTime currentDate = DateTime(start.year, start.month, start.day);
    final endDate = DateTime(end.year, end.month, end.day);

    while (currentDate.isBefore(endDate) ||
        currentDate.isAtSameMomentAs(endDate)) {
      dates.add(currentDate);
      currentDate = currentDate.add(const Duration(days: 1));
    }

    return dates;
  }

  // Validate if date is within allowed booking range
  static bool isValidBookingDate(
    DateTime date, {
    int maxAdvanceDays = 90,
    int minAdvanceHours = 2,
  }) {
    final now = DateTime.now();
    final minBookingTime = now.add(Duration(hours: minAdvanceHours));
    final maxBookingTime = now.add(Duration(days: maxAdvanceDays));

    return date.isAfter(minBookingTime) && date.isBefore(maxBookingTime);
  }

  // Get time slots for a given date
  static List<DateTime> getTimeSlots(
    DateTime date, {
    int startHour = 9,
    int endHour = 22,
    int intervalMinutes = 30,
  }) {
    final slots = <DateTime>[];
    DateTime currentSlot = DateTime(date.year, date.month, date.day, startHour);
    final endTime = DateTime(date.year, date.month, date.day, endHour);

    while (currentSlot.isBefore(endTime)) {
      slots.add(currentSlot);
      currentSlot = currentSlot.add(Duration(minutes: intervalMinutes));
    }

    return slots;
  }
}
