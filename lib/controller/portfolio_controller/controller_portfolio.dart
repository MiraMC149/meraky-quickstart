import 'package:flutter/material.dart';

/// Coins owned and the display currency, for the watch / read / select demo.
class ControllerPortfolio extends ChangeNotifier {
  final Map<String, int> _holdings = {'BTC': 1, 'ETH': 2};
  String _currency = 'USD';

  Map<String, int> get holdings => Map.unmodifiable(_holdings);
  String get currency => _currency;
  int get total => _holdings.values.fold(0, (sum, amount) => sum + amount);

  int amountOf(String symbol) => _holdings[symbol] ?? 0;

  void add(String symbol) {
    _holdings[symbol] = amountOf(symbol) + 1;
    notifyListeners();
  }

  void toggleCurrency() {
    _currency = _currency == 'USD' ? 'EUR' : 'USD';
    notifyListeners();
  }
}
