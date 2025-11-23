import 'dart:async';

import 'package:ch_klok/internal/models/index.dart';
import 'package:ch_klok/presentation/providers/timers_providers.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'clock_providers.g.dart';

@riverpod
class ClockNotifier extends _$ClockNotifier {
  Timer? _timer;

  @override
  Clock build(String id) {
    return _setTimer(id);
  }

  void startTimer({required bool myTurn}) {
    if (_timer != null && _timer!.isActive) return;

    _updateState(
      totalSeconds: state.totalSeconds,
      isRunning: true,
      myTurn: myTurn,
    );

    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      int nextCount = state.totalSeconds - 1;

      if (nextCount <= 0) {
        _timer?.cancel();
        _updateState(totalSeconds: nextCount, isRunning: false, myTurn: myTurn);
        return;
      }

      _updateState(
        totalSeconds: nextCount,
        isRunning: state.isRunning,
        myTurn: myTurn,
      );
    });
  }

  Clock _setTimer(String id) {
    final timerSelectedProviderRef = ref.watch(timerSelectedProvidersProvider);
    final totalSeconds = _setTimeFromInputs(timerSelectedProviderRef);

    return Clock(
      id: id,
      isRunning: false,
      totalSeconds: totalSeconds,
      formatTimeString: _getFormattedTime(totalSeconds),
      myTurn: false,
      incrementSeconds: timerSelectedProviderRef.asData?.value?.increment ?? 0,
    );
  }

  int _setTimeFromInputs(AsyncValue<TimerModel?>? timerSelectedProviderRef) {
    int hours = timerSelectedProviderRef?.value?.hours ?? 0;
    int minutes = timerSelectedProviderRef?.value?.minutes ?? 0;
    int seconds = timerSelectedProviderRef?.value?.seconds ?? 0;

    return (hours * 3600) + (minutes * 60) + seconds;
  }

  void pauseTimer({required bool myTurn, bool increment = true}) {
    _timer?.cancel();

    final nextCounter = increment
        ? state.totalSeconds + state.incrementSeconds
        : state.totalSeconds;

    _updateState(totalSeconds: nextCounter, isRunning: false, myTurn: myTurn);
  }

  String _getFormattedTime(int totalSeconds) {
    int hours = totalSeconds ~/ 3600;
    int minutes = (totalSeconds % 3600) ~/ 60;
    int seconds = totalSeconds % 60;

    if (hours == 0) {
      return '${minutes.toString().padLeft(2, '0')}:${seconds.toString().padLeft(2, '0')}';
    }

    return '${hours.toString().padLeft(2, '0')}:${minutes.toString().padLeft(2, '0')}:${seconds.toString().padLeft(2, '0')}';
  }

  void _updateState({
    required int totalSeconds,
    bool isRunning = false,
    bool myTurn = false,
  }) {
    state = Clock(
      id: state.id,
      totalSeconds: totalSeconds,
      isRunning: isRunning,
      formatTimeString: _getFormattedTime(totalSeconds),
      myTurn: myTurn,
      incrementSeconds: state.incrementSeconds,
    );
  }

  void resetTimer() {
    _timer?.cancel();
    final reset = _setTimer(state.id);
    _updateState(totalSeconds: reset.totalSeconds, isRunning: reset.isRunning);
  }
}
