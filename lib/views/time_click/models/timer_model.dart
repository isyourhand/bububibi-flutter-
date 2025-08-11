import 'package:flutter/material.dart';
import 'dart:async';

class TimerModel extends ChangeNotifier {
  Timer? _timer;
  Timer? get getTimer => _timer;
  void setTimer(Timer? newTimer) {
    _timer = newTimer;
    notifyListeners();
  }

  Duration _currentDuration = Duration.zero;
  bool _isRunning = false;

  Duration get currentDuration => _currentDuration;
  bool get isRunning => _isRunning;

  void resetDuration() {
    _currentDuration = Duration.zero;
    notifyListeners();
  }

  void setRunning(bool running) {
    _isRunning = running;
    notifyListeners();
  }

  void setCurrentDuration(Duration newDuration) {
    _currentDuration = newDuration;
    notifyListeners();
  }

  void _onTick(Timer timer) {
    // To be implemented by subclasses.
  }

  void stopTimer() {
    _timer?.cancel();
    setRunning(false);
    notifyListeners();
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }
}
