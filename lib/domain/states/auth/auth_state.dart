import '../../../data/entities/auth/user_profile_dto.dart';

enum AuthStatus { initial, firstRun, loading, authenticated, unauthenticated, registered, error }

class AuthState {
  final AuthStatus status;
  final UserProfileDTO? user;
  final String? authToken;
  final String? errorMessage;

  const AuthState({
    required this.status,
    this.user,
    this.authToken,
    this.errorMessage,
  });

  AuthState copyWith({
    AuthStatus? status,
    UserProfileDTO? user,
    String? authToken,
    String? errorMessage,
  }) {
    return AuthState(
      status: status ?? this.status,
      user: user ?? this.user,
      authToken: authToken ?? this.authToken,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }

  factory AuthState.initial() => const AuthState(status: AuthStatus.initial);

  factory AuthState.loading() => const AuthState(status: AuthStatus.loading);

  factory AuthState.authenticated({required UserProfileDTO user, required String token}) =>
      AuthState(status: AuthStatus.authenticated, user: user, authToken: token);

  factory AuthState.unauthenticated() =>
      const AuthState(status: AuthStatus.unauthenticated);

  factory AuthState.registered() =>
      const AuthState(status: AuthStatus.registered);

  factory AuthState.error(String message) =>
      AuthState(status: AuthStatus.error, errorMessage: message);

  bool get isAuthenticated => status == AuthStatus.authenticated;
  bool get isLoading => status == AuthStatus.loading;
  bool get hasError => status == AuthStatus.error;
}
