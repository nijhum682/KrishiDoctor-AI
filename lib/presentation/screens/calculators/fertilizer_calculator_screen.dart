import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../core/constants/app_colors.dart';
import '../../providers/language_provider.dart';

class FertilizerCalculatorScreen extends StatefulWidget {
  const FertilizerCalculatorScreen({super.key});

  @override
  State<FertilizerCalculatorScreen> createState() => _FertilizerCalculatorScreenState();
}

class _FertilizerCalculatorScreenState extends State<FertilizerCalculatorScreen> {
  final TextEditingController _landAreaController = TextEditingController(text: '1');
  String _selectedCropKey = 'rice_boro';
  String _selectedUnitKey = 'bigha';

  final List<Map<String, String>> _crops = const [
    {'key': 'rice_boro', 'bn': 'বোরো ধান (HYV Rice)', 'en': 'Boro Rice (HYV)'},
    {'key': 'rice_amun', 'bn': 'রোপা আমন ধান', 'en': 'Transplanted Aman Rice'},
    {'key': 'potato', 'bn': 'উন্নত জাতের আলু (Potato)', 'en': 'HYV Potato'},
    {'key': 'jute', 'bn': 'তোষা পাট (Tossha Jute)', 'en': 'Tossha Jute'},
    {'key': 'tomato', 'bn': 'উফশী টমেটো (Tomato)', 'en': 'HYV Tomato'},
    {'key': 'mustard', 'bn': 'সরিষা (Mustard)', 'en': 'Mustard'},
    {'key': 'maize', 'bn': 'ভুট্টা (Hybrid Maize)', 'en': 'Hybrid Maize'},
    {'key': 'eggplant', 'bn': 'বেগুন (Brinjal)', 'en': 'Brinjal / Eggplant'},
  ];

  final List<Map<String, String>> _units = const [
    {'key': 'bigha', 'bn': 'বিঘা (৩৩ শতক)', 'en': 'Bigha (33 Decimals)'},
    {'key': 'decimal', 'bn': 'শতক / ডেসিমেল', 'en': 'Decimal / Shatak'},
    {'key': 'katha', 'bn': 'কাঠা (১.৬৫ শতক)', 'en': 'Katha (1.65 Decimals)'},
    {'key': 'acre', 'bn': 'একর (১০০ শতক)', 'en': 'Acre (100 Decimals)'},
  ];

  double _getDecimalArea() {
    final area = double.tryParse(_landAreaController.text.trim()) ?? 0.0;
    switch (_selectedUnitKey) {
      case 'bigha':
        return area * 33.0;
      case 'katha':
        return area * 1.65;
      case 'acre':
        return area * 100.0;
      case 'decimal':
      default:
        return area;
    }
  }

  Map<String, double> _calculateFertilizers(bool isBn) {
    final decimals = _getDecimalArea();

    double ureaRate = 35.0;
    double tspRate = 18.0;
    double mopRate = 20.0;
    double gypsumRate = 10.0;
    double zincRate = 1.5;
    double boronRate = 1.0;

    if (_selectedCropKey == 'potato') {
      ureaRate = 45.0;
      tspRate = 30.0;
      mopRate = 35.0;
      gypsumRate = 15.0;
      zincRate = 2.0;
      boronRate = 1.5;
    } else if (_selectedCropKey == 'jute') {
      ureaRate = 30.0;
      tspRate = 12.0;
      mopRate = 15.0;
      gypsumRate = 8.0;
      zincRate = 1.0;
      boronRate = 0.5;
    } else if (_selectedCropKey == 'tomato') {
      ureaRate = 40.0;
      tspRate = 25.0;
      mopRate = 28.0;
      gypsumRate = 12.0;
      zincRate = 1.5;
      boronRate = 1.2;
    } else if (_selectedCropKey == 'mustard') {
      ureaRate = 28.0;
      tspRate = 20.0;
      mopRate = 15.0;
      gypsumRate = 18.0;
      zincRate = 1.5;
      boronRate = 1.5;
    } else if (_selectedCropKey == 'maize') {
      ureaRate = 60.0;
      tspRate = 32.0;
      mopRate = 30.0;
      gypsumRate = 20.0;
      zincRate = 2.5;
      boronRate = 1.0;
    }

    final ratio = decimals / 33.0;

    if (isBn) {
      return {
        'ইউরিয়া (Urea)': double.parse((ureaRate * ratio).toStringAsFixed(1)),
        'টিএসপি / ডিএপি (TSP)': double.parse((tspRate * ratio).toStringAsFixed(1)),
        'এমওপি / পটাশ (MoP)': double.parse((mopRate * ratio).toStringAsFixed(1)),
        'জিপসাম (Gypsum)': double.parse((gypsumRate * ratio).toStringAsFixed(1)),
        'দস্তা / জিংক (Zinc)': double.parse((zincRate * ratio).toStringAsFixed(2)),
        'বোরন / বোরিক এসিড': double.parse((boronRate * ratio).toStringAsFixed(2)),
      };
    } else {
      return {
        'Urea': double.parse((ureaRate * ratio).toStringAsFixed(1)),
        'TSP / DAP': double.parse((tspRate * ratio).toStringAsFixed(1)),
        'MoP (Potash)': double.parse((mopRate * ratio).toStringAsFixed(1)),
        'Gypsum': double.parse((gypsumRate * ratio).toStringAsFixed(1)),
        'Zinc Sulphate': double.parse((zincRate * ratio).toStringAsFixed(2)),
        'Boron / Boric Acid': double.parse((boronRate * ratio).toStringAsFixed(2)),
      };
    }
  }

