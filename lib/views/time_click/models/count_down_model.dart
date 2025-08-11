import 'package:bibibubu/views/time_click/models/timer_model.dart';

import 'dart:async';

// Model for the Count-Down timer.
class CountDownModel extends TimerModel {
  late Duration _initialDuration;
  Duration get initialDuration => _initialDuration;

  CountDownModel({required Duration initialDuration}) {
    _initialDuration = initialDuration;
    setCurrentDuration(_initialDuration);
  }

  double get progress => _initialDuration.inSeconds > 0
      ? currentDuration.inMilliseconds / _initialDuration.inMilliseconds
      : 0.0;

  void setInitialDuration(Duration newDuration) {
    _initialDuration = newDuration;
    if (!isRunning) {
      setCurrentDuration(_initialDuration);
      notifyListeners();
    }
  }

  void startTimer() {
    if (isRunning || currentDuration == Duration.zero) return;

    setRunning(true);

    setTimer(Timer.periodic(const Duration(seconds: 1), _onTick));
    notifyListeners();
  }

  @override
  void _onTick(Timer timer) {
    if (currentDuration.inSeconds > 0) {
      setCurrentDuration(currentDuration - const Duration(seconds: 1));
    } else {
      stopTimer();
    }
  }
}
