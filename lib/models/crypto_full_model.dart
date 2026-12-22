enum Trend { up, down, flat }

class Roi {
  const Roi({required this.times, required this.currency});
  final double times;
  final String currency;

  factory Roi.fromJson(Map<String, dynamic> json) => Roi(
    times: (json['times'] as num).toDouble(),
    currency: json['currency'] as String,
  );

  Map<String, dynamic> toJson() => {'times': times, 'currency': currency};
}

class CoinModel {
  const CoinModel({
    required this.id,
    required this.symbol,
    required this.price,
    this.rank,
    this.roi,
    this.isFavorite = false,
  });

  final String id;
  final String symbol;
  final double price;
  final int? rank; // nullable in the API
  final Roi? roi; // nested object, null for most coins
  final bool isFavorite; // app-only field (not in the API)

  Trend trendFrom(double previous) => price > previous
      ? Trend.up
      : (price < previous ? Trend.down : Trend.flat);

  factory CoinModel.fromJson(Map<String, dynamic> json) => CoinModel(
    id: json['id'] as String,
    symbol: (json['symbol'] as String).toUpperCase(),
    price:
        (json['current_price'] as num?)?.toDouble() ??
        0, // int OR double OR null
    rank: json['market_cap_rank'] as int?,
    roi: json['roi'] == null
        ? null
        : Roi.fromJson(json['roi'] as Map<String, dynamic>),
  );

  Map<String, dynamic> toJson() => {
    'id': id,
    'symbol': symbol.toLowerCase(),
    'current_price': price,
    'market_cap_rank': rank,
    'roi': roi?.toJson(),
  };

  /// Immutable update: a NEW object with some fields changed.
  CoinModel copyWith({double? price, int? rank, bool? isFavorite}) => CoinModel(
    id: id,
    symbol: symbol,
    price: price ?? this.price, 
    // old price -> 10 000
    // new price -> 6000
    // CoinModel.copyWith(price: 6000)
    // CoinModel.copyWith(price: null) or isFavorite was already null
    rank: rank ?? this.rank,
    roi: roi,
    // isFavorite -> new value == null ? set lal old value isFavorite : isFavorite new value
    isFavorite: isFavorite ?? this.isFavorite,
  );

  // Case 1:
  // Coin (id: 5, symbol: ABC, price: 10, rank: 100, roi: ROI, isFavorite: true)
  // Used CoinModel.copyWith(price: 6000)
  // the Coin becomes this Coin (id: 5, symbol: ABC, price: 6000, rank: 100, roi: ROI, isFavorite: true)

  // Case 2:
  // Coin (id: 5, symbol: ABC, price: 10, rank: null, roi: ROI, isFavorite: false)
  // A - Used CoinModel.copyWith(rank: 4)
  // Coin (id: 5, symbol: ABC, price: 10, rank: 4, roi: ROI, isFavorite: false)

  // B- Coin (id: 5, symbol: ABC, price: 10, rank: null, roi: ROI, isFavorite: false)
  // A - Used CoinModel.copyWith(rank: null)

  /// Parse the whole API response (a JSON list).
  static List<CoinModel> listFromJson(List<dynamic> json) =>
      json.map((e) => CoinModel.fromJson(e as Map<String, dynamic>)).toList();

  @override
  bool operator ==(Object other) =>
      other is CoinModel &&
      other.id == id &&
      other.price == price &&
      other.isFavorite == isFavorite;

  @override
  int get hashCode => Object.hash(id, price, isFavorite);

  @override
  String toString() =>
      'CoinModel($symbol, \$$price, rank: $rank, fav: $isFavorite)';
}