// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'timers_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(TimersProvidersNotifier)
const timersProvidersProvider = TimersProvidersNotifierProvider._();

final class TimersProvidersNotifierProvider
    extends $AsyncNotifierProvider<TimersProvidersNotifier, List<TimerModel>?> {
  const TimersProvidersNotifierProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'timersProvidersProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$timersProvidersNotifierHash();

  @$internal
  @override
  TimersProvidersNotifier create() => TimersProvidersNotifier();
}

String _$timersProvidersNotifierHash() =>
    r'6d1ac45ba7d431539e151e982e491f227777c1de';

abstract class _$TimersProvidersNotifier
    extends $AsyncNotifier<List<TimerModel>?> {
  FutureOr<List<TimerModel>?> build();
  @$mustCallSuper
  @override
  void runBuild() {
    final created = build();
    final ref =
        this.ref as $Ref<AsyncValue<List<TimerModel>?>, List<TimerModel>?>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<List<TimerModel>?>, List<TimerModel>?>,
              AsyncValue<List<TimerModel>?>,
              Object?,
              Object?
            >;
    element.handleValue(ref, created);
  }
}

@ProviderFor(TimerSelectedProvidersNotifier)
const timerSelectedProvidersProvider =
    TimerSelectedProvidersNotifierProvider._();

final class TimerSelectedProvidersNotifierProvider
    extends
        $AsyncNotifierProvider<TimerSelectedProvidersNotifier, TimerModel?> {
  const TimerSelectedProvidersNotifierProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'timerSelectedProvidersProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$timerSelectedProvidersNotifierHash();

  @$internal
  @override
  TimerSelectedProvidersNotifier create() => TimerSelectedProvidersNotifier();
}

String _$timerSelectedProvidersNotifierHash() =>
    r'6a38a96aaf5372c991e4ee2de3a35539bdab87d7';

abstract class _$TimerSelectedProvidersNotifier
    extends $AsyncNotifier<TimerModel?> {
  FutureOr<TimerModel?> build();
  @$mustCallSuper
  @override
  void runBuild() {
    final created = build();
    final ref = this.ref as $Ref<AsyncValue<TimerModel?>, TimerModel?>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<TimerModel?>, TimerModel?>,
              AsyncValue<TimerModel?>,
              Object?,
              Object?
            >;
    element.handleValue(ref, created);
  }
}
