import '../../../data/datasources/remote/auth/auth_adapter.dart';
import '../../../data/entities/auth/user_profile_dto.dart';

/// Encapsulates all authentication business operations.
///
/// Stateless — performs operations and returns results or throws [HttpException].
/// State management is handled by the UC layer (Riverpod).
class Auth {
  final AuthAdapter _adapter;

  Auth(this._adapter);

  /// Returns the auth token on success.
  Future<String> login({required String email, required String password}) async {
    final response = await _adapter.login(email: email, password: password);
    return response['token'] as String;
  }

  Future<void> logout(String token) async {
    await _adapter.logout(token);
  }

  /// Returns the newly created user profile on success.
  Future<UserProfileDTO> register({
    required String email,
    required String password,
    required String firstName,
    required String alias,
  }) async {
    final response = await _adapter.register(
      email: email,
      password: password,
      firstName: firstName,
      alias: alias,
    );
    return UserProfileDTO.fromJson(response);
  }

  Future<UserProfileDTO> getProfile(String token) async {
    final response = await _adapter.getProfile(token);
    return UserProfileDTO.fromJson(response);
  }
}
