import 'package:flutter/material.dart';
import 'package:stopwatch/stopwatch.dart';

void main() {
  runApp(const App());
}

class App extends StatelessWidget {
  const App({super.key});
  static final Stream timer = Stream.periodic(Duration(milliseconds: 100), (i) => i);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Stopwatch',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
      ),
      home: Scaffold(
        appBar: AppBar(
          backgroundColor: Theme.of(context).colorScheme.inversePrimary,
          title: const Text('Stopwatch App'),
        ),
        body: const Center(
          child: Stopwatch(),
        ),
      ),
    );
  }
}