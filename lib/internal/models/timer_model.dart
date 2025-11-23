class TimerModel {
  final int id;
  final String name;
  final int hours;
  final int minutes;
  final int seconds;
  final int increment;
  final bool selected;

  TimerModel({
    required this.id,
    required this.name,
    required this.hours,
    required this.minutes,
    required this.seconds,
    required this.increment,
    this.selected = false,
  });

  set id(int newId) {
    id = newId;
  }

  factory TimerModel.fromJson(Map<String, dynamic> json) {
    return TimerModel(
      id: json['id'],
      name: json['name'],
      hours: json['hours'],
      minutes: json['minutes'],
      seconds: json['seconds'],
      increment: json['increment'],
      selected: json['selected'] ?? false,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'hours': hours,
      'minutes': minutes,
      'seconds': seconds,
      'increment': increment,
      'selected': selected,
    };
  }
}
