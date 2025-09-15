import '../entities/reservation.dart';
import '../../core/error/failures.dart';
import '../../core/usecase/usecase.dart';

abstract class ReservationRepository {
  Future<Result<Reservation>> createReservation({
    required String userId,
    required String restaurantId,
    required DateTime dateTime,
    required int partySize,
    String? specialRequests,
    String? tablePreference,
    String? occasion,
    required ReservationContact contact,
  });

  Future<Result<List<Reservation>>> getUserReservations({
    required String userId,
    ReservationStatus? status,
    int? limit,
  });

  Future<Result<Reservation>> getReservationById({
    required String reservationId,
  });

  Future<Result<Reservation>> updateReservation({
    required String reservationId,
    DateTime? dateTime,
    int? partySize,
    String? specialRequests,
    String? tablePreference,
    String? occasion,
    ReservationContact? contact,
  });

  Future<Result<void>> cancelReservation({required String reservationId});

  Future<Result<List<DateTime>>> getAvailableTimeSlots({
    required String restaurantId,
    required DateTime date,
    required int partySize,
  });

  Future<Result<List<Reservation>>> getUpcomingReservations({
    required String userId,
    int? limit,
  });

  Future<Result<List<Reservation>>> getPastReservations({
    required String userId,
    int? limit,
  });
}
