import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../domain/entities/reservation.dart';
import '../../domain/usecases/reservations/make_reservation.dart';
import '../../core/usecase/usecase.dart';
import '../../core/error/failures.dart';
import '../../core/providers/dependency_injection.dart';

// Providers for use cases
final makeReservationProvider = Provider<MakeReservation>((ref) {
  final reservationRepository = ref.read(reservationRepositoryProvider);
  return MakeReservation(reservationRepository);
});

// Reservation state provider
final reservationStateProvider =
    StateNotifierProvider<ReservationNotifier, ReservationState>((ref) {
      final makeReservation = ref.read(makeReservationProvider);

      return ReservationNotifier(makeReservation: makeReservation);
    });

class ReservationState {
  final List<Reservation> userReservations;
  final List<Reservation> upcomingReservations;
  final List<Reservation> pastReservations;
  final bool isLoading;
  final bool isMakingReservation;
  final String? error;

  const ReservationState({
    this.userReservations = const [],
    this.upcomingReservations = const [],
    this.pastReservations = const [],
    this.isLoading = false,
    this.isMakingReservation = false,
    this.error,
  });

  ReservationState copyWith({
    List<Reservation>? userReservations,
    List<Reservation>? upcomingReservations,
    List<Reservation>? pastReservations,
    bool? isLoading,
    bool? isMakingReservation,
    String? error,
  }) {
    return ReservationState(
      userReservations: userReservations ?? this.userReservations,
      upcomingReservations: upcomingReservations ?? this.upcomingReservations,
      pastReservations: pastReservations ?? this.pastReservations,
      isLoading: isLoading ?? this.isLoading,
      isMakingReservation: isMakingReservation ?? this.isMakingReservation,
      error: error,
    );
  }
}

class ReservationNotifier extends StateNotifier<ReservationState> {
  final MakeReservation _makeReservation;

  ReservationNotifier({required MakeReservation makeReservation})
    : _makeReservation = makeReservation,
      super(const ReservationState());

  Future<void> makeReservation({
    required String userId,
    required String restaurantId,
    required DateTime dateTime,
    required int partySize,
    String? specialRequests,
    String? tablePreference,
    String? occasion,
    required ReservationContact contact,
  }) async {
    state = state.copyWith(isMakingReservation: true, error: null);

    final result = await _makeReservation(
      MakeReservationParams(
        userId: userId,
        restaurantId: restaurantId,
        dateTime: dateTime,
        partySize: partySize,
        specialRequests: specialRequests,
        tablePreference: tablePreference,
        occasion: occasion,
        contact: contact,
      ),
    );

    if (result.error != null) {
      state = state.copyWith(
        isMakingReservation: false,
        error: _getErrorMessage(result.error!),
      );
    } else {
      // Add the new reservation to the list
      final newReservations = [...state.userReservations, result.data!];
      state = state.copyWith(
        userReservations: newReservations,
        isMakingReservation: false,
        error: null,
      );
    }
  }

  void clearError() {
    state = state.copyWith(error: null);
  }

  String _getErrorMessage(Failure failure) {
    if (failure is ServerFailure) {
      return failure.message;
    } else if (failure is NetworkFailure) {
      return 'Network error. Please check your connection.';
    } else {
      return 'An unexpected error occurred.';
    }
  }
}
