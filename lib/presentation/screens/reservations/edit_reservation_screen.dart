import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/theme/app_theme.dart';
import '../../../domain/entities/reservation.dart';
import '../../providers/reservation_provider.dart';

class EditReservationScreen extends ConsumerStatefulWidget {
  final Reservation reservation;

  const EditReservationScreen({super.key, required this.reservation});

  @override
  ConsumerState<EditReservationScreen> createState() =>
      _EditReservationScreenState();
}

class _EditReservationScreenState extends ConsumerState<EditReservationScreen> {
  final _formKey = GlobalKey<FormState>();
  final _partySizeController = TextEditingController();
  final _specialRequestsController = TextEditingController();

  DateTime? _selectedDate;
  TimeOfDay? _selectedTime;

  @override
  void initState() {
    super.initState();
    _loadReservationData();
  }

  void _loadReservationData() {
    _partySizeController.text = widget.reservation.partySize.toString();
    _specialRequestsController.text = widget.reservation.specialRequests ?? '';
    _selectedDate = widget.reservation.dateTime;
    _selectedTime = TimeOfDay.fromDateTime(widget.reservation.dateTime);
  }

  @override
  void dispose() {
    _partySizeController.dispose();
    _specialRequestsController.dispose();
    super.dispose();
  }

  Future<void> _selectDate() async {
    final date = await showDatePicker(
      context: context,
      initialDate: _selectedDate ?? DateTime.now().add(const Duration(days: 1)),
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
      initialTime: _selectedTime ?? const TimeOfDay(hour: 19, minute: 0),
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

  Future<void> _updateReservation() async {
    if (!_formKey.currentState!.validate()) return;

    if (_selectedDate == null) {
      _showSnackBar('Please select a date', isError: true);
      return;
    }

    if (_selectedTime == null) {
      _showSnackBar('Please select a time', isError: true);
      return;
    }

    final reservationDateTime = DateTime(
      _selectedDate!.year,
      _selectedDate!.month,
      _selectedDate!.day,
      _selectedTime!.hour,
      _selectedTime!.minute,
    );

    // Check if anything has changed
    final hasChanges =
        reservationDateTime != widget.reservation.dateTime ||
        int.parse(_partySizeController.text) != widget.reservation.partySize ||
        _specialRequestsController.text.trim() !=
            (widget.reservation.specialRequests ?? '');

    if (!hasChanges) {
      Navigator.pop(context);
      return;
    }

    // TODO: Implement update reservation logic
    _showSnackBar('Reservation updated successfully!', isError: false);
    Navigator.pop(context);
  }

  Future<void> _showCancelDialog() async {
    final result = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: AppTheme.cardColor,
        title: const Text(
          'Cancel Reservation',
          style: TextStyle(color: AppTheme.onBackgroundColor),
        ),
        content: Text(
          'Are you sure you want to cancel this reservation?',
          style: TextStyle(color: AppTheme.mutedColor),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: Text(
              'Keep Reservation',
              style: TextStyle(color: AppTheme.mutedColor),
            ),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text(
              'Cancel Reservation',
              style: TextStyle(color: AppTheme.errorColor),
            ),
          ),
        ],
      ),
    );

    if (result == true && mounted) {
      // TODO: Implement cancel reservation logic
      _showSnackBar('Reservation cancelled successfully', isError: false);
      Navigator.pop(context);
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
    final isLoading = reservationState.isLoading;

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
          'Edit Reservation',
          style: TextStyle(
            color: AppTheme.onBackgroundColor,
            fontSize: 18,
            fontWeight: FontWeight.w600,
          ),
        ),
        actions: [
          if (widget.reservation.canBeCancelled)
            TextButton(
              onPressed: _showCancelDialog,
              child: const Text(
                'Cancel',
                style: TextStyle(
                  color: AppTheme.errorColor,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
        ],
      ),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            // Current Reservation Info
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: AppTheme.cardColor,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: AppTheme.dividerColor, width: 1),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        'Current Reservation',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                          color: AppTheme.onBackgroundColor,
                        ),
                      ),
                      _buildStatusBadge(widget.reservation.status),
                    ],
                  ),
                  const SizedBox(height: 12),

                  Text(
                    widget.reservation.restaurantName,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                      color: AppTheme.onBackgroundColor,
                    ),
                  ),
                  const SizedBox(height: 8),

                  if (widget.reservation.confirmationNumber?.isNotEmpty == true)
                    Row(
                      children: [
                        Icon(
                          Icons.confirmation_number,
                          size: 16,
                          color: AppTheme.mutedColor,
                        ),
                        const SizedBox(width: 8),
                        Text(
                          'Confirmation: ${widget.reservation.confirmationNumber}',
                          style: TextStyle(
                            fontSize: 12,
                            color: AppTheme.mutedColor,
                          ),
                        ),
                      ],
                    ),
                ],
              ),
            ),
            const SizedBox(height: 24),

            // Edit Form
            const Text(
              'Update Reservation Details',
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

            // Updated Reservation Summary
            _buildReservationSummary(),
            const SizedBox(height: 24),

            // Update Button
            SizedBox(
              width: double.infinity,
              height: 48,
              child: ElevatedButton(
                onPressed: isLoading ? null : _updateReservation,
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
                        'Update Reservation',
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
            'Updated Reservation Summary',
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
        ],
      ),
    );
  }
}
