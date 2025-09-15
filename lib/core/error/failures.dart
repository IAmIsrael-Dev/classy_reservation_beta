import 'package:equatable/equatable.dart';

abstract class Failure extends Equatable {
  const Failure([List properties = const <dynamic>[]]);

  String get message;

  @override
  List<Object> get props => [];
}

// General failures
class ServerFailure extends Failure {
  final String _message;

  const ServerFailure(this._message);

  @override
  String get message => _message;

  @override
  List<Object> get props => [_message];
}

class CacheFailure extends Failure {
  final String _message;

  const CacheFailure(this._message);

  @override
  String get message => _message;

  @override
  List<Object> get props => [_message];
}

class NetworkFailure extends Failure {
  final String _message;

  const NetworkFailure(this._message);

  @override
  String get message => _message;

  @override
  List<Object> get props => [_message];
}

// Auth failures
class AuthFailure extends Failure {
  final String _message;

  const AuthFailure(this._message);

  @override
  String get message => _message;

  @override
  List<Object> get props => [_message];
}

class InvalidCredentialsFailure extends AuthFailure {
  const InvalidCredentialsFailure() : super('Invalid email or password');
}

class UserNotFoundFailure extends AuthFailure {
  const UserNotFoundFailure() : super('User not found');
}

class EmailAlreadyInUseFailure extends AuthFailure {
  const EmailAlreadyInUseFailure() : super('Email already in use');
}

class WeakPasswordFailure extends AuthFailure {
  const WeakPasswordFailure() : super('Password is too weak');
}
