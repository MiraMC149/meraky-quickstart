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

  static const String _imageHost = 'https://assets.coingecko.com/coins/images';

  String get imageUrl => '$_imageHost/$image';

  factory CryptoCoin.fromMap(Map<String, dynamic> map) {
    final rawPrice = map['price'];
    final rawChange = map['change24h'];

    return CryptoCoin(
      name: (map['name'] as String?) ?? '',
      symbol: (map['symbol'] as String?) ?? '',
      price: rawPrice is num ? rawPrice.toDouble() : 0.0,
      image: (map['image'] as String?) ?? '',
      change24h: rawChange is num ? rawChange.toDouble() : null,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'name': name,
      'symbol': symbol,
      'price': price,
      'image': image,
      'change24h': change24h,
    };
  }
}