import 'package:equatable/equatable.dart';
import '../../entities/reservation.dart';
import '../../repositories/reservation_repository.dart';
import '../../../core/error/failures.dart';
import '../../../core/usecase/usecase.dart';

class MakeReservation implements UseCase<Reservation, MakeReservationParams> {
  final ReservationRepository repository;

  MakeReservation(this.repository);

  @override
  Future<Result<Reservation>> call(MakeReservationParams params) async {
    return await repository.createReservation(
      userId: params.userId,
      restaurantId: params.restaurantId,
      dateTime: params.dateTime,
      partySize: params.partySize,
      specialRequests: params.specialRequests,
      tablePreference: params.tablePreference,
      occasion: params.occasion,
      contact: params.contact,
    );
  }
}

class MakeReservationParams extends Equatable {
  final String userId;
  final String restaurantId;
  final DateTime dateTime;
  final int partySize;
  final String? specialRequests;
  final String? tablePreference;
  final String? occasion;
  final ReservationContact contact;

  const MakeReservationParams({
    required this.userId,
    required this.restaurantId,
    required this.dateTime,
    required this.partySize,
    this.specialRequests,
    this.tablePreference,
    this.occasion,
    required this.contact,
  });

  @override
  List<Object?> get props => [
    userId,
    restaurantId,
    dateTime,
    partySize,
    specialRequests,
    tablePreference,
    occasion,
    contact,
  ];
}
