class Clock {
  String id;
  int totalSeconds;
  bool isRunning;
  String formatTimeString;
  bool myTurn;
  int incrementSeconds;

  Clock({
    required this.id,
    required this.totalSeconds,
    required this.isRunning,
    required this.formatTimeString,
    required this.myTurn,
    required this.incrementSeconds,
  });
}
