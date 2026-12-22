// Riverpod wiring for the app's global ChangeNotifier controllers.
//   * Reactive (rebuild on change): ref.watch(<provider>)
//   * One-shot / no rebuild: appContainer.read(<provider>)

import 'package:flutter_riverpod/flutter_riverpod.dart';
export 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:meraky_session/controller/counter_controller/controller_counter.dart';
import 'package:meraky_session/controller/crypto_controller/controller_crypto.dart';
import 'package:meraky_session/controller/portfolio_controller/controller_portfolio.dart';

// Shared container used by main.dart and for non-reactive reads (e.g. button taps).
final ProviderContainer appContainer = ProviderContainer();

// Exposes ControllerCounter to the widgets.
final counterProvider =
    ChangeNotifierProvider<ControllerCounter>((ref) => ControllerCounter());

// Exposes ControllerCrypto (coin list + favorites).
final cryptoProvider =
    ChangeNotifierProvider<ControllerCrypto>((ref) => ControllerCrypto());

// autoDispose: leaving the demo screen resets it, so every visit starts from
// the same numbers.
final portfolioProvider =
    ChangeNotifierProvider.autoDispose<ControllerPortfolio>(
        (ref) => ControllerPortfolio());
