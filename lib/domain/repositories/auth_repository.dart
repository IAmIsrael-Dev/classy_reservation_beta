import '../entities/user.dart';
import '../../core/error/failures.dart';
import '../../core/usecase/usecase.dart';

abstract class AuthRepository {
  Future<Result<User>> signInWithEmailAndPassword({
    required String email,
    required String password,
  });

  Future<Result<User>> signUpWithEmailAndPassword({
    required String email,
    required String password,
    required String name,
    String? phoneNumber,
  });

  Future<Result<void>> signOut();

  Future<Result<User?>> getCurrentUser();

  Future<Result<void>> sendPasswordResetEmail({required String email});

  Future<Result<User>> updateUserProfile({
    required String userId,
    String? name,
    String? phoneNumber,
    String? profileImageUrl,
  });

  Future<Result<void>> deleteUser({required String userId});

  Stream<Result<User?>> get authStateChanges;
}
