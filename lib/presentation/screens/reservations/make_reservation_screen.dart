import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/theme/app_theme.dart';
import '../../../domain/entities/restaurant.dart';
import '../../../domain/entities/reservation.dart';
import '../../providers/auth_provider.dart';
import '../../providers/reservation_provider.dart';

class MakeReservationScreen extends ConsumerStatefulWidget {
  final Restaurant restaurant;

  const MakeReservationScreen({super.key, required this.restaurant});

  @override
  ConsumerState<MakeReservationScreen> createState() =>
      _MakeReservationScreenState();
}

class _MakeReservationScreenState extends ConsumerState<MakeReservationScreen> {
  final _formKey = GlobalKey<FormState>();
  final _partySizeController = TextEditingController(text: '2');
  final _specialRequestsController = TextEditingController();
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _phoneController = TextEditingController();

  DateTime? _selectedDate;
  TimeOfDay? _selectedTime;
  String? _selectedOccasion;
  String? _selectedTablePreference;

  final List<String> _occasions = [
    'Birthday',
    'Anniversary',
    'Business Meeting',
    'Date Night',
    'Family Gathering',
    'Other',
  ];

  final List<String> _tablePreferences = [
    'Window seat',
    'Quiet corner',
    'Bar seating',
    'Outdoor patio',
    'Private room',
    'No preference',
  ];

  @override
  void initState() {
    super.initState();
    _loadUserData();
  }

  void _loadUserData() {
    final authState = ref.read(authStateProvider);
    final user = authState.user;

    if (user != null) {
      _nameController.text = user.name;
      _emailController.text = user.email;
      _phoneController.text = user.phoneNumber ?? '';
    }
  }

  @override
  void dispose() {
    _partySizeController.dispose();
    _specialRequestsController.dispose();
    _nameController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    super.dispose();
  }

