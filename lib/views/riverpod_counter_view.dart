import 'package:flutter/material.dart';
import 'package:meraky_session/controller/app_controllers.dart';

// ConsumerWidget can use WidgetRef to watch Riverpod providers.
class RiverpodCounterView extends ConsumerWidget {
  const RiverpodCounterView({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // ref.watch rebuilds this widget whenever the counter changes.
    final counterState = ref.watch(counterProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Counter page')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text('The button has been pressed this many times:'),
            Text('${counterState.counter}'),
            GestureDetector(
              // read() does not listen — safe for one-off actions like increment.
              onTap: () => appContainer.read(counterProvider).increment(),
              child: Container(
                width: 50,
                height: 50,
                decoration: BoxDecoration(
                  color: Colors.blue,
                  border: Border.all(color: Colors.black, width: 2),
                  borderRadius: BorderRadius.circular(30),
                ),
                child: const Icon(Icons.add),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
