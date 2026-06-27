// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'rest_vehicle_uc.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(RestVehicleUC)
const restVehicleUCProvider = RestVehicleUCProvider._();

final class RestVehicleUCProvider
    extends $AsyncNotifierProvider<RestVehicleUC, VehicleState> {
  const RestVehicleUCProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'restVehicleUCProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$restVehicleUCHash();

  @$internal
  @override
  RestVehicleUC create() => RestVehicleUC();
}

String _$restVehicleUCHash() => r'7c633c0376140d06a3404d44d2e29873e670bab6';

abstract class _$RestVehicleUC extends $AsyncNotifier<VehicleState> {
  FutureOr<VehicleState> build();
  @$mustCallSuper
  @override
  void runBuild() {
    final created = build();
    final ref = this.ref as $Ref<AsyncValue<VehicleState>, VehicleState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<VehicleState>, VehicleState>,
              AsyncValue<VehicleState>,
              Object?,
              Object?
            >;
    element.handleValue(ref, created);
  }
}
