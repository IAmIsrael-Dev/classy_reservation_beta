import '../../domain/entities/user.dart';
import '../../domain/repositories/auth_repository.dart';
import '../../core/error/failures.dart';
import '../../core/usecase/usecase.dart';
import '../datasources/remote/firebase_auth_service.dart';

class AuthRepositoryImpl implements AuthRepository {
  final FirebaseAuthService _authService;

  AuthRepositoryImpl({required FirebaseAuthService authService})
    : _authService = authService;

  @override
  Future<Result<User>> signInWithEmailAndPassword({
    required String email,
    required String password,
  }) async {
    return await _authService.signInWithEmailAndPassword(
      email: email,
      password: password,
    );
  }

  @override
  Future<Result<User>> signUpWithEmailAndPassword({
    required String email,
    required String password,
    required String name,
    String? phoneNumber,
  }) async {
    return await _authService.signUpWithEmailAndPassword(
      email: email,
      password: password,
      name: name,
      phoneNumber: phoneNumber,
    );
  }

  @override
  Future<Result<void>> signOut() async {
    return await _authService.signOut();
  }

  @override
  Future<Result<User?>> getCurrentUser() async {
    return await _authService.getCurrentUser();
  }

  @override
  Future<Result<void>> sendPasswordResetEmail({required String email}) async {
    return await _authService.sendPasswordResetEmail(email: email);
  }

  @override
  Future<Result<User>> updateUserProfile({
    required String userId,
    String? name,
    String? phoneNumber,
    String? profileImageUrl,
  }) async {
    // TODO: Implement user profile update
    return (data: null, error: const ServerFailure('Not implemented'));
  }

  @override
  Future<Result<void>> deleteUser({required String userId}) async {
    // TODO: Implement user deletion
    return (data: null, error: const ServerFailure('Not implemented'));
  }

  @override
  Stream<Result<User?>> get authStateChanges {
    return _authService.authStateChanges;
  }
}
