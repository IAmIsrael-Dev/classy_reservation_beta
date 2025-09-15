import 'package:firebase_auth/firebase_auth.dart' as firebase_auth;
import 'package:cloud_firestore/cloud_firestore.dart';
import '../../../core/error/failures.dart';
import '../../../core/usecase/usecase.dart';
import '../../models/user_model.dart';

abstract class FirebaseAuthService {
  Future<Result<UserModel>> signInWithEmailAndPassword({
    required String email,
    required String password,
  });

  Future<Result<UserModel>> signUpWithEmailAndPassword({
    required String email,
    required String password,
    required String name,
    String? phoneNumber,
  });

  Future<Result<void>> signOut();

  Future<Result<UserModel?>> getCurrentUser();

  Future<Result<void>> sendPasswordResetEmail({required String email});

  Stream<Result<UserModel?>> get authStateChanges;
}

class FirebaseAuthServiceImpl implements FirebaseAuthService {
  final firebase_auth.FirebaseAuth _firebaseAuth;
  final FirebaseFirestore _firestore;

  FirebaseAuthServiceImpl({
    firebase_auth.FirebaseAuth? firebaseAuth,
    FirebaseFirestore? firestore,
  }) : _firebaseAuth = firebaseAuth ?? firebase_auth.FirebaseAuth.instance,
       _firestore = firestore ?? FirebaseFirestore.instance;

  @override
  Future<Result<UserModel>> signInWithEmailAndPassword({
    required String email,
    required String password,
  }) async {
    try {
      final credential = await _firebaseAuth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );

      if (credential.user == null) {
        return (data: null, error: const AuthFailure('Sign in failed'));
      }

      final userDoc = await _firestore
          .collection('users')
          .doc(credential.user!.uid)
          .get();

      if (!userDoc.exists) {
        return (data: null, error: const AuthFailure('User data not found'));
      }

      final userData = UserModel.fromFirestore(userDoc.data()!, userDoc.id);
      return (data: userData, error: null);
    } on firebase_auth.FirebaseAuthException catch (e) {
      return (data: null, error: _mapFirebaseAuthException(e));
    } catch (e) {
      return (
        data: null,
        error: AuthFailure('Sign in failed: ${e.toString()}'),
      );
    }
  }

  @override
  Future<Result<UserModel>> signUpWithEmailAndPassword({
    required String email,
    required String password,
    required String name,
    String? phoneNumber,
  }) async {
    try {
      final credential = await _firebaseAuth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );

      if (credential.user == null) {
        return (data: null, error: const AuthFailure('Sign up failed'));
      }

      // Update display name
      await credential.user!.updateDisplayName(name);

      // Create user document in Firestore
      final userModel = UserModel(
        id: credential.user!.uid,
        email: email,
        name: name,
        phoneNumber: phoneNumber,
        createdAt: DateTime.now(),
        stats: const UserStatsModel(
          totalReservations: 0,
          currentStreak: 0,
          totalLikes: 0,
          rewardPoints: 0,
          membershipTier: 'Bronze',
        ),
        favoriteRestaurants: const [],
        preferences: const UserPreferencesModel(
          cuisinePreferences: [],
          priceRangePreference: '\$\$',
          emailNotifications: true,
          pushNotifications: true,
          locationPreference: '',
        ),
      );

      await _firestore
          .collection('users')
          .doc(credential.user!.uid)
          .set(userModel.toFirestore());

      return (data: userModel, error: null);
    } on firebase_auth.FirebaseAuthException catch (e) {
      return (data: null, error: _mapFirebaseAuthException(e));
    } catch (e) {
      return (
        data: null,
        error: AuthFailure('Sign up failed: ${e.toString()}'),
      );
    }
  }

  @override
  Future<Result<void>> signOut() async {
    try {
      await _firebaseAuth.signOut();
      return (data: null, error: null);
    } catch (e) {
      return (
        data: null,
        error: AuthFailure('Sign out failed: ${e.toString()}'),
      );
    }
  }

  @override
  Future<Result<UserModel?>> getCurrentUser() async {
    try {
      final firebaseUser = _firebaseAuth.currentUser;
      if (firebaseUser == null) {
        return (data: null, error: null);
      }

      final userDoc = await _firestore
          .collection('users')
          .doc(firebaseUser.uid)
          .get();

      if (!userDoc.exists) {
        return (data: null, error: const AuthFailure('User data not found'));
      }

      final userData = UserModel.fromFirestore(userDoc.data()!, userDoc.id);
      return (data: userData, error: null);
    } catch (e) {
      return (
        data: null,
        error: AuthFailure('Failed to get user: ${e.toString()}'),
      );
    }
  }

  @override
  Future<Result<void>> sendPasswordResetEmail({required String email}) async {
    try {
      await _firebaseAuth.sendPasswordResetEmail(email: email);
      return (data: null, error: null);
    } on firebase_auth.FirebaseAuthException catch (e) {
      return (data: null, error: _mapFirebaseAuthException(e));
    } catch (e) {
      return (
        data: null,
        error: AuthFailure('Password reset failed: ${e.toString()}'),
      );
    }
  }

  @override
  Stream<Result<UserModel?>> get authStateChanges {
    return _firebaseAuth.authStateChanges().asyncMap((firebaseUser) async {
      if (firebaseUser == null) {
        return (data: null, error: null);
      }

      try {
        final userDoc = await _firestore
            .collection('users')
            .doc(firebaseUser.uid)
            .get();

        if (!userDoc.exists) {
          return (data: null, error: const AuthFailure('User data not found'));
        }

        final userData = UserModel.fromFirestore(userDoc.data()!, userDoc.id);
        return (data: userData, error: null);
      } catch (e) {
        return (
          data: null,
          error: AuthFailure('Failed to get user: ${e.toString()}'),
        );
      }
    });
  }

  AuthFailure _mapFirebaseAuthException(firebase_auth.FirebaseAuthException e) {
    switch (e.code) {
      case 'user-not-found':
        return const UserNotFoundFailure();
      case 'wrong-password':
      case 'invalid-credential':
        return const InvalidCredentialsFailure();
      case 'email-already-in-use':
        return const EmailAlreadyInUseFailure();
      case 'weak-password':
        return const WeakPasswordFailure();
      default:
        return AuthFailure(e.message ?? 'Authentication failed');
    }
  }
}
