import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:meraky_session/controller/app_controllers.dart';
import 'package:meraky_session/views/riverpod_counter_view.dart';

void main() {
  testWidgets('tapping + updates the counter on screen', (tester) async {
    await tester.pumpWidget(
      UncontrolledProviderScope(
        container: appContainer,
        child: const MaterialApp(home: RiverpodCounterView()),
      ),
    );
    expect(find.text('0'), findsOneWidget);

    await tester.tap(find.byIcon(Icons.add));
    await tester.pump();
    expect(find.text('1'), findsOneWidget);
  });
}
