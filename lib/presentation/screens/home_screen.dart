import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:ch_klok/internal/router/app_router.dart';
import 'package:ch_klok/presentation/components/index.dart';
import 'package:ch_klok/presentation/providers/clock_providers.dart';
import 'package:ch_klok/presentation/providers/timers_providers.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, ref) {
    final screenSizes = MediaQuery.of(context).size;
    final screenPadding = MediaQuery.of(context).padding;
    final usableHeight =
        screenSizes.height - screenPadding.top - screenPadding.bottom;
    final eightPercentHeight = (usableHeight * 8) / 100;
    final btnHeight = (usableHeight - eightPercentHeight) / 2;

    final timerSelectedProviderRef = ref.watch(timerSelectedProvidersProvider);

    final clockPlayerOne = clockProvider("player1");
    final clockPlayerTwo = clockProvider("player2");

    final clockProviderWatchPlayerOne = ref.watch(clockPlayerOne);
    final clockProviderReadPlayerOne = ref.read(clockPlayerOne.notifier);

    final clockProviderWatchPlayerTwo = ref.watch(clockPlayerTwo);
    final clockProviderReadPlayerTwo = ref.read(clockPlayerTwo.notifier);

    final isPlaying =
        clockProviderWatchPlayerOne.isRunning ||
        clockProviderWatchPlayerTwo.isRunning;
    final isTimerZero =
        clockProviderWatchPlayerOne.totalSeconds == 0 ||
        clockProviderWatchPlayerTwo.totalSeconds == 0;

    handlePauseClock() {
      if (isPlaying) {
        clockProviderReadPlayerOne.pauseTimer(
          myTurn: clockProviderWatchPlayerOne.myTurn,
          increment: false,
        );
        clockProviderReadPlayerTwo.pauseTimer(
          myTurn: clockProviderWatchPlayerTwo.myTurn,
          increment: false,
        );
        return;
      }

      if (clockProviderWatchPlayerOne.myTurn) {
        clockProviderReadPlayerOne.startTimer(myTurn: true);
      } else {
        clockProviderReadPlayerTwo.startTimer(myTurn: true);
      }
    }

    showTimerOverDialog({required String msg}) {
      showDialog(
        context: context,
        builder: (BuildContext context) {
          return AlertDialog(
            title: Text(msg),
            content: Text("Are you sure you want to start again?"),
            actions: <Widget>[
              TextButton(
                child: Text("Cancel"),
                onPressed: () {
                  Navigator.of(context).pop();
                },
              ),
              TextButton(
                child: Text("Confirm"),
                onPressed: () {
                  Navigator.of(context).pop();
                },
              ),
            ],
          );
        },
      );
    }

    ref.listen(clockPlayerOne, (previous, next) {
      if (next.totalSeconds == 0 &&
          timerSelectedProviderRef.asData?.value != null) {
        showTimerOverDialog(msg: "Player One Time Over");
        return;
      }
    });

    ref.listen(clockPlayerTwo, (previous, next) {
      if (next.totalSeconds == 0 &&
          timerSelectedProviderRef.asData?.value != null) {
        showTimerOverDialog(msg: "Player Two Time Over");
        return;
      }
    });

    return Scaffold(
      resizeToAvoidBottomInset: false,
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            BtnPlayer(
              playerClockRead: clockProviderReadPlayerOne,
              playerClockWatch: clockProviderWatchPlayerOne,
              otherPlayerClockRead: clockProviderReadPlayerTwo,
              otherPlayerClockWatch: clockProviderWatchPlayerTwo,
              timerSelected: timerSelectedProviderRef.asData?.value == null,
              screenSizes: screenSizes,
              btnHeight: btnHeight,
              quarterTurns: 2,
              flagDown:
                  timerSelectedProviderRef.asData?.value != null && isTimerZero,
            ),

            Container(
              width: screenSizes.width,
              height: eightPercentHeight,
              color: Colors.grey[300],
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  IconButton(
                    onPressed: isTimerZero
                        ? null
                        : () {
                            handlePauseClock();
                          },
                    icon: Visibility(
                      visible: !isPlaying,
                      replacement: Icon(Icons.pause),
                      child: Icon(Icons.play_arrow),
                    ),
                  ),
                  IconButton(
                    onPressed: () {
                      clockProviderReadPlayerOne.resetTimer();
                      clockProviderReadPlayerTwo.resetTimer();
                    },
                    icon: Icon(Icons.reset_tv),
                  ),
                  IconButton(
                    onPressed: isPlaying
                        ? null
                        : () {
                            context.push(AppRoutes.settings);
                          },
                    icon: Icon(Icons.settings),
                  ),
                ],
              ),
            ),

            BtnPlayer(
              playerClockRead: clockProviderReadPlayerTwo,
              playerClockWatch: clockProviderWatchPlayerTwo,
              otherPlayerClockRead: clockProviderReadPlayerOne,
              otherPlayerClockWatch: clockProviderWatchPlayerOne,
              timerSelected: timerSelectedProviderRef.asData?.value == null,
              screenSizes: screenSizes,
              btnHeight: btnHeight,
              flagDown:
                  timerSelectedProviderRef.asData?.value != null && isTimerZero,
            ),
          ],
        ),
      ),
    );
  }
}
