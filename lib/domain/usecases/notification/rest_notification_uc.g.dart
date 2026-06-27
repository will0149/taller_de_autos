// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'rest_notification_uc.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(RestNotificationUC)
const restNotificationUCProvider = RestNotificationUCProvider._();

final class RestNotificationUCProvider
    extends $AsyncNotifierProvider<RestNotificationUC, NotificationState> {
  const RestNotificationUCProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'restNotificationUCProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$restNotificationUCHash();

  @$internal
  @override
  RestNotificationUC create() => RestNotificationUC();
}

String _$restNotificationUCHash() =>
    r'99b2837c3ea94b6b3fd91b991a21ba058a604f2b';

abstract class _$RestNotificationUC extends $AsyncNotifier<NotificationState> {
  FutureOr<NotificationState> build();
  @$mustCallSuper
  @override
  void runBuild() {
    final created = build();
    final ref =
        this.ref as $Ref<AsyncValue<NotificationState>, NotificationState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<NotificationState>, NotificationState>,
              AsyncValue<NotificationState>,
              Object?,
              Object?
            >;
    element.handleValue(ref, created);
  }
}
