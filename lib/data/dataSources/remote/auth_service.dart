import 'dart:async';
import 'package:classy_reservation_beta/data/models/user_model.dart';

class AuthService {
  static final AuthService _instance = AuthService._internal();
  factory AuthService() => _instance;
  AuthService._internal();

  User? _currentUser;
  final StreamController<User?> _userController =
      StreamController<User?>.broadcast();

  Stream<User?> get userStream => _userController.stream;
  User? get currentUser => _currentUser;
  bool get isLoggedIn => _currentUser != null;

  Future<AuthResult> signUp({
    required String name,
    required String email,
    required String password,
    required String phone,
  }) async {
    try {
      // Simulate API call
      await Future.delayed(const Duration(seconds: 2));

      // Mock successful signup
      final user = User(
        id: DateTime.now().millisecondsSinceEpoch,
        name: name,
        email: email,
        phone: phone,
        points: 0,
        tier: UserTier.bronze,
        favoriteRestaurants: [],
        preferences: UserPreferences(
          cuisines: [],
          ambiance: [],
          location: '',
          defaultGuests: 2,
        ),
        location: '',
        streakDays: 0,
        memberSince: DateTime.now().toString().split(' ')[0],
        totalReservations: 0,
      );

      _currentUser = user;
      _userController.add(user);

      return AuthResult.success(user);
    } catch (e) {
      return AuthResult.failure('Failed to create account. Please try again.');
    }
  }

  Future<AuthResult> signIn({
    required String email,
    required String password,
  }) async {
    try {
      // Simulate API call
      await Future.delayed(const Duration(seconds: 2));

      // Mock successful login with demo user
      final user = User(
        id: 1,
        name: "Sarah Johnson",
        email: email,
        phone: "+1 (555) 123-4567",
        points: 2847,
        tier: UserTier.silver,
        favoriteRestaurants: [1, 3, 15, 23, 30],
        preferences: UserPreferences(
          cuisines: ["Italian", "Japanese", "Mediterranean"],
          ambiance: ["Romantic", "Fine Dining"],
          location: "Downtown Seattle",
          defaultGuests: 2,
        ),
        location: "Downtown Seattle",
        streakDays: 12,
        memberSince: "March 2023",
        totalReservations: 47,
      );

      _currentUser = user;
      _userController.add(user);

      return AuthResult.success(user);
    } catch (e) {
      return AuthResult.failure('Invalid email or password.');
    }
  }

  Future<void> signOut() async {
    _currentUser = null;
    _userController.add(null);
  }

  Future<bool> resetPassword(String email) async {
    try {
      // Simulate API call
      await Future.delayed(const Duration(seconds: 1));
      return true;
    } catch (e) {
      return false;
    }
  }

  void dispose() {
    _userController.close();
  }
}

class AuthResult {
  final bool isSuccess;
  final User? user;
  final String? errorMessage;

  AuthResult.success(this.user) : isSuccess = true, errorMessage = null;
  AuthResult.failure(this.errorMessage) : isSuccess = false, user = null;
}
