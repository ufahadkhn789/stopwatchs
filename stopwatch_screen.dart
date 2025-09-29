import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'stopwatch_provider.dart';

class StopwatchScreen extends StatelessWidget {
  const StopwatchScreen({super.key});

  String formatDuration(Duration duration) {
    String twoDigits(int n) => n.toString().padLeft(2, '0');
    final minutes = twoDigits(duration.inMinutes.remainder(60));
    final seconds = twoDigits(duration.inSeconds.remainder(60));
    final milliseconds = (duration.inMilliseconds.remainder(1000) ~/ 10)
        .toString()
        .padLeft(2, '0');
    return "$minutes:$seconds.$milliseconds";
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<StopwatchProvider>();

    return Scaffold(
      appBar: AppBar(title: const Text('Stopwatch')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              formatDuration(provider.elapsed),
              style: const TextStyle(fontSize: 60),
            ),
            const SizedBox(height: 40),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ElevatedButton(
                  onPressed: provider.toggle, // ✅ Use toggle
                  style: ElevatedButton.styleFrom(
                    backgroundColor:
                    provider.isRunning ? Colors.red : Colors.green,
                  ),
                  child: Text(provider.isRunning ? 'Pause' : 'Start'),
                ),
                const SizedBox(width: 20),
                ElevatedButton(
                  onPressed: !provider.isRunning &&
                      provider.elapsed > Duration.zero
                      ? provider.reset
                      : null,
                  child: const Text('Reset'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
