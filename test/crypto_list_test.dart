import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:meraky_session/app_routes.dart';
import 'package:meraky_session/views/crypto_list_view.dart';

void main() {
  testWidgets('tapping a crypto opens its symbol and price', (tester) async {
    // Own MaterialApp, so this passes whichever `home:` main.dart uses.
    await tester.pumpWidget(
      MaterialApp(
        home: const CryptoListView(),
        routes: {
          AppRoutes.cryptoDetail: (context) => const CryptoDetailView(),
        },
      ),
    );
    expect(find.byType(ListTile), findsNWidgets(8));

    await tester.tap(find.text('Bitcoin'));
    await tester.pumpAndSettle();
    expect(find.text('Crypto Details'), findsOneWidget);
    expect(find.text('BTC'), findsOneWidget);
    expect(find.text('\$83423.00'), findsOneWidget);

    await tester.pageBack();
    await tester.pumpAndSettle();
    expect(find.text('Dogecoin'), findsOneWidget);
  });
}
