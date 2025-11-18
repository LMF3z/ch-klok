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

    final clockProviderWatchPlayerOne = ref.watch(clockProvider("player1"));
    final clockProviderReadPlayerOne = ref.read(
      clockProvider("player1").notifier,
    );

    final clockProviderWatchPlayerTwo = ref.watch(clockProvider("player2"));
    final clockProviderReadPlayerTwo = ref.read(
      clockProvider("player2").notifier,
    );

    final isPlaying =
        clockProviderWatchPlayerOne.isRunning ||
        clockProviderWatchPlayerTwo.isRunning;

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
            ),

            Container(
              width: screenSizes.width,
              height: eightPercentHeight,
              color: Colors.grey[300],
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  IconButton(
                    onPressed: () {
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
            ),
          ],
        ),
      ),
    );
  }
}
