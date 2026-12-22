import 'package:flutter/material.dart';
import 'package:meraky_session/app_routes.dart';
import 'package:meraky_session/controller/app_controllers.dart';
import 'package:meraky_session/controller/crypto_controller/controller_crypto.dart';
import 'package:meraky_session/views/crypto_list_view.dart' show cryptoTheme;

/// Crypto list whose favorites live in [cryptoProvider].
class RiverpodCryptoView extends ConsumerWidget {
  const RiverpodCryptoView({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // read: the coin list never changes, so there is nothing to listen to.
    final coins = ref.read(cryptoProvider).coins;

    return Theme(
      data: cryptoTheme,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Crypto List'),
          actions: const [_FavoriteBadge()],
        ),
        body: ListView.builder(
          itemCount: coins.length,
          itemBuilder: (context, index) =>
              _CoinTile(rank: index + 1, coin: coins[index]),
        ),
      ),
    );
  }
}

/// Star in the app bar with the number of favorites.
class _FavoriteBadge extends ConsumerWidget {
  const _FavoriteBadge();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final count = ref.watch(cryptoProvider.select((c) => c.favoriteCount));

    return Padding(
      padding: const EdgeInsetsDirectional.only(end: 16),
      child: Badge(label: Text('$count'), child: const Icon(Icons.star)),
    );
  }
}

class _CoinTile extends ConsumerWidget {
  const _CoinTile({required this.rank, required this.coin});

  final int rank;
  final CryptoCoin coin;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // select: only the tile whose star was tapped rebuilds, not the whole list.
    final isFavorite =
        ref.watch(cryptoProvider.select((c) => c.isFavorite(coin.symbol)));

    final change = coin.change24h;
    final changeColor =
        (change ?? 0) < 0 ? Colors.red.shade700 : Colors.green.shade700;

    return ListTile(
      leading: ClipOval(
        child: Image.network(
          coin.imageUrl,
          width: 40,
          height: 40,
          // No internet: show the first letter instead of the logo.
          errorBuilder: (context, error, stackTrace) =>
              CircleAvatar(child: Text(coin.symbol[0])),
        ),
      ),
      title: Text('$rank. ${coin.name}'),
      subtitle: Text(
        change == null
            ? coin.symbol
            : '${coin.symbol} · ${change.toStringAsFixed(2)}% 24h',
        style: TextStyle(color: changeColor),
      ),
      trailing: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text('\$${coin.price.toStringAsFixed(2)}'),
          IconButton(
            tooltip: isFavorite ? 'Remove from favorites' : 'Add to favorites',
            icon: Icon(
              isFavorite ? Icons.star : Icons.star_border,
              color: isFavorite ? Colors.amber : null,
            ),
            onPressed: () =>
                ref.read(cryptoProvider).toggleFavorite(coin.symbol),
          ),
        ],
      ),
      onTap: () => Navigator.pushNamed(context, AppRoutes.watchReadSelect),
    );
  }
}
