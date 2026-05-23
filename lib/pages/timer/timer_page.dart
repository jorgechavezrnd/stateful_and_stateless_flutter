import 'package:flutter/material.dart';
import 'dart:async';

class TimerPage extends StatefulWidget {
  const TimerPage({super.key});

  @override
  State<TimerPage> createState() {
    return TimerPageState();
  }
}

class TimerPageState extends State<TimerPage> {
  int _time = 0;

  @override
  void initState() {
    super.initState();
    Timer.periodic(
      const Duration(seconds: 1),
      (timer) {
        _time++;
        setState(() {});
        if (_time >= 10) {
          timer.cancel();
        }
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Text(
          '$_time',
          style: const TextStyle(fontSize: 50),
        ),
      ),
    );
  }
}
