import 'package:flutter/material.dart';

class Counter2View extends StatelessWidget {
  const Counter2View({super.key});

  @override
  Widget build(BuildContext context) {
    int _count = 0;

    void _incrementCounter() {
      _count++;
      print(_count);
    }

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
              child: Icon(Icons.add),),
          ],
        ),
      ),
    );
  }
}
