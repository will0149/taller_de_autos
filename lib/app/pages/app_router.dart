import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../core/logging/logger.dart';
import '../../domain/states/auth/auth_state.dart';
import '../../domain/usecases/auth/rest_auth_uc.dart';
import 'auth/login_page.dart';
import 'auth/register_page.dart';
import 'main/historial/historial_page.dart';
import 'main/inicio/inicio_page.dart';
import 'main/main_shell.dart';
import 'main/mantenimientos/mantenimientos_page.dart';
import 'main/mi_cuenta/mi_cuenta_page.dart';
import 'main/servicio/detalle_servicio_page.dart';

part 'app_router.g.dart';

final _rootNavigatorKey = GlobalKey<NavigatorState>(debugLabel: 'root');

/// Encapsulates GoRouter configuration and auth-based redirect logic.
@Riverpod(keepAlive: true)
class AppRouter extends _$AppRouter {
  late final ValueNotifier<AsyncValue<AuthState>> _authNotifier;

  @override
  GoRouter build() {
    _authNotifier =
        ValueNotifier<AsyncValue<AuthState>>(const AsyncValue.loading());

    ref.listen(restAuthUCProvider, (_, next) {
      _authNotifier.value = next;
    });

    return _buildRouter();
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
        StatefulShellRoute.indexedStack(
          builder: (context, state, navigationShell) =>
              MainShell(navigationShell: navigationShell),
          branches: [
            StatefulShellBranch(routes: [
              GoRoute(
                name: InicioPage.routeName,
                path: InicioPage.routeLocation,
                builder: (context, state) => const InicioPage(),
                routes: [
                  GoRoute(
                    name: DetalleServicioPage.routeName,
                    path: DetalleServicioPage.routePath,
                    builder: (context, state) => const DetalleServicioPage(),
                  ),
                ],
              ),
            ]),
            StatefulShellBranch(routes: [
              GoRoute(
                name: MantenimientosPage.routeName,
                path: MantenimientosPage.routeLocation,
                builder: (context, state) => const MantenimientosPage(),
              ),
            ]),
            StatefulShellBranch(routes: [
              GoRoute(
                name: HistorialPage.routeName,
                path: HistorialPage.routeLocation,
                builder: (context, state) => const HistorialPage(),
              ),
            ]),
            StatefulShellBranch(routes: [
              GoRoute(
                name: MiCuentaPage.routeName,
                path: MiCuentaPage.routeLocation,
                builder: (context, state) => const MiCuentaPage(),
              ),
            ]),
          ],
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
            if (isLoginRoute || isRegisterRoute) {
              return InicioPage.routeLocation;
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
