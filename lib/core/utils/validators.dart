class Validators {
  // Email validation
  static String? validateEmail(String? value) {
    if (value == null || value.isEmpty) {
      return 'Email is required';
    }

    final emailRegex = RegExp(
      r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$',
    );
    if (!emailRegex.hasMatch(value)) {
      return 'Please enter a valid email address';
    }

    return null;
  }

  // Password validation
  static String? validatePassword(String? value) {
    if (value == null || value.isEmpty) {
      return 'Password is required';
    }

    if (value.length < 6) {
      return 'Password must be at least 6 characters long';
    }

    return null;
  }

  // Confirm password validation
  static String? validateConfirmPassword(String? value, String password) {
    if (value == null || value.isEmpty) {
      return 'Please confirm your password';
    }

    if (value != password) {
      return 'Passwords do not match';
    }

    return null;
  }

  // Name validation
  static String? validateName(String? value) {
    if (value == null || value.isEmpty) {
      return 'Name is required';
    }

    if (value.trim().length < 2) {
      return 'Name must be at least 2 characters long';
    }

    return null;
  }

  // Phone number validation
  static String? validatePhoneNumber(String? value) {
    if (value == null || value.isEmpty) {
      return null; // Phone number is optional
    }

    final phoneRegex = RegExp(r'^\+?[\d\s\-\(\)]{10,}$');
    if (!phoneRegex.hasMatch(value)) {
      return 'Please enter a valid phone number';
    }

    return null;
  }

  // Party size validation
  static String? validatePartySize(String? value) {
    if (value == null || value.isEmpty) {
      return 'Party size is required';
    }

    final partySize = int.tryParse(value);
    if (partySize == null) {
      return 'Please enter a valid number';
    }

    if (partySize < 1) {
      return 'Party size must be at least 1';
    }

    if (partySize > 20) {
      return 'Party size cannot exceed 20 people';
    }

    return null;
  }

  // Special requests validation
  static String? validateSpecialRequests(String? value) {
    if (value != null && value.length > 500) {
      return 'Special requests cannot exceed 500 characters';
    }

    return null;
  }

  // Reservation date validation
  static String? validateReservationDate(DateTime? date) {
    if (date == null) {
      return 'Please select a date';
    }

    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final selectedDate = DateTime(date.year, date.month, date.day);

    if (selectedDate.isBefore(today)) {
      return 'Cannot make reservations for past dates';
    }

    // Limit reservations to 90 days in advance
    final maxDate = today.add(const Duration(days: 90));
    if (selectedDate.isAfter(maxDate)) {
      return 'Cannot make reservations more than 90 days in advance';
    }

    return null;
  }

  // Reservation time validation
  static String? validateReservationTime(DateTime? dateTime) {
    if (dateTime == null) {
      return 'Please select a time';
    }

    final now = DateTime.now();

    // Check if the reservation is in the past
    if (dateTime.isBefore(now)) {
      return 'Cannot make reservations for past times';
    }

    // Check business hours (assuming 11 AM to 10 PM)
    final hour = dateTime.hour;
    if (hour < 11 || hour >= 22) {
      return 'Reservations are only available between 11:00 AM and 10:00 PM';
    }

    // Check minimum advance booking (30 minutes)
    final minAdvanceTime = now.add(const Duration(minutes: 30));
    if (dateTime.isBefore(minAdvanceTime)) {
      return 'Reservations must be made at least 30 minutes in advance';
    }

    return null;
  }

  // Address validation
  static String? validateAddress(String? value) {
    if (value != null && value.isNotEmpty && value.trim().length < 5) {
      return 'Please enter a valid address';
    }

    return null;
  }

  // City validation
  static String? validateCity(String? value) {
    if (value != null && value.isNotEmpty && value.trim().length < 2) {
      return 'Please enter a valid city';
    }

    return null;
  }

  // State validation
  static String? validateState(String? value) {
    if (value != null && value.isNotEmpty && value.trim().length < 2) {
      return 'Please enter a valid state';
    }

    return null;
  }

  // ZIP code validation
  static String? validateZipCode(String? value) {
    if (value == null || value.isEmpty) {
      return null; // ZIP code is optional
    }

    final zipRegex = RegExp(r'^\d{5}(-\d{4})?$');
    if (!zipRegex.hasMatch(value)) {
      return 'Please enter a valid ZIP code';
    }

    return null;
  }

  // Date of birth validation
  static String? validateDateOfBirth(DateTime? date) {
    if (date == null) {
      return null; // Date of birth is optional
    }

    final now = DateTime.now();
    final age = now.year - date.year;

    if (date.isAfter(now)) {
      return 'Date of birth cannot be in the future';
    }

    if (age > 120) {
      return 'Please enter a valid date of birth';
    }

    return null;
  }

  // Generic required field validation
  static String? validateRequired(String? value, String fieldName) {
    if (value == null || value.trim().isEmpty) {
      return '$fieldName is required';
    }

    return null;
  }

  // Generic length validation
  static String? validateLength(
    String? value,
    String fieldName, {
    int? minLength,
    int? maxLength,
  }) {
    if (value == null || value.isEmpty) {
      return null;
    }

    if (minLength != null && value.length < minLength) {
      return '$fieldName must be at least $minLength characters long';
    }

    if (maxLength != null && value.length > maxLength) {
      return '$fieldName cannot exceed $maxLength characters';
    }

    return null;
  }
}
