import 'package:flutter/material.dart';

class CounterPage extends StatefulWidget {
  @override
  State createState() {
    return CounterPageState();
  }
}

class CounterPageState extends State {
  int counter = 0;

  @override
  Widget build(BuildContext context) {
    print('⚙️');
    return Scaffold(
      appBar: AppBar(),
      body: Center(
        child: Text(
          '$counter',
          style: const TextStyle(
            fontSize: 40,
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          counter++;
          setState(() {});
        },
      ),
    );
  }
}
