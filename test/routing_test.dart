import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:meraky_session/main.dart';

void main() {
  Future<void> tapText(WidgetTester tester, String text) async {
    await tester.tap(find.textContaining(text));
    await tester.pumpAndSettle();
  }

  testWidgets('push opens Red to Yellow and back returns home', (tester) async {
    await tester.pumpWidget(const MyApp());
    await tester.pumpAndSettle();
    await tapText(tester, 'Red to Yellow');
    expect(find.text('Item 1'), findsOneWidget);
    await tester.pageBack();
    await tester.pumpAndSettle();
    expect(find.text('Routing Demo'), findsOneWidget);
  });

  testWidgets('pushNamed opens ListView Comparison', (tester) async {
    await tester.pumpWidget(const MyApp());
    await tester.pumpAndSettle();
    await tapText(tester, 'ListView Comparison');
    expect(find.text('ListView vs ListView.builder'), findsOneWidget);
  });

  testWidgets('data arrives both ways; remove-until clears the stack',
      (tester) async {
    await tester.pumpWidget(const MyApp());
    await tester.pumpAndSettle();
    await tapText(tester, 'Passing Data');
    await tester.enterText(find.byType(TextField), 'Sara');

    await tapText(tester, 'Send via constructor');
    expect(find.text('Hello, Sara!'), findsOneWidget);
    await tapText(tester, 'Go back');
    expect(find.text('Passing Data'), findsOneWidget);

    await tapText(tester, 'Send via route arguments');
    expect(find.text('Hello, Sara!'), findsOneWidget);
    await tapText(tester, 'pushNamedAndRemoveUntil');
    expect(find.text('Routing Demo'), findsOneWidget);
    expect(find.byType(BackButton), findsNothing);
  });
}
