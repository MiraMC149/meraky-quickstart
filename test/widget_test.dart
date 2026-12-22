import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:meraky_session/main.dart';

void main() {
  testWidgets('switch flips the app to Arabic and RTL', (tester) async {
    await tester.pumpWidget(const MyApp());
    await tester.pumpAndSettle();

    expect(find.text('Welcome, Mira!'), findsOneWidget);
    expect(Directionality.of(tester.element(find.byType(Card))),
        TextDirection.ltr);

    await tester.tap(find.byType(Switch));
    await tester.pumpAndSettle();

    expect(find.text('أهلاً بك، Mira!'), findsOneWidget);
    expect(Directionality.of(tester.element(find.byType(Card))),
        TextDirection.rtl);
  });
}
