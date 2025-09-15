import 'package:equatable/equatable.dart';
import '../../entities/reservation.dart';
import '../../repositories/reservation_repository.dart';
import '../../../core/error/failures.dart';
import '../../../core/usecase/usecase.dart';

class GetUserReservations
    implements UseCase<List<Reservation>, GetUserReservationsParams> {
  final ReservationRepository repository;

  GetUserReservations(this.repository);

  @override
  Future<Result<List<Reservation>>> call(
    GetUserReservationsParams params,
  ) async {
    return await repository.getUserReservations(
      userId: params.userId,
      status: params.status,
      limit: params.limit,
    );
  }
}

class GetUserReservationsParams extends Equatable {
  final String userId;
  final ReservationStatus? status;
  final int? limit;

  const GetUserReservationsParams({
    required this.userId,
    this.status,
    this.limit,
  });

  @override
  List<Object?> get props => [userId, status, limit];
}
