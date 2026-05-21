import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../core/logging/logger.dart';
import '../../domain/states/auth/auth_state.dart';
import '../../domain/usecases/auth/rest_auth_uc.dart';
import 'auth/login_page.dart';
import 'auth/register_page.dart';

final _rootNavigatorKey = GlobalKey<NavigatorState>(debugLabel: 'root');

final routerProvider = Provider<GoRouter>((ref) {
  return AppRouter(ref).router;
});

/// Encapsulates GoRouter configuration and auth-based redirect logic.
class AppRouter {
  final Ref _ref;
  late final ValueNotifier<AsyncValue<AuthState>> _authNotifier;
  late final GoRouter router;

  AppRouter(this._ref) {
    _authNotifier =
        ValueNotifier<AsyncValue<AuthState>>(const AsyncValue.loading());

    _ref.listen(restAuthUCProvider, (_, next) {
      _authNotifier.value = next;
    });

    router = _buildRouter();
  }

  GoRouter _buildRouter() {
    return GoRouter(
      navigatorKey: _rootNavigatorKey,
      debugLogDiagnostics: true,
      initialLocation: LoginPage.routeLocation,
      refreshListenable: _authNotifier,
      routes: _routes,
      redirect: _redirect,
    );
  }

  List<RouteBase> get _routes => [
        GoRoute(
          name: LoginPage.routeName,
          path: LoginPage.routeLocation,
          builder: (context, state) => const LoginPage(),
        ),
        GoRoute(
          name: RegisterPage.routeName,
          path: RegisterPage.routeLocation,
          builder: (context, state) => const RegisterPage(),
        ),
      ];

  Future<String?> _redirect(BuildContext context, GoRouterState state) async {
    if (kDebugMode) logger.i('route ${state.matchedLocation}');

    final isLoginRoute = state.matchedLocation == LoginPage.routeLocation;
    final isRegisterRoute =
        state.matchedLocation == RegisterPage.routeLocation;

    return _authNotifier.value.when(
      data: (authState) {
        if (kDebugMode) logger.i('authStatus: ${authState.status.name}');

        switch (authState.status) {
          case AuthStatus.initial:
          case AuthStatus.firstRun:
          case AuthStatus.unauthenticated:
            // Allow free movement between auth screens; block everything else.
            if (isLoginRoute || isRegisterRoute) return null;
            return LoginPage.routeLocation;

          case AuthStatus.loading:
            return null;

          case AuthStatus.registered:
            // After registration, send user back to login to sign in.
            return LoginPage.routeLocation;

          case AuthStatus.authenticated:
            // Prevent re-entering auth screens once logged in.
            if (isLoginRoute || isRegisterRoute) {
              // TODO: replace with MainPage.routeLocation once the home screen exists.
              return null;
            }
            return null;

          case AuthStatus.error:
            if (kDebugMode) logger.e('Auth error: ${authState.errorMessage}');
            return LoginPage.routeLocation;
        }
      },
      error: (error, stack) {
        if (kDebugMode) logger.e('Auth stream error: $error');
        return LoginPage.routeLocation;
      },
      loading: () => null,
    );
  }
}
