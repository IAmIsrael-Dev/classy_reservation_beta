import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../domain/entities/user.dart';
import '../../domain/usecases/auth/login_user.dart';
import '../../domain/usecases/auth/signup_user.dart';
import '../../domain/usecases/auth/logout_user.dart';
import '../../domain/usecases/auth/get_current_user.dart';
import '../../core/usecase/usecase.dart';
import '../../core/error/failures.dart';
import '../../core/providers/repository_providers.dart';

// Providers for use cases
final loginUserProvider = Provider<LoginUser>((ref) {
  final authRepository = ref.read(authRepositoryProvider);
  return LoginUser(authRepository);
});

final signupUserProvider = Provider<SignupUser>((ref) {
  final authRepository = ref.read(authRepositoryProvider);
  return SignupUser(authRepository);
});

final logoutUserProvider = Provider<LogoutUser>((ref) {
  final authRepository = ref.read(authRepositoryProvider);
  return LogoutUser(authRepository);
});

final getCurrentUserProvider = Provider<GetCurrentUser>((ref) {
  final authRepository = ref.read(authRepositoryProvider);
  return GetCurrentUser(authRepository);
});

// Auth state provider
final authStateProvider = StateNotifierProvider<AuthNotifier, AuthState>((ref) {
  final loginUser = ref.read(loginUserProvider);
  final signupUser = ref.read(signupUserProvider);
  final logoutUser = ref.read(logoutUserProvider);
  final getCurrentUser = ref.read(getCurrentUserProvider);

  return AuthNotifier(
    loginUser: loginUser,
    signupUser: signupUser,
    logoutUser: logoutUser,
    getCurrentUser: getCurrentUser,
  );
});

// Current user provider
final currentUserProvider = StreamProvider<User?>((ref) {
  final authRepository = ref.read(authRepositoryProvider);
  return authRepository.authStateChanges.map((result) => result.data);
});

class AuthState {
  final User? user;
  final bool isLoading;
  final String? error;
  final bool isAuthenticated;

  const AuthState({
    this.user,
    this.isLoading = false,
    this.error,
    this.isAuthenticated = false,
  });

  AuthState copyWith({
    User? user,
    bool? isLoading,
    String? error,
    bool? isAuthenticated,
  }) {
    return AuthState(
      user: user ?? this.user,
      isLoading: isLoading ?? this.isLoading,
      error: error,
      isAuthenticated: isAuthenticated ?? this.isAuthenticated,
    );
  }
}

class AuthNotifier extends StateNotifier<AuthState> {
  final LoginUser _loginUser;
  final SignupUser _signupUser;
  final LogoutUser _logoutUser;
  final GetCurrentUser _getCurrentUser;

  AuthNotifier({
    required LoginUser loginUser,
    required SignupUser signupUser,
    required LogoutUser logoutUser,
    required GetCurrentUser getCurrentUser,
  }) : _loginUser = loginUser,
       _signupUser = signupUser,
       _logoutUser = logoutUser,
       _getCurrentUser = getCurrentUser,
       super(const AuthState()) {
    _initializeAuth();
  }

  Future<void> _initializeAuth() async {
    state = state.copyWith(isLoading: true);

    final result = await _getCurrentUser(NoParams());

    if (result.error != null) {
      state = state.copyWith(
        isLoading: false,
        error: result.error!.toString(),
        isAuthenticated: false,
      );
    } else {
      state = state.copyWith(
        user: result.data,
        isLoading: false,
        isAuthenticated: result.data != null,
        error: null,
      );
    }
  }

  Future<void> login({required String email, required String password}) async {
    state = state.copyWith(isLoading: true, error: null);

    final result = await _loginUser(
      LoginUserParams(email: email, password: password),
    );

    if (result.error != null) {
      state = state.copyWith(
        isLoading: false,
        error: _getErrorMessage(result.error!),
        isAuthenticated: false,
      );
    } else {
      state = state.copyWith(
        user: result.data,
        isLoading: false,
        isAuthenticated: true,
        error: null,
      );
    }
  }

  Future<void> signup({
    required String email,
    required String password,
    required String name,
    String? phoneNumber,
  }) async {
    state = state.copyWith(isLoading: true, error: null);

    final result = await _signupUser(
      SignupUserParams(
        email: email,
        password: password,
        name: name,
        phoneNumber: phoneNumber,
      ),
    );

    if (result.error != null) {
      state = state.copyWith(
        isLoading: false,
        error: _getErrorMessage(result.error!),
        isAuthenticated: false,
      );
    } else {
      state = state.copyWith(
        user: result.data,
        isLoading: false,
        isAuthenticated: true,
        error: null,
      );
    }
  }

  Future<void> logout() async {
    state = state.copyWith(isLoading: true);

    final result = await _logoutUser(NoParams());

    if (result.error != null) {
      state = state.copyWith(
        isLoading: false,
        error: _getErrorMessage(result.error!),
      );
    } else {
      state = const AuthState(
        user: null,
        isLoading: false,
        isAuthenticated: false,
        error: null,
      );
    }
  }

  void clearError() {
    state = state.copyWith(error: null);
  }

  String _getErrorMessage(Failure failure) {
    if (failure is AuthFailure) {
      return failure.message;
    } else if (failure is NetworkFailure) {
      return 'Network error. Please check your connection.';
    } else if (failure is ServerFailure) {
      return 'Server error. Please try again later.';
    } else {
      return 'An unexpected error occurred.';
    }
  }
}
