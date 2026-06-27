// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'rest_appointment_uc.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(RestAppointmentUC)
const restAppointmentUCProvider = RestAppointmentUCProvider._();

final class RestAppointmentUCProvider
    extends $AsyncNotifierProvider<RestAppointmentUC, AppointmentState> {
  const RestAppointmentUCProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'restAppointmentUCProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$restAppointmentUCHash();

  @$internal
  @override
  RestAppointmentUC create() => RestAppointmentUC();
}

String _$restAppointmentUCHash() => r'cd367d988de39b6b527033a8cced9993532996fc';

abstract class _$RestAppointmentUC extends $AsyncNotifier<AppointmentState> {
  FutureOr<AppointmentState> build();
  @$mustCallSuper
  @override
  void runBuild() {
    final created = build();
    final ref =
        this.ref as $Ref<AsyncValue<AppointmentState>, AppointmentState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<AppointmentState>, AppointmentState>,
              AsyncValue<AppointmentState>,
              Object?,
              Object?
            >;
    element.handleValue(ref, created);
  }
}
