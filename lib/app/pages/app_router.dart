import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../core/logging/logger.dart';
import '../../domain/states/auth/auth_state.dart';
import '../../domain/usecases/auth/rest_auth_uc.dart';
import 'auth/login_page.dart';
import 'auth/register_page.dart';
import 'customer/appointments/appointment_detail_page.dart';
import 'customer/garage/add_vehicle_page.dart';
import 'customer/garage/garage_page.dart';
import 'customer/garage/vehicle_added_page.dart';
import 'customer/garage/vehicle_detail_page.dart';
import 'customer/home/home_page.dart';
import 'customer/notifications/notifications_page.dart';
import 'customer/profile/profile_page.dart';
import 'customer/schedule/schedule_page.dart';
import 'customer/shell/customer_shell.dart';
import 'mechanic/appointments/appointment_management_page.dart';
import 'mechanic/bay/bay_page.dart';
import 'mechanic/history/mechanic_history_page.dart';
import 'mechanic/profile/mechanic_profile_page.dart';
import 'mechanic/shell/mechanic_shell.dart';
import 'onboarding/onboarding_page.dart';

part 'app_router.g.dart';

final _rootNavigatorKey = GlobalKey<NavigatorState>(debugLabel: 'root');

/// Encapsulates GoRouter configuration and auth/role-based redirect logic.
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
      debugLogDiagnostics: kDebugMode,
      initialLocation: LoginPage.routeLocation,
      refreshListenable: _authNotifier,
      routes: _routes,
      redirect: _redirect,
    );
  }

  List<RouteBase> get _routes => [
        // ── Auth ──────────────────────────────────────────────────────────────
        GoRoute(
          name: OnboardingPage.routeName,
          path: OnboardingPage.routeLocation,
          builder: (context, state) => const OnboardingPage(),
        ),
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

        // ── Customer shell ────────────────────────────────────────────────────
        StatefulShellRoute.indexedStack(
          builder: (context, state, shell) => CustomerShell(navigationShell: shell),
          branches: [
            StatefulShellBranch(routes: [
              GoRoute(
                name: CustomerHomePage.routeName,
                path: CustomerHomePage.routeLocation,
                builder: (context, state) => const CustomerHomePage(),
                routes: [
                  GoRoute(
                    name: SchedulePage.routeName,
                    path: 'schedule',
                    builder: (context, state) => const SchedulePage(),
                  ),
                  GoRoute(
                    name: AppointmentDetailPage.routeName,
                    path: 'appointment',
                    builder: (context, state) => const AppointmentDetailPage(),
                  ),
                ],
              ),
            ]),
            StatefulShellBranch(routes: [
              GoRoute(
                name: GaragePage.routeName,
                path: GaragePage.routeLocation,
                builder: (context, state) => const GaragePage(),
                routes: [
                  GoRoute(
                    name: AddVehiclePage.routeName,
                    path: 'add',
                    builder: (context, state) => const AddVehiclePage(),
                  ),
                  GoRoute(
                    name: VehicleAddedPage.routeName,
                    path: 'added',
                    builder: (context, state) => const VehicleAddedPage(),
                  ),
                  GoRoute(
                    name: VehicleDetailPage.routeName,
                    path: 'vehicle',
                    builder: (context, state) => const VehicleDetailPage(),
                  ),
                ],
              ),
            ]),
            StatefulShellBranch(routes: [
              GoRoute(
                name: '${SchedulePage.routeName}_tab',
                path: SchedulePage.routeLocation,
                builder: (context, state) => const SchedulePage(),
              ),
            ]),
            StatefulShellBranch(routes: [
              GoRoute(
                name: CustomerProfilePage.routeName,
                path: CustomerProfilePage.routeLocation,
                builder: (context, state) => const CustomerProfilePage(),
                routes: [
                  GoRoute(
                    name: NotificationsPage.routeName,
                    path: 'notifications',
                    builder: (context, state) => const NotificationsPage(),
                  ),
                ],
              ),
            ]),
          ],
        ),

        // ── Mechanic shell ────────────────────────────────────────────────────
        StatefulShellRoute.indexedStack(
          builder: (context, state, shell) => MechanicShell(navigationShell: shell),
          branches: [
            StatefulShellBranch(routes: [
              GoRoute(
                name: BayPage.routeName,
                path: BayPage.routeLocation,
                builder: (context, state) => const BayPage(),
                routes: [
                  GoRoute(
                    name: AppointmentManagementPage.routeName,
                    path: 'appointment',
                    builder: (context, state) => const AppointmentManagementPage(),
                  ),
                ],
              ),
            ]),
            StatefulShellBranch(routes: [
              GoRoute(
                path: '/mechanic/schedule',
                name: 'mechanic-schedule',
                builder: (context, state) => const BayPage(),
              ),
            ]),
            StatefulShellBranch(routes: [
              GoRoute(
                name: MechanicHistoryPage.routeName,
                path: MechanicHistoryPage.routeLocation,
                builder: (context, state) => const MechanicHistoryPage(),
              ),
            ]),
            StatefulShellBranch(routes: [
              GoRoute(
                name: MechanicProfilePage.routeName,
                path: MechanicProfilePage.routeLocation,
                builder: (context, state) => const MechanicProfilePage(),
              ),
            ]),
          ],
        ),

        // ── Standalone pages (outside shells) ─────────────────────────────────
        GoRoute(
          path: '/customer/notifications',
          name: 'notifications-standalone',
          builder: (context, state) => const NotificationsPage(),
        ),
      ];

  Future<String?> _redirect(BuildContext context, GoRouterState state) async {
    if (kDebugMode) logger.i('route ${state.matchedLocation}');

    final isLoginRoute = state.matchedLocation == LoginPage.routeLocation;
    final isRegisterRoute = state.matchedLocation == RegisterPage.routeLocation;
    final isOnboardingRoute =
        state.matchedLocation == OnboardingPage.routeLocation;

    return _authNotifier.value.when(
      data: (authState) {
        if (kDebugMode) logger.i('authStatus: ${authState.status.name}, role: ${authState.role.name}');

        switch (authState.status) {
          case AuthStatus.firstRun:
            if (isOnboardingRoute) return null;
            return OnboardingPage.routeLocation;

          case AuthStatus.initial:
          case AuthStatus.unauthenticated:
            if (isLoginRoute || isRegisterRoute || isOnboardingRoute) {
              return null;
            }
            return LoginPage.routeLocation;

          case AuthStatus.loading:
            return null;

          case AuthStatus.registered:
            return LoginPage.routeLocation;

          case AuthStatus.authenticated:
            if (isLoginRoute || isRegisterRoute || isOnboardingRoute) {
              return authState.isMechanic
                  ? BayPage.routeLocation
                  : CustomerHomePage.routeLocation;
            }
            return null;

          case AuthStatus.error:
            if (kDebugMode) logger.e('Auth error: ${authState.errorMessage}');
            return LoginPage.routeLocation;
        }
      },
      error: (error, _) {
        if (kDebugMode) logger.e('Auth stream error: $error');
        return LoginPage.routeLocation;
      },
      loading: () => null,
    );
  }
}
