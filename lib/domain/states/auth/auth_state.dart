import '../../../data/entities/auth/user_profile_dto.dart';

enum AuthStatus { initial, firstRun, loading, authenticated, unauthenticated, registered, error }

enum UserRole { customer, mechanic }

class AuthState {
  final AuthStatus status;
  final UserProfileDTO? user;
  final String? authToken;
  final String? errorMessage;
  final UserRole role;

  const AuthState({
    required this.status,
    this.user,
    this.authToken,
    this.errorMessage,
    this.role = UserRole.customer,
  });

  AuthState copyWith({
    AuthStatus? status,
    UserProfileDTO? user,
    String? authToken,
    String? errorMessage,
    UserRole? role,
  }) {
    return AuthState(
      status: status ?? this.status,
      user: user ?? this.user,
      authToken: authToken ?? this.authToken,
      errorMessage: errorMessage ?? this.errorMessage,
      role: role ?? this.role,
    );
  }

  factory AuthState.initial() => const AuthState(status: AuthStatus.initial);

  factory AuthState.loading() => const AuthState(status: AuthStatus.loading);

  factory AuthState.authenticated({
    required UserProfileDTO user,
    required String token,
    UserRole role = UserRole.customer,
  }) =>
      AuthState(
        status: AuthStatus.authenticated,
        user: user,
        authToken: token,
        role: role,
      );

  factory AuthState.unauthenticated() =>
      const AuthState(status: AuthStatus.unauthenticated);

  factory AuthState.registered() =>
      const AuthState(status: AuthStatus.registered);

  factory AuthState.error(String message) =>
      AuthState(status: AuthStatus.error, errorMessage: message);

  bool get isAuthenticated => status == AuthStatus.authenticated;
  bool get isLoading => status == AuthStatus.loading;
  bool get hasError => status == AuthStatus.error;
  bool get isCustomer => role == UserRole.customer;
  bool get isMechanic => role == UserRole.mechanic;
}
