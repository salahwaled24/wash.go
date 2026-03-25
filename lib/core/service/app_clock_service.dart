import 'dart:async';
import 'package:flutter/foundation.dart';

/// A global clock service that updates every minute.
/// This service is designed to be a single source of truth for time across the application,
/// avoiding the overhead of multiple timers.
class AppClockService {
  static final AppClockService _instance = AppClockService._internal();

  factory AppClockService() {
    return _instance;
  }

  AppClockService._internal();

  final ValueNotifier<DateTime> _clockNotifier = ValueNotifier<DateTime>(DateTime.now());

  ValueNotifier<DateTime> get clockNotifier => _clockNotifier;

  Timer? _timer;

  void start() {
    if (_timer != null) return;

    _clockNotifier.value = DateTime.now();

    _timer = Timer.periodic(const Duration(minutes: 1), (timer) {
      _clockNotifier.value = DateTime.now();
    });
  }

  void stop() {
    _timer?.cancel();
    _timer = null;
  }
}
