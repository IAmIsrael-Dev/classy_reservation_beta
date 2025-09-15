import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../data/datasources/local/local_storage_service.dart';
import '../../data/datasources/remote/firebase_auth_service.dart';
import '../../data/datasources/remote/restaurant_service.dart';
import '../../data/datasources/remote/reservation_service.dart';
import '../../data/repositories_impl/auth_repository_impl.dart';
import '../../data/repositories_impl/restaurant_repository_impl.dart';
import '../../data/repositories_impl/reservation_repository_impl.dart';
import '../../domain/repositories/auth_repository.dart';
import '../../domain/repositories/restaurant_repository.dart';
import '../../domain/repositories/reservation_repository.dart';
import 'firebase_providers.dart';

// Service providers
final firebaseAuthServiceProvider = Provider<FirebaseAuthService>((ref) {
  final firebaseAuth = ref.watch(firebaseAuthProvider);
  final firestore = ref.watch(firestoreProvider);
  return FirebaseAuthServiceImpl(
    firebaseAuth: firebaseAuth,
    firestore: firestore,
  );
});

final restaurantServiceProvider = Provider<RestaurantService>((ref) {
  final firestore = ref.watch(firestoreProvider);
  return RestaurantServiceImpl(ref:ref, firestore: firestore);
});

final reservationServiceProvider = Provider<ReservationService>((ref) {
  final firestore = ref.watch(firestoreProvider);
  return ReservationServiceImpl(firestore: firestore);
});

final localStorageServiceProvider = Provider<LocalStorageService>((ref) {
  return LocalStorageServiceImpl();
});

// Repository providers
final authRepositoryProvider = Provider<AuthRepository>((ref) {
  final authService = ref.watch(firebaseAuthServiceProvider);
  return AuthRepositoryImpl(authService: authService);
});

final restaurantRepositoryProvider = Provider<RestaurantRepository>((ref) {
  final restaurantService = ref.watch(restaurantServiceProvider);
  final localStorageService = ref.watch(localStorageServiceProvider);
  return RestaurantRepositoryImpl(
    restaurantService: restaurantService,
    localStorageService: localStorageService,
    ref: ref,
  );
});

final reservationRepositoryProvider = Provider<ReservationRepository>((ref) {
  final reservationService = ref.watch(reservationServiceProvider);
  return ReservationRepositoryImpl(reservationService: reservationService);
});
