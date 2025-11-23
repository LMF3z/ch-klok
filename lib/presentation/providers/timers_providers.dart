import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import 'package:ch_klok/internal/models/index.dart';
import 'package:ch_klok/internal/helpers/index.dart';

part 'timers_providers.g.dart';

@riverpod
class TimersProvidersNotifier extends _$TimersProvidersNotifier {
  @override
  Future<List<TimerModel>?> build() async {
    return _getData();
  }

  Future<List<TimerModel>?> _getData() async {
    final timers = await TimerSharedPref.getTimers();
    return timers;
  }

  void refreshData() async {
    state = AsyncValue.loading();

    final res = await _getData();
    state = AsyncData(res);
  }

  Future<void> addTimer(TimerModel timer) async {
    state = const AsyncValue.loading();
    await TimerSharedPref.addTimer(timer);
    state = AsyncValue.data(await TimerSharedPref.getTimers());
  }

  Future<void> removeTimer(TimerModel timer) async {
    state = const AsyncValue.loading();

    await TimerSharedPref.removeTimer(timer);

    refreshData();

    final timerSelectedProviderRead = ref.read(
      timerSelectedProvidersProvider.notifier,
    );
    timerSelectedProviderRead.refreshData();
  }

  Future<void> selectTimer(int timer) async {
    state = const AsyncValue.loading();

    await TimerSharedPref.markAsSelectTimer(timer);

    refreshData();

    final timerSelectedProviderRead = ref.read(
      timerSelectedProvidersProvider.notifier,
    );
    timerSelectedProviderRead.refreshData();
  }

  Future<void> deleteAllTimers() async {
    state = const AsyncValue.loading();

    await TimerSharedPref.clearAll();

    refreshData();

    final timerSelectedProviderRead = ref.read(
      timerSelectedProvidersProvider.notifier,
    );

    timerSelectedProviderRead.refreshData();
  }
}

@riverpod
class TimerSelectedProvidersNotifier extends _$TimerSelectedProvidersNotifier {
  @override
  Future<TimerModel?> build() async {
    return _getData();
  }

  Future<TimerModel?> _getData() async {
    final timer = await TimerSharedPref.getTimerSelected();
    return timer;
  }

  void refreshData() async {
    state = AsyncValue.loading();

    final res = await _getData();
    state = AsyncData(res);
  }
}
