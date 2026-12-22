import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:meraky_session/app_routes.dart';
import 'package:meraky_session/controller/app_controllers.dart';
import 'package:meraky_session/views/riverpod_crypto_view.dart';
import 'package:meraky_session/views/watch_read_select_view.dart';

void main() {
  Widget app() => ProviderScope(
        child: MaterialApp(
          home: const RiverpodCryptoView(),
          routes: {
            AppRoutes.watchReadSelect: (context) => const WatchReadSelectView(),
          },
        ),
      );

  testWidgets('star toggles a favorite and updates the badge', (tester) async {
    await tester.pumpWidget(app());
    await tester.pumpAndSettle();
    expect(find.widgetWithText(Badge, '0'), findsOneWidget);

    await tester.tap(find.byTooltip('Add to favorites').first);
    await tester.pumpAndSettle();
    expect(find.widgetWithText(Badge, '1'), findsOneWidget);

    await tester.tap(find.byTooltip('Remove from favorites'));
    await tester.pumpAndSettle();
    expect(find.widgetWithText(Badge, '0'), findsOneWidget);
  });

  testWidgets('build counters: +BTC twice, USD/EUR once', (tester) async {
    // Tests have no network, so every logo fails to load. Ignore only that.
    final originalOnError = FlutterError.onError;
    FlutterError.onError = (details) {
      if (details.exception is! NetworkImageLoadException) {
        originalOnError?.call(details);
      }
    };
    addTearDown(() => FlutterError.onError = originalOnError);

    await tester.pumpWidget(app());
    await tester.pumpAndSettle();

    // Twice, because leaving the screen must reset the demo.
    for (var visit = 0; visit < 2; visit++) {
      await tester.tap(find.text('1. Bitcoin'));
      await tester.pumpAndSettle();
      expect(find.text('watch: {BTC: 1, ETH: 2} USD · builds 1'), findsOneWidget);

      for (final button in ['+ BTC', '+ BTC', 'USD/EUR']) {
        await tester.tap(find.text(button));
        await tester.pumpAndSettle();
      }
      expect(find.text('watch: {BTC: 3, ETH: 2} EUR · builds 4'), findsOneWidget);
      expect(find.text('select total: 5 · builds 3'), findsOneWidget);
      expect(find.text('EUR · builds 4'), findsOneWidget);
      expect(find.text('Selector BTC: 3 · builds 3'), findsOneWidget);

      // SOL changes the total but not BTC.
      await tester.tap(find.text('+ SOL'));
      await tester.pumpAndSettle();
      expect(find.text('select total: 6 · builds 4'), findsOneWidget);
      expect(find.text('Selector BTC: 3 · builds 3'), findsOneWidget);

      await tester.pageBack();
      await tester.pumpAndSettle();
    }
  });
}
