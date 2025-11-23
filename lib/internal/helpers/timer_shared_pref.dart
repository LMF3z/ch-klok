import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import 'package:ch_klok/internal/models/index.dart';

class TimerSharedPref {
  static final String _nameKey = "TIMERS";
  static final String _nameSelectedKey = "TIMER_SELECTED";

  static Future<bool> addTimer(TimerModel value) async {
    final timers = await getTimers();

    final modified = TimerModel(
      id: timers == null ? 1 : timers.length + 1,
      name: value.name,
      hours: value.hours,
      minutes: value.minutes,
      seconds: value.seconds,
      increment: value.increment,
    );

    timers?.add(modified);

    final pref = await SharedPreferences.getInstance();

    return pref.setString(_nameKey, jsonEncode(timers));
  }

  static Future<List<TimerModel>?> getTimers() async {
    final pref = await SharedPreferences.getInstance();

    final value = pref.getString(_nameKey);

    if (value == null) return [];

    final decode = jsonDecode(value);

    if (decode == false) return [];

    final res = decode != null
        ? (decode as List).map((e) => TimerModel.fromJson(e)).toList()
        : [];

    return res as List<TimerModel>;
  }

  static Future<void> markAsSelectTimer(int id) async {
    final pref = await SharedPreferences.getInstance();
    final value = pref.getString(_nameKey);
    final decode = jsonDecode(value!);

    if (decode == false || decode == null) return;

    final modified =
        ((decode as List).map((e) => TimerModel.fromJson(e)).toList()).map((e) {
          if (e.id == id) {
            return TimerModel(
              id: e.id,
              name: e.name,
              hours: e.hours,
              minutes: e.minutes,
              seconds: e.seconds,
              increment: e.increment,
              selected: !e.selected,
            );
          } else {
            return TimerModel(
              id: e.id,
              name: e.name,
              hours: e.hours,
              minutes: e.minutes,
              seconds: e.seconds,
              increment: e.increment,
              selected: false,
            );
          }
        }).toList();

    await saveSelected(
      value: modified.firstWhere((element) => element.id == id),
    );

    pref.setString(_nameKey, jsonEncode(modified));
  }

  static Future<bool> saveSelected({required TimerModel value}) async {
    final pref = await SharedPreferences.getInstance();

    if (!value.selected) {
      return pref.remove(_nameSelectedKey);
    }

    return pref.setString(_nameSelectedKey, jsonEncode(value));
  }

  static Future<TimerModel?> getTimerSelected() async {
    final pref = await SharedPreferences.getInstance();
    final value = pref.getString(_nameSelectedKey);
    if (value == null) return null;
    final decode = jsonDecode(value);
    return decode != null ? TimerModel.fromJson(decode) : null;
  }

  static Future<bool> removeTimer(TimerModel value) async {
    final timers = await getTimers();
    timers?.removeWhere((element) => element.name == value.name);

    final pref = await SharedPreferences.getInstance();

    if (value.selected) {
      await pref.remove(_nameSelectedKey);
    }

    return pref.setString(_nameKey, jsonEncode(timers));
  }

  static Future<bool> removeKey(String key) async {
    final pref = await SharedPreferences.getInstance();
    return pref.remove(key);
  }

  static Future<bool> clearAll() async {
    final pref = await SharedPreferences.getInstance();
    return pref.clear();
  }
}
