enum PriceTrend { up, down, stable }

class CommodityPrice {
  final String id;
  final String nameBn;
  final String nameEn;
  final String category;
  final double wholesalePrice; // ৳ per maund/kg
  final double retailPrice;    // ৳ per kg
  final String unitBn;
  final PriceTrend trend;
  final double changePercentage;
  final String division;
  final DateTime lastUpdated;

  const CommodityPrice({
    required this.id,
    required this.nameBn,
    this.nameEn = '',
    required this.category,
    required this.wholesalePrice,
    required this.retailPrice,
    required this.unitBn,
    required this.trend,
    required this.changePercentage,
    required this.division,
    required this.lastUpdated,
  });
}
