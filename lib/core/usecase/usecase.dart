import 'package:equatable/equatable.dart';
import '../error/failures.dart';

typedef Result<T> = ({T? data, Failure? error});

abstract class UseCase<Type, Params> {
  Future<Result<Type>> call(Params params);
}

abstract class StreamUseCase<Type, Params> {
  Stream<Result<Type>> call(Params params);
}

class NoParams extends Equatable {
  @override
  List<Object> get props => [];
}
