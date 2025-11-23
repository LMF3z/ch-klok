import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flame_audio/flame_audio.dart';

import 'package:ch_klok/presentation/providers/clock_providers.dart';
import 'package:ch_klok/internal/models/index.dart';

class BtnPlayer extends StatelessWidget {
  final bool timerSelected;

  final ClockNotifier playerClockRead;
  final Clock playerClockWatch;

  final ClockNotifier otherPlayerClockRead;
  final Clock otherPlayerClockWatch;

  final Size screenSizes;
  final double btnHeight;

  final int quarterTurns;
  final bool flagDown;

  const BtnPlayer({
    super.key,
    required this.playerClockRead,
    required this.playerClockWatch,
    required this.otherPlayerClockRead,
    required this.otherPlayerClockWatch,
    this.timerSelected = false,
    required this.screenSizes,
    required this.btnHeight,
    this.quarterTurns = 0,
    required this.flagDown,
  });

  void _playSound() async {
    await FlameAudio.play('move-self.mp3');
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: timerSelected || !playerClockWatch.isRunning
          ? null
          : () {
              _playSound();
              playerClockRead.pauseTimer(myTurn: false);
              otherPlayerClockRead.startTimer(myTurn: true);
            },
      child: Container(
        width: screenSizes.width,
        height: btnHeight,
        color: flagDown
            ? Colors.red
            : playerClockWatch.isRunning
            ? Colors.indigoAccent[700]
            : Colors.grey[600],
        child: Center(
          child: Consumer(
            builder: (context, ref, _) {
              return RotatedBox(
                quarterTurns: quarterTurns,
                child: Text(
                  playerClockWatch.formatTimeString,
                  style: TextStyle(
                    fontSize: 65,
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}
