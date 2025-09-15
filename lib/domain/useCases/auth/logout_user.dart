import '../../repositories/auth_repository.dart';
import '../../../core/error/failures.dart';
import '../../../core/usecase/usecase.dart';

class LogoutUser implements UseCase<void, NoParams> {
  final AuthRepository repository;

  LogoutUser(this.repository);

  @override
  Future<Result<void>> call(NoParams params) async {
    return await repository.signOut();
  }
}
