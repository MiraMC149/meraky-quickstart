import 'package:flutter/material.dart';
import 'package:meraky_session/app_routes.dart';

class Crypto {
  const Crypto({required this.name, required this.symbol, required this.price});

  final String name;
  final String symbol;
  final double price;

  String get formattedPrice => '\$${price.toStringAsFixed(2)}';
}

const _cryptos = [
  Crypto(name: 'Bitcoin', symbol: 'BTC', price: 83423.00),
  Crypto(name: 'Ethereum', symbol: 'ETH', price: 3120.50),
  Crypto(name: 'Tether', symbol: 'USDT', price: 1.00),
  Crypto(name: 'BNB', symbol: 'BNB', price: 590.20),
  Crypto(name: 'Solana', symbol: 'SOL', price: 142.80),
  Crypto(name: 'XRP', symbol: 'XRP', price: 2.31),
  Crypto(name: 'Cardano', symbol: 'ADA', price: 0.71),
  Crypto(name: 'Dogecoin', symbol: 'DOGE', price: 0.18),
];

/// Peach colors used only by the crypto screens; the rest of the app keeps
/// the theme from main.dart.
final cryptoTheme = ThemeData(
  colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepOrange),
  useMaterial3: true,
);

class CryptoListView extends StatelessWidget {
  const CryptoListView({super.key});

  @override
  Widget build(BuildContext context) {
    return Theme(
      data: cryptoTheme,
      child: Scaffold(
        appBar: AppBar(title: const Text('Crypto List')),
        body: ListView.builder(
          itemCount: _cryptos.length,
          itemBuilder: (context, index) {
            final crypto = _cryptos[index];
            return ListTile(
              // First letter of the symbol, so Tether (USDT) shows "U".
              leading: CircleAvatar(child: Text(crypto.symbol[0])),
              title: Text(crypto.name),
              subtitle: Text(crypto.symbol),
              trailing: Text(crypto.formattedPrice),
              onTap: () {
                Navigator.pushNamed(
                  context,
                  AppRoutes.cryptoDetail,
                  arguments: crypto,
                );
              },
            );
          },
        ),
      ),
    );
  }
}

/// Shows the symbol and price of the [Crypto] sent as route arguments.
class CryptoDetailView extends StatelessWidget {
  const CryptoDetailView({super.key});

  @override
  Widget build(BuildContext context) {
    final crypto = ModalRoute.of(context)!.settings.arguments as Crypto;

    return Theme(
      data: cryptoTheme,
      child: Scaffold(
        appBar: AppBar(title: const Text('Crypto Details')),
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                crypto.symbol,
                style:
                    const TextStyle(fontSize: 40, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 16),
              Text(crypto.formattedPrice, style: const TextStyle(fontSize: 24)),
            ],
          ),
        ),
      ),
    );
  }
}
