import 'package:flutter/material.dart';

class CryptoCoin {
  const CryptoCoin({
    required this.name,
    required this.symbol,
    required this.price,
    required this.image,
    this.change24h,
  });

  final String name;
  final String symbol;
  final double price;

  /// Path of the logo under [_imageHost].
  final String image;

  /// Price change over 24 hours in percent; null when unknown.
  final double? change24h;

  String get imageUrl => '$_imageHost/$image';
}

const _imageHost = 'https://coin-images.coingecko.com/coins/images';

/// Owns the coin list and remembers which coins are favorites.
class ControllerCrypto extends ChangeNotifier {
  final List<CryptoCoin> coins = const [
    CryptoCoin(
        name: 'Bitcoin',
        symbol: 'BTC',
        price: 83644.00,
        change24h: -0.09,
        image: '1/large/bitcoin.png'),
    CryptoCoin(
        name: 'Ethereum',
        symbol: 'ETH',
        price: 2510.84,
        change24h: -0.63,
        image: '279/large/ethereum.png'),
    CryptoCoin(
        name: 'Tether',
        symbol: 'USDT',
        price: 1.00,
        change24h: 0.00,
        image: '325/large/Tether.png'),
    CryptoCoin(
        name: 'BNB',
        symbol: 'BNB',
        price: 742.55,
        change24h: -0.19,
        image: '825/large/bnb-icon2_2x.png'),
    CryptoCoin(
        name: 'XRP',
        symbol: 'XRP',
        price: 1.37,
        change24h: -0.11,
        image: '44/large/xrp-symbol-white-128.png'),
    CryptoCoin(
        name: 'USDC',
        symbol: 'USDC',
        price: 1.00,
        change24h: -0.001,
        image: '6319/large/USDC.png'),
    CryptoCoin(
        name: 'Solana',
        symbol: 'SOL',
        price: 107.45,
        change24h: -0.68,
        image: '4128/large/solana.png'),
    CryptoCoin(
        name: 'TRON',
        symbol: 'TRX',
        price: 0.33,
        change24h: 0.91,
        image: '1094/large/photo_2026-04-13_09-59-16.png'),
    CryptoCoin(
        name: 'Figure Heloc',
        symbol: 'FIGR_HELOC',
        price: 1.03,
        image: '68480/large/figure.png'),
    CryptoCoin(
        name: 'Zcash',
        symbol: 'ZEC',
        price: 1249.39,
        change24h: 1.91,
        image: '486/large/Brandmark-Yellow_%281%29.png'),
    CryptoCoin(
        name: 'Hyperliquid',
        symbol: 'HYPE',
        price: 81.64,
        change24h: -1.75,
        image: '50882/large/hyperliquid.jpg'),
    CryptoCoin(
        name: 'Dogecoin',
        symbol: 'DOGE',
        price: 0.08,
        change24h: 0.01,
        image: '5/large/dogecoin.png'),
  ];

  final Set<String> _favorites = {};

  int get favoriteCount => _favorites.length;

  bool isFavorite(String symbol) => _favorites.contains(symbol);

  void toggleFavorite(String symbol) {
    // remove() returns false when the symbol was not a favorite yet.
    if (!_favorites.remove(symbol)) _favorites.add(symbol);
    notifyListeners();
  }
}
