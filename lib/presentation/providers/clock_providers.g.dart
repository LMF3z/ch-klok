// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'clock_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(ClockNotifier)
const clockProvider = ClockNotifierFamily._();

final class ClockNotifierProvider
    extends $NotifierProvider<ClockNotifier, Clock> {
  const ClockNotifierProvider._({
    required ClockNotifierFamily super.from,
    required String super.argument,
  }) : super(
         retry: null,
         name: r'clockProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$clockNotifierHash();

  @override
  String toString() {
    return r'clockProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  ClockNotifier create() => ClockNotifier();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(Clock value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<Clock>(value),
    );
  }

  @override
  bool operator ==(Object other) {
    return other is ClockNotifierProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$clockNotifierHash() => r'65352d7a25ae66acac0a02c07e597bd066dc8f73';

final class ClockNotifierFamily extends $Family
    with $ClassFamilyOverride<ClockNotifier, Clock, Clock, Clock, String> {
  const ClockNotifierFamily._()
    : super(
        retry: null,
        name: r'clockProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  ClockNotifierProvider call(String id) =>
      ClockNotifierProvider._(argument: id, from: this);

  @override
  String toString() => r'clockProvider';
}

abstract class _$ClockNotifier extends $Notifier<Clock> {
  late final _$args = ref.$arg as String;
  String get id => _$args;

  Clock build(String id);
  @$mustCallSuper
  @override
  void runBuild() {
    final created = build(_$args);
    final ref = this.ref as $Ref<Clock, Clock>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<Clock, Clock>,
              Clock,
              Object?,
              Object?
            >;
    element.handleValue(ref, created);
  }
}
