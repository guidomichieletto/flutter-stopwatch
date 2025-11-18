import 'dart:async';

import 'package:flutter/material.dart';
import 'package:stopwatch/main.dart';

class Stopwatch extends StatefulWidget {
  const Stopwatch({super.key});

  @override
  State<Stopwatch> createState() => _StopwatchState();
}

class _StopwatchState extends State<Stopwatch> {
  bool _isRunning = false;
  int _startTick = -1;
  int _lastTick = 0;
  int _stopTick = 0;
  String _displayTime = "00:00";

  Stream<int> _timeStream() async* {
    await for (var tick in App.timer) {
      _lastTick = tick / 10;
      if(tick % 10 == 0) yield tick / 10;
    }
  }

  @override
  void initState() {
    super.initState();

    _timeStream().listen((event) {
      if (_isRunning) {
          int elapsed = _lastTick - _startTick;
          int minutes = (elapsed / 60).floor();
          int seconds = elapsed % 60;

        setState(() {
          _displayTime = "${minutes.toString().padLeft(2, '0')}:${seconds.toString().padLeft(2, '0')}";
        });
      }
    });
  }

  void _start() {
    _isRunning = true;
    if(_startTick == -1) {
      _startTick = _lastTick;
    } else {
      _startTick += (_lastTick - _stopTick);
    }
  }

  void _stop() {
    _isRunning = false;
    _stopTick = _lastTick;
  }

  void _reset() {
    _isRunning = false;
    _startTick = -1;
    setState(() {
      _displayTime = "00:00";
    });
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text("Non utilizzare questo cronometro per cronometrare seriamente il tempo!", style: TextStyle(fontSize: 18, color: Colors.red), textAlign: TextAlign.center,),
        SizedBox(height: 40),
        Text(
          _displayTime,
          style: TextStyle(fontSize: 64, fontWeight: FontWeight.bold),
        ),
        SizedBox(height: 20),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            IconButton.filled(
              onPressed: _start,
              icon: Icon(Icons.play_arrow, size: 48),
            ),
            SizedBox(width: 20),
            IconButton.filled(
              onPressed: _stop,
              icon: Icon(Icons.stop, size: 48),
            ),
            SizedBox(width: 20),
            IconButton.filled(
              onPressed: _reset,
              icon: Icon(Icons.refresh, size: 48),
            ),
          ],
        )
      ],
    );
  }
}