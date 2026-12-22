import 'package:flutter/material.dart';

class CounterView extends StatefulWidget {
  const CounterView({super.key});

  @override
  State<CounterView> createState() => _CounterViewState();
}

class _CounterViewState extends State<CounterView> {
  int _count = 0;

  void _incrementCounter() {
    // setState(() {
      _count++;
    // });
    print(_count);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text('$_count'),
            GestureDetector(
              onTap: () {
                _incrementCounter();
              },
              child: const Icon(Icons.add),
            ),
          ],
        ),
      ),
    );
  }
}
