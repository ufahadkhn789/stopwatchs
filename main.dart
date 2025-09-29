import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'stopwatch_provider.dart';
import 'stopwatch_screen.dart';

void main() {
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => StopwatchProvider()),
      ],
      child: const MaterialApp(
        debugShowCheckedModeBanner: false,
        home: StopwatchScreen(),
      ),
    ),
  );
}
