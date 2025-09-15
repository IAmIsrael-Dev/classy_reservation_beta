import '../../domain/entities/reservation.dart';
import '../../domain/repositories/reservation_repository.dart';
import '../../core/error/failures.dart';
import '../../core/usecase/usecase.dart';
import '../datasources/remote/reservation_service.dart';

class ReservationRepositoryImpl implements ReservationRepository {
  final ReservationService _reservationService;

  ReservationRepositoryImpl({required ReservationService reservationService})
    : _reservationService = reservationService;

  @override
  Future<Result<Reservation>> createReservation({
    required String userId,
    required String restaurantId,
    required DateTime dateTime,
    required int partySize,
    String? specialRequests,
    String? tablePreference,
    String? occasion,
    required ReservationContact contact,
  }) async {
    final result = await _reservationService.createReservation(
      userId: userId,
      restaurantId: restaurantId,
      dateTime: dateTime,
      partySize: partySize,
      specialRequests: specialRequests,
      tablePreference: tablePreference,
      occasion: occasion,
      contact: contact,
    );

    // Convert ReservationModel to Reservation entity
    if (result.data != null) {
      return (data: result.data as Reservation, error: result.error);
    }
    return (data: null, error: result.error);
  }

  @override
  Future<Result<List<Reservation>>> getUserReservations({
    required String userId,
    ReservationStatus? status,
    int? limit,
  }) async {
    final result = await _reservationService.getUserReservations(
      userId: userId,
      status: status,
      limit: limit,
    );

    // Convert List<ReservationModel> to List<Reservation>
    if (result.data != null) {
      final reservations = result.data!.cast<Reservation>();
      return (data: reservations, error: result.error);
    }
    return (data: null, error: result.error);
  }

  @override
  Future<Result<Reservation>> getReservationById({
    required String reservationId,
  }) async {
    final result = await _reservationService.getReservationById(
      reservationId: reservationId,
    );

    // Convert ReservationModel to Reservation entity
    if (result.data != null) {
      return (data: result.data as Reservation, error: result.error);
    }
    return (data: null, error: result.error);
  }

  @override
  Future<Result<Reservation>> updateReservation({
    required String reservationId,
    DateTime? dateTime,
    int? partySize,
    String? specialRequests,
    String? tablePreference,
    String? occasion,
    ReservationContact? contact,
  }) async {
    final result = await _reservationService.updateReservation(
      reservationId: reservationId,
      dateTime: dateTime,
      partySize: partySize,
      specialRequests: specialRequests,
      tablePreference: tablePreference,
      occasion: occasion,
      contact: contact,
    );

    // Convert ReservationModel to Reservation entity
    if (result.data != null) {
      return (data: result.data as Reservation, error: result.error);
    }
    return (data: null, error: result.error);
  }

  @override
  Future<Result<void>> cancelReservation({
    required String reservationId,
  }) async {
    return await _reservationService.cancelReservation(
      reservationId: reservationId,
    );
  }

  @override
  Future<Result<List<DateTime>>> getAvailableTimeSlots({
    required String restaurantId,
    required DateTime date,
    required int partySize,
  }) async {
    // TODO: Implement time slot availability logic
    // This would typically involve checking existing reservations and restaurant capacity
    return (data: _generateDefaultTimeSlots(date), error: null);
  }

  @override
  Future<Result<List<Reservation>>> getUpcomingReservations({
    required String userId,
    int? limit,
  }) async {
    final result = await getUserReservations(userId: userId, limit: limit);
    if (result.error != null) {
      return (data: null, error: result.error);
    }

    final now = DateTime.now();
    final upcomingReservations =
        result.data
            ?.where(
              (reservation) =>
                  reservation.dateTime.isAfter(now) &&
                  (reservation.status == ReservationStatus.pending ||
                      reservation.status == ReservationStatus.confirmed),
            )
            .toList() ??
        [];

    return (data: upcomingReservations, error: null);
  }

  @override
  Future<Result<List<Reservation>>> getPastReservations({
    required String userId,
    int? limit,
  }) async {
    final result = await getUserReservations(userId: userId, limit: limit);
    if (result.error != null) {
      return (data: null, error: result.error);
    }

    final now = DateTime.now();
    final pastReservations =
        result.data
            ?.where((reservation) => reservation.dateTime.isBefore(now))
            .toList() ??
        [];

    return (data: pastReservations, error: null);
  }

  List<DateTime> _generateDefaultTimeSlots(DateTime date) {
    // Generate default time slots (this is a simplified implementation)
    final timeSlots = <DateTime>[];
    final baseDate = DateTime(date.year, date.month, date.day);

    // Generate slots from 5:00 PM to 10:00 PM with 30-minute intervals
    for (int hour = 17; hour <= 22; hour++) {
      for (int minute = 0; minute < 60; minute += 30) {
        if (hour == 22 && minute > 0) break; // Stop at 10:00 PM
        timeSlots.add(baseDate.add(Duration(hours: hour, minutes: minute)));
      }
    }

    return timeSlots;
  }
}