  @override
  Widget build(BuildContext context) {
    final langProvider = context.watch<LanguageProvider>();
    final isBn = langProvider.isBangla;
    final results = _calculateFertilizers(isBn);

    return Scaffold(
      appBar: AppBar(
        title: Text(langProvider.tr('calcScreenTitle')),
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 680),
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          isBn ? 'ফসল ও জমির পরিমাণ নির্বাচন করুন' : 'Select Crop & Land Dimensions',
                          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15, color: AppColors.primaryGreen),
                        ),
                        const SizedBox(height: 12),
                        DropdownButtonFormField<String>(
                          value: _selectedCropKey,
                          decoration: InputDecoration(
                            labelText: langProvider.tr('calcCropSelect'),
                            prefixIcon: const Icon(Icons.eco, color: AppColors.primaryGreen),
                          ),
                          items: _crops.map((c) {
                            return DropdownMenuItem(
                              value: c['key'],
                              child: Text(isBn ? c['bn']! : c['en']!, style: const TextStyle(fontSize: 13)),
                            );
                          }).toList(),
                          onChanged: (val) {
                            if (val != null) setState(() => _selectedCropKey = val);
                          },
                        ),
                        const SizedBox(height: 12),
                        Row(
                          children: [
                            Expanded(
                              flex: 3,
                              child: TextField(
                                controller: _landAreaController,
                                keyboardType: const TextInputType.numberWithOptions(decimal: true),
                                decoration: InputDecoration(
                                  labelText: langProvider.tr('calcLandAmount'),
                                  prefixIcon: const Icon(Icons.crop_landscape, color: AppColors.primaryGreen),
                                ),
                                onChanged: (_) => setState(() {}),
                              ),
                            ),
                            const SizedBox(width: 10),
                            Expanded(
                              flex: 4,
                              child: DropdownButtonFormField<String>(
                                value: _selectedUnitKey,
                                decoration: InputDecoration(labelText: langProvider.tr('calcLandUnit')),
                                items: _units.map((u) {
                                  return DropdownMenuItem(
                                    value: u['key'],
                                    child: Text(isBn ? u['bn']! : u['en']!, style: const TextStyle(fontSize: 12)),
                                  );
                                }).toList(),
                                onChanged: (val) {
                                  if (val != null) setState(() => _selectedUnitKey = val);
                                },
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 16),

                Card(
                  color: AppColors.lightGreenBg,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                    side: const BorderSide(color: AppColors.accentGreen),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              langProvider.tr('calcResultHeader'),
                              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14, color: AppColors.primaryGreen),
                            ),
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                              decoration: BoxDecoration(
                                color: AppColors.primaryGreen,
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: Text(
                                isBn
                                    ? 'মোট: ${_getDecimalArea().toStringAsFixed(1)} শতক'
                                    : 'Total: ${_getDecimalArea().toStringAsFixed(1)} Dec',
                                style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 11),
                              ),
                            ),
                          ],
                        ),
                        const Divider(height: 20),
                        ...results.entries.map((e) => _fertilizerRow(e.key, '${e.value} ${isBn ? "কেজি" : "kg"}')),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 16),

                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            const Icon(Icons.calendar_month, color: AppColors.primaryGreen, size: 20),
                            const SizedBox(width: 8),
                            Text(
                              langProvider.tr('calcSplitsHeader'),
                              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14, color: AppColors.darkText),
                            ),
                          ],
                        ),
                        const SizedBox(height: 10),
                        _scheduleStep(
                          isBn ? '১. জমি তৈরির শেষ চাষে (Base Application):' : '1. Basal Land Preparation:',
                          isBn
                              ? 'সমস্ত টিএসপি, জিপসাম, দস্তা ও বোরন এবং মোট পটাশের অর্ধেক সার প্রয়োগ করুন।'
                              : 'Apply 100% TSP, Gypsum, Zinc, Boron, and 50% MoP at final ploughing.',
                        ),
                        _scheduleStep(
                          isBn ? '২. প্রথম উপরিপ্রয়োগ (First Top Dressing):' : '2. First Top Dressing:',
                          isBn
                              ? 'চারা রোপণের ১৫-২০ দিন পর ১/৩ অংশ ইউরিয়া সার হালকা ভেজা জমিতে ছিটিয়ে দিন।'
                              : 'Broadcast 1/3 Urea 15-20 days after transplanting in moist soil.',
                        ),
                        _scheduleStep(
                          isBn ? '৩. দ্বিতীয় উপরিপ্রয়োগ (Second Top Dressing):' : '3. Second Top Dressing:',
                          isBn
                              ? 'চারা রোপণের ৩৫-৪০ দিন পর বাকি ইউরিয়া এবং অবশিষ্ট পটাশ সার প্রয়োগ করুন।'
                              : 'Apply remaining Urea and remaining Potash at panicle initiation (35-40 DAT).',
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _fertilizerRow(String name, String amount) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 5),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              const Icon(Icons.check_box, color: AppColors.accentGreen, size: 16),
              const SizedBox(width: 8),
              Text(name, style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 13)),
            ],
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: AppColors.dividerColor),
            ),
            child: Text(
              amount,
              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13, color: AppColors.primaryGreen),
            ),
          ),
        ],
      ),
    );
  }

  Widget _scheduleStep(String title, String desc) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 12, color: AppColors.primaryGreen)),
          const SizedBox(height: 2),
          Text(desc, style: const TextStyle(fontSize: 11, height: 1.3, color: AppColors.darkText)),
        ],
      ),
    );
  }
}
