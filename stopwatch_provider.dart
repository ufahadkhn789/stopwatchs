import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';

class StopwatchProvider with ChangeNotifier {
  final Stopwatch _stopwatch = Stopwatch();
  late final Ticker _ticker;

  Duration _elapsed = Duration.zero;
  Duration get elapsed => _elapsed;

  /// ✅ ADD THIS: expose running state
  bool get isRunning => _stopwatch.isRunning;

  StopwatchProvider() {
    _ticker = Ticker(_onTick);
  }

  void _onTick(Duration _) {
    _elapsed = _stopwatch.elapsed;
    notifyListeners();
  }

  void start() {
    if (!_stopwatch.isRunning) {
      _stopwatch.start();
      _ticker.start();
    }
  }

  void stop() {
    if (_stopwatch.isRunning) {
      _stopwatch.stop();
      _ticker.stop();
      notifyListeners();
    }
  }

  void reset() {
    stop();
    _stopwatch.reset();
    _elapsed = Duration.zero;
    notifyListeners();
  }

  /// ✅ ADD THIS: toggle method for Start/Pause button
  void toggle() {
    if (_stopwatch.isRunning) {
      stop();
    } else {
      start();
    }
  }

  @override
  void dispose() {
    _ticker.dispose();
    super.dispose();
  }
}
