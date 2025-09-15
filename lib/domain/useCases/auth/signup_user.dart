import 'package:equatable/equatable.dart';
import '../../entities/user.dart';
import '../../repositories/auth_repository.dart';
import '../../../core/error/failures.dart';
import '../../../core/usecase/usecase.dart';

class SignupUser implements UseCase<User, SignupUserParams> {
  final AuthRepository repository;

  SignupUser(this.repository);

  @override
  Future<Result<User>> call(SignupUserParams params) async {
    return await repository.signUpWithEmailAndPassword(
      email: params.email,
      password: params.password,
      name: params.name,
      phoneNumber: params.phoneNumber,
    );
  }
}

class SignupUserParams extends Equatable {
  final String email;
  final String password;
  final String name;
  final String? phoneNumber;

  const SignupUserParams({
    required this.email,
    required this.password,
    required this.name,
    this.phoneNumber,
  });

  @override
  List<Object?> get props => [email, password, name, phoneNumber];
}
