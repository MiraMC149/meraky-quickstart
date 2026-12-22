import 'package:flutter/material.dart';
import 'package:meraky_session/controller/app_controllers.dart';
import 'package:meraky_session/views/crypto_list_view.dart' show cryptoTheme;

/// Each row listens to the same provider in a different way and shows how many
/// times it was built. Tap +BTC twice and USD/EUR once, then compare:
///   watch 4 (every change), select total 3, child 4, Selector BTC 3.
class WatchReadSelectView extends ConsumerWidget {
  const WatchReadSelectView({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // This widget must not watch the provider: if it rebuilt, it would rebuild
    // every row and the counters would all be the same.
    return Theme(
      data: cryptoTheme,
      child: Scaffold(
        appBar: AppBar(title: const Text('S9 · watch / read / select')),
        body: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // watch: rebuilds on every notifyListeners().
              _BuildCounter(
                text: (ref) {
                  final portfolio = ref.watch(portfolioProvider);
                  return 'watch: ${portfolio.holdings} ${portfolio.currency}';
                },
              ),

              // select: rebuilds only when the total is different.
              _BuildCounter(
                text: (ref) {
                  final total =
                      ref.watch(portfolioProvider.select((p) => p.total));
                  return 'select total: $total';
                },
              ),

              // Like Consumer's `child`: the text rebuilds on every change, but
              // the icon is created once out here and reused.
              _BuildCounter(
                text: (ref) => ref.watch(portfolioProvider).currency,
                child: const Icon(Icons.payments),
              ),

              // Riverpod has no Selector widget (that is from the provider
              // package); selecting one value does the same job.
              _BuildCounter(
                text: (ref) {
                  final btc = ref.watch(
                      portfolioProvider.select((p) => p.amountOf('BTC')));
                  return 'Selector BTC: $btc';
                },
              ),
              const SizedBox(height: 8),

              // read: the buttons change the state without listening to it.
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  ElevatedButton(
                    onPressed: () => ref.read(portfolioProvider).add('BTC'),
                    child: const Text('+ BTC'),
                  ),
                  ElevatedButton(
                    onPressed: () => ref.read(portfolioProvider).add('SOL'),
                    child: const Text('+ SOL'),
                  ),
                  ElevatedButton(
                    onPressed: () =>
                        ref.read(portfolioProvider).toggleCurrency(),
                    child: const Text('USD/EUR'),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Shows [text] followed by how many times this row was built. Whatever [text]
/// watches through `ref` decides when the row rebuilds.
class _BuildCounter extends ConsumerStatefulWidget {
  const _BuildCounter({required this.text, this.child});

  final String Function(WidgetRef ref) text;
  final Widget? child;

  @override
  ConsumerState<_BuildCounter> createState() => _BuildCounterState();
}

class _BuildCounterState extends ConsumerState<_BuildCounter> {
  int _builds = 0;

  @override
  Widget build(BuildContext context) {
    // Counting inside build is only for this demo; build should normally have
    // no side effects.
    _builds++;
    final child = widget.child;

    return Row(
      children: [
        if (child != null) ...[child, const SizedBox(width: 4)],
        Flexible(child: Text('${widget.text(ref)} · builds $_builds')),
      ],
    );
  }
}
