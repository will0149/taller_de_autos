import 'package:http/http.dart' as http;
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../data/datasources/remote/auth/auth_adapter.dart';
import '../../logics/auth/auth_logic.dart';
import '../../states/auth/auth_state.dart';

part 'rest_auth_uc.g.dart';

// TODO: move baseUrl to environment config (core/constants)
const _baseUrl = 'https://api.harpyregistry.com';

@Riverpod(keepAlive: true)
class RestAuthUC extends _$RestAuthUC {
  late final Auth _auth;

  @override
  Future<AuthState> build() async {
    _auth = Auth(AuthAdapter(http.Client(), _baseUrl));
    return AuthState.initial();
  }

  Future<void> login({
    required String email,
    required String password,
    UserRole role = UserRole.customer,
  }) async {
    state = AsyncData(AuthState.loading());
    try {
      final token = await _auth.login(email: email, password: password);
      state = AsyncData(AuthState(
        status: AuthStatus.authenticated,
        authToken: token,
        role: role,
      ));
    } on HttpException catch (e) {
      final message = e.statusCode == 401
          ? 'Credenciales incorrectas'
          : 'Error del servidor. Intenta de nuevo.';
      state = AsyncData(AuthState.error(message));
    } catch (_) {
      state = AsyncData(AuthState.error('Sin conexión. Verifica tu red.'));
    }
  }

  Future<void> logout() async {
    final token = state.value?.authToken;
    if (token == null) return;
    state = AsyncData(AuthState.loading());
    try {
      await _auth.logout(token);
      state = AsyncData(AuthState.unauthenticated());
    } catch (_) {
      state = AsyncData(AuthState.error('Error al cerrar sesión.'));
    }
  }

  Future<void> register({
    required String email,
    required String password,
    required String firstName,
    required String alias,
    UserRole role = UserRole.customer,
  }) async {
    state = AsyncData(AuthState.loading());
    try {
      await _auth.register(
        email: email,
        password: password,
        firstName: firstName,
        alias: alias,
      );
      state = AsyncData(AuthState.registered());
    } on HttpException catch (e) {
      final message = e.statusCode == 409
          ? 'Este correo ya está registrado'
          : 'Error al registrar. Intenta de nuevo.';
      state = AsyncData(AuthState.error(message));
    } catch (_) {
      state = AsyncData(AuthState.error('Sin conexión. Verifica tu red.'));
    }
  }

  Future<void> getProfile() async {
    final token = state.value?.authToken;
    if (token == null) return;
    try {
      final user = await _auth.getProfile(token);
      state = AsyncData(
        (state.value ?? AuthState.initial()).copyWith(user: user),
      );
    } catch (_) {
      // Profile fetch is non-critical; keep current state
    }
  }
}
