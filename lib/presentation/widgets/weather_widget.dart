import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/constants/app_colors.dart';
import '../../data/services/weather_service.dart';
import '../providers/language_provider.dart';

class WeatherWidget extends StatefulWidget {
  final ValueChanged<String>? onDivisionChanged;

  const WeatherWidget({super.key, this.onDivisionChanged});

  @override
  State<WeatherWidget> createState() => _WeatherWidgetState();
}

class _WeatherWidgetState extends State<WeatherWidget> {
  final WeatherService _weatherService = WeatherService();
  String _selectedKey = 'Dhaka';

  final List<Map<String, String>> _divisions = const [
    {'key': 'Dhaka', 'bn': 'ঢাকা', 'en': 'Dhaka'},
    {'key': 'Rajshahi', 'bn': 'রাজশাহী', 'en': 'Rajshahi'},
    {'key': 'Rangpur', 'bn': 'রংপুর', 'en': 'Rangpur'},
    {'key': 'Mymensingh', 'bn': 'ময়মনসিংহ', 'en': 'Mymensingh'},
    {'key': 'Chattogram', 'bn': 'চট্টগ্রাম', 'en': 'Chattogram'},
    {'key': 'Khulna', 'bn': 'খুলনা', 'en': 'Khulna'},
    {'key': 'Sylhet', 'bn': 'সিলেট', 'en': 'Sylhet'},
    {'key': 'Barishal', 'bn': 'বরিশাল', 'en': 'Barishal'},
  ];

  @override
  Widget build(BuildContext context) {
    final langProvider = context.watch<LanguageProvider>();
    final isBn = langProvider.isBangla;
    final weather = _weatherService.getWeatherForDivision(_selectedKey);

    final isWide = MediaQuery.of(context).size.width >= 750;

    return Container(
      padding: EdgeInsets.all(isWide ? 22 : 16),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [
            AppColors.primaryGreen,
            AppColors.primaryLight,
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(20),
        boxShadow: const [
          BoxShadow(
            color: Color(0x221B5E20),
            blurRadius: 10,
            offset: Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  Icon(Icons.location_on, color: Colors.white70, size: isWide ? 22 : 18),
                  const SizedBox(width: 6),
                  DropdownButton<String>(
                    value: _selectedKey,
                    dropdownColor: AppColors.primaryGreen,
                    underline: const SizedBox(),
                    icon: const Icon(Icons.arrow_drop_down, color: Colors.white),
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: isWide ? 20 : 17,
                      fontWeight: FontWeight.bold,
                    ),
                    items: _divisions.map((d) {
                      final label = isBn ? d['bn']! : d['en']!;
                      return DropdownMenuItem<String>(
                        value: d['key'],
                        child: Text(label),
                      );
                    }).toList(),
                    onChanged: (val) {
                      if (val != null) {
                        setState(() => _selectedKey = val);
                        widget.onDivisionChanged?.call(val);
                      }
                    },
                  ),
                ],
              ),
              Container(
                padding: EdgeInsets.symmetric(horizontal: isWide ? 12 : 8, vertical: isWide ? 6 : 4),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Row(
                  children: [
                    Text(
                      weather.icon,
                      style: TextStyle(fontSize: isWide ? 22 : 18),
                    ),
                    const SizedBox(width: 6),
                    Text(
                      '${weather.tempCelsius}°C',
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: isWide ? 20 : 17,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          Row(
            children: [
              _buildWeatherStat(Icons.water_drop, '${weather.humidityPercentage}%', langProvider.tr('humidity'), isWide),
              const SizedBox(width: 16),
              _buildWeatherStat(Icons.grain, '${weather.rainProbability}%', langProvider.tr('rainProb'), isWide),
              const SizedBox(width: 16),
              _buildWeatherStat(Icons.cloud, isBn ? weather.conditionBn : weather.conditionEn, langProvider.tr('condition'), isWide),
            ],
          ),
          const SizedBox(height: 14),
          Container(
            padding: EdgeInsets.symmetric(horizontal: isWide ? 16 : 12, vertical: isWide ? 11 : 8),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.15),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Row(
              children: [
                Icon(Icons.info_outline, color: AppColors.gold, size: isWide ? 22 : 18),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    isBn ? weather.sprayAdviceBn : weather.sprayAdviceEn,
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: isWide ? 16 : 13.5,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildWeatherStat(IconData icon, String value, String label, bool isWide) {
    return Expanded(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, color: Colors.white70, size: isWide ? 18 : 14),
              const SizedBox(width: 5),
              Text(
                label,
                style: TextStyle(color: Colors.white70, fontSize: isWide ? 14 : 11.5),
              ),
            ],
          ),
          const SizedBox(height: 3),
          Text(
            value,
            style: TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
              fontSize: isWide ? 17 : 14,
            ),
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }
}
