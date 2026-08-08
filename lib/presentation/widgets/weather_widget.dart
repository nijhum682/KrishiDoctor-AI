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

    return Container(
      padding: const EdgeInsets.all(16),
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
                  const Icon(Icons.location_on, color: Colors.white70, size: 18),
                  const SizedBox(width: 4),
                  DropdownButton<String>(
                    value: _selectedKey,
                    dropdownColor: AppColors.primaryGreen,
                    underline: const SizedBox(),
                    icon: const Icon(Icons.arrow_drop_down, color: Colors.white),
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 16,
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
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Row(
                  children: [
                    Text(
                      weather.icon,
                      style: const TextStyle(fontSize: 18),
                    ),
                    const SizedBox(width: 6),
                    Text(
                      '${weather.tempCelsius}°C',
                      style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              _buildWeatherStat(Icons.water_drop, '${weather.humidityPercentage}%', langProvider.tr('humidity')),
              const SizedBox(width: 16),
              _buildWeatherStat(Icons.grain, '${weather.rainProbability}%', langProvider.tr('rainProb')),
              const SizedBox(width: 16),
              _buildWeatherStat(Icons.cloud, isBn ? weather.conditionBn : weather.conditionEn, langProvider.tr('condition')),
            ],
          ),
          const SizedBox(height: 12),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.15),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Row(
              children: [
                const Icon(Icons.info_outline, color: AppColors.gold, size: 18),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    isBn ? weather.sprayAdviceBn : weather.sprayAdviceEn,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 13,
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

  Widget _buildWeatherStat(IconData icon, String value, String label) {
    return Expanded(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, color: Colors.white70, size: 14),
              const SizedBox(width: 4),
              Text(
                label,
                style: const TextStyle(color: Colors.white70, fontSize: 11),
              ),
            ],
          ),
          const SizedBox(height: 2),
          Text(
            value,
            style: const TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
              fontSize: 13,
            ),
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }
}
