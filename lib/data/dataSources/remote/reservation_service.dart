import 'package:cloud_firestore/cloud_firestore.dart';
import '../../../core/error/failures.dart';
import '../../../core/usecase/usecase.dart';
import '../../../domain/entities/reservation.dart';
import '../../models/reservation_model.dart';

abstract class ReservationService {
  Future<Result<ReservationModel>> createReservation({
    required String userId,
    required String restaurantId,
    required DateTime dateTime,
    required int partySize,
    String? specialRequests,
    String? tablePreference,
    String? occasion,
    required ReservationContact contact,
  });

  Future<Result<List<ReservationModel>>> getUserReservations({
    required String userId,
    ReservationStatus? status,
    int? limit,
  });

  Future<Result<ReservationModel>> getReservationById({
    required String reservationId,
  });

  Future<Result<ReservationModel>> updateReservation({
    required String reservationId,
    DateTime? dateTime,
    int? partySize,
    String? specialRequests,
    String? tablePreference,
    String? occasion,
    ReservationContact? contact,
  });

  Future<Result<void>> cancelReservation({required String reservationId});
}

class ReservationServiceImpl implements ReservationService {
  final FirebaseFirestore _firestore;

  ReservationServiceImpl({FirebaseFirestore? firestore})
    : _firestore = firestore ?? FirebaseFirestore.instance;

  @override
  Future<Result<ReservationModel>> createReservation({
    required String userId,
    required String restaurantId,
    required DateTime dateTime,
    required int partySize,
    String? specialRequests,
    String? tablePreference,
    String? occasion,
    required ReservationContact contact,
  }) async {
    try {
      // Get restaurant details for the reservation
      final restaurantDoc = await _firestore
          .collection('restaurants')
          .doc(restaurantId)
          .get();

      if (!restaurantDoc.exists) {
        return (data: null, error: const ServerFailure('Restaurant not found'));
      }

      final restaurantData = restaurantDoc.data()!;
      final reservationId = _firestore.collection('reservations').doc().id;

      final reservation = ReservationModel(
        id: reservationId,
        userId: userId,
        restaurantId: restaurantId,
        restaurantName: restaurantData['name'] ?? '',
        restaurantImageUrl:
            (restaurantData['imageUrls'] as List?)?.isNotEmpty == true
            ? restaurantData['imageUrls'][0]
            : '',
        dateTime: dateTime,
        partySize: partySize,
        status: ReservationStatus.pending,
        specialRequests: specialRequests,
        tablePreference: tablePreference,
        occasion: occasion,
        createdAt: DateTime.now(),
        confirmationNumber: _generateConfirmationNumber(),
        contact: ReservationContactModel(
          name: contact.name,
          email: contact.email,
          phone: contact.phone,
        ),
      );

      await _firestore
          .collection('reservations')
          .doc(reservationId)
          .set(reservation.toFirestore());

      return (data: reservation, error: null);
    } catch (e) {
      return (
        data: null,
        error: ServerFailure('Failed to create reservation: ${e.toString()}'),
      );
    }
  }

  @override
  Future<Result<List<ReservationModel>>> getUserReservations({
    required String userId,
    ReservationStatus? status,
    int? limit,
  }) async {
    try {
      Query query = _firestore
          .collection('reservations')
          .where('userId', isEqualTo: userId)
          .orderBy('dateTime', descending: true);

      if (status != null) {
        query = query.where(
          'status',
          isEqualTo: status.toString().split('.').last,
        );
      }

      if (limit != null) {
        query = query.limit(limit);
      }

      final querySnapshot = await query.get();
      final reservations = querySnapshot.docs
          .map(
            (doc) => ReservationModel.fromFirestore(
              doc.data() as Map<String, dynamic>,
              doc.id,
            ),
          )
          .toList();

      return (data: reservations, error: null);
    } catch (e) {
      return (
        data: null,
        error: ServerFailure(
          'Failed to get user reservations: ${e.toString()}',
        ),
      );
    }
  }

  @override
  Future<Result<ReservationModel>> getReservationById({
    required String reservationId,
  }) async {
    try {
      final doc = await _firestore
          .collection('reservations')
          .doc(reservationId)
          .get();

      if (!doc.exists) {
        return (
          data: null,
          error: const ServerFailure('Reservation not found'),
        );
      }

      final reservation = ReservationModel.fromFirestore(doc.data()!, doc.id);
      return (data: reservation, error: null);
    } catch (e) {
      return (
        data: null,
        error: ServerFailure('Failed to get reservation: ${e.toString()}'),
      );
    }
  }

  @override
  Future<Result<ReservationModel>> updateReservation({
    required String reservationId,
    DateTime? dateTime,
    int? partySize,
    String? specialRequests,
    String? tablePreference,
    String? occasion,
    ReservationContact? contact,
  }) async {
    try {
      final doc = await _firestore
          .collection('reservations')
          .doc(reservationId)
          .get();

      if (!doc.exists) {
        return (
          data: null,
          error: const ServerFailure('Reservation not found'),
        );
      }

      final existingReservation = ReservationModel.fromFirestore(
        doc.data()!,
        doc.id,
      );

      // Create updated reservation
      final updatedReservation = existingReservation.copyWith(
        dateTime: dateTime,
        partySize: partySize,
        specialRequests: specialRequests,
        tablePreference: tablePreference,
        occasion: occasion,
        contact: contact != null
            ? ReservationContactModel(
                name: contact.name,
                email: contact.email,
                phone: contact.phone,
              )
            : null,
        updatedAt: DateTime.now(),
      );

      await _firestore
          .collection('reservations')
          .doc(reservationId)
          .update(updatedReservation.toFirestore());

      return (data: updatedReservation, error: null);
    } catch (e) {
      return (
        data: null,
        error: ServerFailure('Failed to update reservation: ${e.toString()}'),
      );
    }
  }

  @override
  Future<Result<void>> cancelReservation({
    required String reservationId,
  }) async {
    try {
      await _firestore.collection('reservations').doc(reservationId).update({
        'status': ReservationStatus.cancelled.toString().split('.').last,
        'updatedAt': DateTime.now().toIso8601String(),
      });

      return (data: null, error: null);
    } catch (e) {
      return (
        data: null,
        error: ServerFailure('Failed to cancel reservation: ${e.toString()}'),
      );
    }
  }

  String _generateConfirmationNumber() {
    // Generate a 6-character confirmation number
    const chars = 'ABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789';
    final random = DateTime.now().millisecondsSinceEpoch;
    return List.generate(
      6,
      (index) => chars[(random + index) % chars.length],
    ).join();
  }
}