  Future<void> _selectDate() async {
    final date = await showDatePicker(
      context: context,
      initialDate: DateTime.now().add(const Duration(days: 1)),
      firstDate: DateTime.now(),
      lastDate: DateTime.now().add(const Duration(days: 60)),
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: Theme.of(
              context,
            ).colorScheme.copyWith(primary: AppTheme.primaryColor),
          ),
          child: child!,
        );
      },
    );

    if (date != null) {
      setState(() {
        _selectedDate = date;
      });
    }
  }

  Future<void> _selectTime() async {
    final time = await showTimePicker(
      context: context,
      initialTime: const TimeOfDay(hour: 19, minute: 0),
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: Theme.of(
              context,
            ).colorScheme.copyWith(primary: AppTheme.primaryColor),
          ),
          child: child!,
        );
      },
    );

    if (time != null) {
      setState(() {
        _selectedTime = time;
      });
    }
  }

  Future<void> _makeReservation() async {
    if (!_formKey.currentState!.validate()) return;

    if (_selectedDate == null) {
      _showSnackBar('Please select a date', isError: true);
      return;
    }

    if (_selectedTime == null) {
      _showSnackBar('Please select a time', isError: true);
      return;
    }

    final authState = ref.read(authStateProvider);
    final user = authState.user;

    if (user == null) {
      _showSnackBar('Please sign in to make a reservation', isError: true);
      return;
    }

    final reservationDateTime = DateTime(
      _selectedDate!.year,
      _selectedDate!.month,
      _selectedDate!.day,
      _selectedTime!.hour,
      _selectedTime!.minute,
    );

    final contact = ReservationContact(
      name: _nameController.text.trim(),
      email: _emailController.text.trim(),
      phone: _phoneController.text.trim(),
    );

    await ref
        .read(reservationStateProvider.notifier)
        .makeReservation(
          userId: user.id,
          restaurantId: widget.restaurant.id,
          dateTime: reservationDateTime,
          partySize: int.parse(_partySizeController.text),
          specialRequests: _specialRequestsController.text.trim().isNotEmpty
              ? _specialRequestsController.text.trim()
              : null,
          tablePreference: _selectedTablePreference,
          occasion: _selectedOccasion,
          contact: contact,
        );

    final reservationState = ref.read(reservationStateProvider);

    if (reservationState.error != null) {
      _showSnackBar(reservationState.error!, isError: true);
    } else {
      _showSnackBar('Reservation created successfully!', isError: false);
      Navigator.of(context).pop();
    }
  }

  void _showSnackBar(String message, {required bool isError}) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: isError
            ? AppTheme.errorColor
            : AppTheme.secondaryColor,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final reservationState = ref.watch(reservationStateProvider);
    final isLoading = reservationState.isMakingReservation;

    return Scaffold(
      backgroundColor: AppTheme.backgroundColor,
      appBar: AppBar(
        backgroundColor: AppTheme.backgroundColor,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: AppTheme.onBackgroundColor),
          onPressed: () => Navigator.of(context).pop(),
        ),
        title: const Text(
          'Make Reservation',
          style: TextStyle(
            color: AppTheme.onBackgroundColor,
            fontSize: 18,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            // Restaurant Info
            _buildRestaurantInfo(),
            const SizedBox(height: 24),

            // Reservation Details Section
            const Text(
              'Reservation Details',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w600,
                color: AppTheme.onBackgroundColor,
              ),
            ),
            const SizedBox(height: 16),

            // Date and Time Selection
            Row(
              children: [
                Expanded(child: _buildDateSelector()),
                const SizedBox(width: 12),
                Expanded(child: _buildTimeSelector()),
              ],
            ),
            const SizedBox(height: 16),

            // Party Size
            TextFormField(
              controller: _partySizeController,
              keyboardType: TextInputType.number,
              style: const TextStyle(color: AppTheme.onSurfaceColor),
              decoration: InputDecoration(
                labelText: 'Party Size',
                labelStyle: TextStyle(color: AppTheme.mutedColor),
                hintText: 'Number of guests',
                hintStyle: TextStyle(color: AppTheme.mutedColor),
                prefixIcon: Icon(Icons.people, color: AppTheme.mutedColor),
                filled: true,
                fillColor: AppTheme.surfaceColor,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide(color: AppTheme.dividerColor),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide(color: AppTheme.dividerColor),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: const BorderSide(
                    color: AppTheme.primaryColor,
                    width: 2,
                  ),
                ),
              ),
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'Please enter party size';
                }
                final size = int.tryParse(value);
                if (size == null || size < 1 || size > 20) {
                  return 'Party size must be between 1 and 20';
                }
                return null;
              },
            ),
            const SizedBox(height: 16),

            // Contact Information Section
            const Text(
              'Contact Information',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w600,
                color: AppTheme.onBackgroundColor,
              ),
            ),
            const SizedBox(height: 16),

            // Name
            TextFormField(
              controller: _nameController,
              style: const TextStyle(color: AppTheme.onSurfaceColor),
              decoration: _buildInputDecoration(
                'Full Name',
                'Enter your name',
                Icons.person,
              ),
              validator: (value) {
                if (value == null || value.trim().isEmpty) {
                  return 'Please enter your name';
                }
                return null;
              },
            ),
            const SizedBox(height: 16),

            // Email
            TextFormField(
              controller: _emailController,
              keyboardType: TextInputType.emailAddress,
              style: const TextStyle(color: AppTheme.onSurfaceColor),
              decoration: _buildInputDecoration(
                'Email',
                'Enter your email',
                Icons.email,
              ),
              validator: (value) {
                if (value == null || value.trim().isEmpty) {
                  return 'Please enter your email';
                }
                if (!RegExp(
                  r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$',
                ).hasMatch(value)) {
                  return 'Please enter a valid email';
                }
                return null;
              },
            ),
            const SizedBox(height: 16),

            // Phone
            TextFormField(
              controller: _phoneController,
              keyboardType: TextInputType.phone,
              style: const TextStyle(color: AppTheme.onSurfaceColor),
              decoration: _buildInputDecoration(
                'Phone Number',
                'Enter your phone',
                Icons.phone,
              ),
              validator: (value) {
                if (value == null || value.trim().isEmpty) {
                  return 'Please enter your phone number';
                }
                return null;
              },
            ),
            const SizedBox(height: 16),

            // Occasion Dropdown
            DropdownButtonFormField<String>(
              value: _selectedOccasion,
              style: const TextStyle(color: AppTheme.onSurfaceColor),
              decoration: _buildInputDecoration(
                'Occasion (Optional)',
                'Select an occasion',
                Icons.celebration,
              ),
              dropdownColor: AppTheme.surfaceColor,
              items: _occasions.map((occasion) {
                return DropdownMenuItem<String>(
                  value: occasion,
                  child: Text(
                    occasion,
                    style: const TextStyle(color: AppTheme.onSurfaceColor),
                  ),
                );
              }).toList(),
              onChanged: (value) {
                setState(() {
                  _selectedOccasion = value;
                });
              },
            ),
            const SizedBox(height: 16),

            // Table Preference Dropdown
            DropdownButtonFormField<String>(
              value: _selectedTablePreference,
              style: const TextStyle(color: AppTheme.onSurfaceColor),
              decoration: _buildInputDecoration(
                'Table Preference (Optional)',
                'Select preference',
                Icons.table_restaurant,
              ),
              dropdownColor: AppTheme.surfaceColor,
              items: _tablePreferences.map((preference) {
                return DropdownMenuItem<String>(
                  value: preference,
                  child: Text(
                    preference,
                    style: const TextStyle(color: AppTheme.onSurfaceColor),
                  ),
                );
              }).toList(),
              onChanged: (value) {
                setState(() {
                  _selectedTablePreference = value;
                });
              },
            ),
            const SizedBox(height: 16),

            // Special Requests
            TextFormField(
              controller: _specialRequestsController,
              maxLines: 3,
              style: const TextStyle(color: AppTheme.onSurfaceColor),
              decoration: InputDecoration(
                labelText: 'Special Requests (Optional)',
                labelStyle: TextStyle(color: AppTheme.mutedColor),
                hintText: 'Any special dietary requirements or requests...',
                hintStyle: TextStyle(color: AppTheme.mutedColor),
                alignLabelWithHint: true,
                filled: true,
                fillColor: AppTheme.surfaceColor,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide(color: AppTheme.dividerColor),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide(color: AppTheme.dividerColor),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: const BorderSide(
                    color: AppTheme.primaryColor,
                    width: 2,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 24),

            // Reservation Summary
            _buildReservationSummary(),
            const SizedBox(height: 24),

            // Make Reservation Button
            SizedBox(
              width: double.infinity,
              height: 48,
              child: ElevatedButton(
                onPressed: isLoading ? null : _makeReservation,
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppTheme.primaryColor,
                  foregroundColor: AppTheme.onPrimaryColor,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: isLoading
                    ? const SizedBox(
                        height: 20,
                        width: 20,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          color: AppTheme.onPrimaryColor,
                        ),
                      )
                    : const Text(
                        'Confirm Reservation',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildRestaurantInfo() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppTheme.cardColor,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppTheme.dividerColor, width: 1),
      ),
      child: Row(
        children: [
          // Restaurant image placeholder
          Container(
            width: 60,
            height: 60,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(8),
              color: AppTheme.surfaceColor,
            ),
            child: widget.restaurant.imageUrl.isNotEmpty
                ? ClipRRect(
                    borderRadius: BorderRadius.circular(8),
                    child: Image.network(
                      widget.restaurant.imageUrl,
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) {
                        return const Icon(
                          Icons.restaurant,
                          color: AppTheme.mutedColor,
                        );
                      },
                    ),
                  )
                : const Icon(Icons.restaurant, color: AppTheme.mutedColor),
          ),
          const SizedBox(width: 16),

          // Restaurant details
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  widget.restaurant.name,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: AppTheme.onBackgroundColor,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  '${widget.restaurant.cuisine} • ${widget.restaurant.priceRange}',
                  style: TextStyle(fontSize: 14, color: AppTheme.mutedColor),
                ),
                const SizedBox(height: 4),
                Row(
                  children: [
                    const Icon(Icons.star, size: 16, color: Colors.amber),
                    const SizedBox(width: 4),
                    Text(
                      widget.restaurant.rating.toStringAsFixed(1),
                      style: const TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                        color: AppTheme.onBackgroundColor,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDateSelector() {
    return GestureDetector(
      onTap: _selectDate,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
        decoration: BoxDecoration(
          color: AppTheme.surfaceColor,
          border: Border.all(color: AppTheme.dividerColor),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Row(
          children: [
            Icon(Icons.calendar_today, color: AppTheme.mutedColor, size: 20),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                _selectedDate != null
                    ? '${_selectedDate!.day}/${_selectedDate!.month}/${_selectedDate!.year}'
                    : 'Select Date',
                style: TextStyle(
                  fontSize: 16,
                  color: _selectedDate != null
                      ? AppTheme.onSurfaceColor
                      : AppTheme.mutedColor,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTimeSelector() {
    return GestureDetector(
      onTap: _selectTime,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
        decoration: BoxDecoration(
          color: AppTheme.surfaceColor,
          border: Border.all(color: AppTheme.dividerColor),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Row(
          children: [
            Icon(Icons.access_time, color: AppTheme.mutedColor, size: 20),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                _selectedTime != null
                    ? _selectedTime!.format(context)
                    : 'Select Time',
                style: TextStyle(
                  fontSize: 16,
                  color: _selectedTime != null
                      ? AppTheme.onSurfaceColor
                      : AppTheme.mutedColor,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildReservationSummary() {
    return Container(
      padding: const EdgeInsets.all(16),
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
          const Text(
            'Reservation Summary',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w600,
              color: AppTheme.onBackgroundColor,
            ),
          ),
          const SizedBox(height: 12),
          if (_selectedDate != null && _selectedTime != null) ...[
            Row(
              children: [
                Icon(Icons.schedule, size: 16, color: AppTheme.primaryColor),
                const SizedBox(width: 8),
                Text(
                  '${_selectedDate!.day}/${_selectedDate!.month}/${_selectedDate!.year} at ${_selectedTime!.format(context)}',
                  style: const TextStyle(
                    fontSize: 14,
                    color: AppTheme.onBackgroundColor,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
          ],
          Row(
            children: [
              Icon(Icons.people, size: 16, color: AppTheme.primaryColor),
              const SizedBox(width: 8),
              Text(
                '${_partySizeController.text} ${int.tryParse(_partySizeController.text) == 1 ? 'person' : 'people'}',
                style: const TextStyle(
                  fontSize: 14,
                  color: AppTheme.onBackgroundColor,
                ),
              ),
            ],
          ),
          if (_selectedOccasion != null) ...[
            const SizedBox(height: 8),
            Row(
              children: [
                Icon(Icons.celebration, size: 16, color: AppTheme.primaryColor),
                const SizedBox(width: 8),
                Text(
                  _selectedOccasion!,
                  style: const TextStyle(
                    fontSize: 14,
                    color: AppTheme.onBackgroundColor,
                  ),
                ),
              ],
            ),
          ],
        ],
      ),
    );
  }

  InputDecoration _buildInputDecoration(
    String label,
    String hint,
    IconData icon,
  ) {
    return InputDecoration(
      labelText: label,
      labelStyle: TextStyle(color: AppTheme.mutedColor),
      hintText: hint,
      hintStyle: TextStyle(color: AppTheme.mutedColor),
      prefixIcon: Icon(icon, color: AppTheme.mutedColor),
      filled: true,
      fillColor: AppTheme.surfaceColor,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide(color: AppTheme.dividerColor),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide(color: AppTheme.dividerColor),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: AppTheme.primaryColor, width: 2),
      ),
    );
  }
}
