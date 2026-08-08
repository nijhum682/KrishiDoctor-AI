import 'package:flutter/material.dart';
import '../../data/models/market_price_model.dart';
import '../../data/services/market_price_service.dart';

class MarketProvider with ChangeNotifier {
  String _selectedDivision = 'ঢাকা';
  String _searchQuery = '';
  List<CommodityPrice> _prices = [];

  MarketProvider() {
    loadPrices();
  }

  String get selectedDivision => _selectedDivision;
  String get searchQuery => _searchQuery;
  List<CommodityPrice> get prices => _prices;

  final List<String> divisions = const [
    'ঢাকা',
    'রাজশাহী',
    'রংপুর',
    'ময়মনসিংহ',
    'চট্টগ্রাম',
    'খুলনা',
    'সিলেট',
    'বরিশাল',
  ];

  void setDivision(String division) {
    _selectedDivision = division;
    loadPrices();
  }

  void setSearchQuery(String query) {
    _searchQuery = query;
    notifyListeners();
  }

  void loadPrices() {
    _prices = MarketPriceService.getSampleMarketPrices(_selectedDivision);
    notifyListeners();
  }

  List<CommodityPrice> get filteredPrices {
    if (_searchQuery.trim().isEmpty) return _prices;
    return _prices
        .where((p) =>
            p.nameBn.toLowerCase().contains(_searchQuery.toLowerCase()) ||
            p.category.toLowerCase().contains(_searchQuery.toLowerCase()))
        .toList();
  }
}
