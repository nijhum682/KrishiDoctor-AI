import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_translations.dart';
import '../../../data/models/market_price_model.dart';
import '../../providers/language_provider.dart';
import '../../providers/market_provider.dart';

class MarketPricesScreen extends StatelessWidget {
  const MarketPricesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final market = context.watch<MarketProvider>();
    final langProvider = context.watch<LanguageProvider>();
    final isBn = langProvider.isBangla;

    return Scaffold(
      appBar: AppBar(
        title: Text(langProvider.tr('marketScreenTitle')),
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 680),
          child: Column(
            children: [
              Container(
                padding: const EdgeInsets.all(14),
                color: Colors.white,
                child: Column(
                  children: [
                    Row(
                      children: [
                        const Icon(Icons.location_city, color: AppColors.primaryGreen, size: 18),
                        const SizedBox(width: 6),
                        Text(isBn ? 'বিভাগ:' : 'Division:', style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13)),
                        const SizedBox(width: 8),
                        Expanded(
                          child: DropdownButton<String>(
                            value: market.selectedDivision,
                            isExpanded: true,
                            underline: Container(height: 1, color: AppColors.primaryGreen),
                            items: market.divisions.map((d) {
                              return DropdownMenuItem(value: d, child: Text(d, style: const TextStyle(fontSize: 13)));
                            }).toList(),
                            onChanged: (val) {
                              if (val != null) market.setDivision(val);
                            },
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    TextField(
                      decoration: InputDecoration(
                        hintText: langProvider.tr('marketSearchHint'),
                        hintStyle: const TextStyle(fontSize: 12),
                        prefixIcon: const Icon(Icons.search, color: AppColors.primaryGreen, size: 20),
                        contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                        filled: true,
                        fillColor: AppColors.scaffoldBg,
                        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide.none),
                      ),
                      onChanged: (val) => market.setSearchQuery(val),
                    ),
                  ],
                ),
              ),
              Expanded(
                child: ListView.builder(
                  padding: const EdgeInsets.all(14),
                  itemCount: market.filteredPrices.length,
                  itemBuilder: (context, index) {
                    final p = market.filteredPrices[index];
                    return _buildPriceCard(p, isBn, langProvider);
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildPriceCard(CommodityPrice p, bool isBn, LanguageProvider langProvider) {
    return Card(
      margin: const EdgeInsets.only(bottom: 10),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(10),
              decoration: const BoxDecoration(
                color: AppColors.lightGreenBg,
                borderRadius: BorderRadius.all(Radius.circular(10)),
              ),
              child: const Icon(Icons.shopping_basket, color: AppColors.primaryGreen, size: 20),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        isBn ? p.nameBn : p.nameEn,
                        style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14, color: AppColors.darkText),
                      ),
                      _buildTrendBadge(p.trend, p.changePercentage, isBn),
                    ],
                  ),
                  Text('${isBn ? "ক্যাটাগরি" : "Category"}: ${AppTranslations.translateCategory(p.category, isBn)}', style: const TextStyle(fontSize: 10, color: AppColors.lightText)),
                  const SizedBox(height: 6),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        '${langProvider.tr('wholesalePerMaund')}${p.wholesalePrice.toInt()}${langProvider.tr('perMaund')}',
                        style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w600, color: AppColors.primaryGreen),
                      ),
                      Text(
                        '${isBn ? "খুচরা: ৳" : "Retail: ৳"}${p.retailPrice.toInt()}${langProvider.tr('retailPerKg')}',
                        style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: AppColors.darkText),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTrendBadge(PriceTrend trend, double percent, bool isBn) {
    Color color;
    IconData icon;
    String label;

    switch (trend) {
      case PriceTrend.up:
        color = Colors.redAccent;
        icon = Icons.trending_up;
        label = '+${percent.toStringAsFixed(1)}%';
        break;
      case PriceTrend.down:
        color = AppColors.primaryLight;
        icon = Icons.trending_down;
        label = '${percent.toStringAsFixed(1)}%';
        break;
      case PriceTrend.stable:
        color = Colors.grey;
        icon = Icons.trending_flat;
        label = isBn ? 'অপরিবর্তিত' : 'Stable';
        break;
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
      decoration: BoxDecoration(
        color: color.withAlpha(30),
        borderRadius: BorderRadius.circular(6),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 12, color: color),
          const SizedBox(width: 2),
          Text(label, style: TextStyle(color: color, fontSize: 9, fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }
}
