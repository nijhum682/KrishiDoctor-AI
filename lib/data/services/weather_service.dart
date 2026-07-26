class WeatherData {
  final String divisionBn;
  final String divisionEn;
  final int tempCelsius;
  final String conditionBn;
  final String conditionEn;
  final int humidityPercentage;
  final int rainProbability;
  final String sprayAdviceBn;
  final String sprayAdviceEn;
  final String icon;

  const WeatherData({
    required this.divisionBn,
    required this.divisionEn,
    required this.tempCelsius,
    required this.conditionBn,
    required this.conditionEn,
    required this.humidityPercentage,
    required this.rainProbability,
    required this.sprayAdviceBn,
    required this.sprayAdviceEn,
    required this.icon,
  });
}

class WeatherService {
  static final Map<String, WeatherData> divisionWeather = {
    'Dhaka': const WeatherData(
      divisionBn: 'ঢাকা',
      divisionEn: 'Dhaka',
      tempCelsius: 29,
      conditionBn: 'আংশিক মেঘলা',
      conditionEn: 'Partly Cloudy',
      humidityPercentage: 68,
      rainProbability: 20,
      sprayAdviceBn: 'আজ বিকেলে বালাইনাশক স্প্রে করার অনুকূল সময়।',
      sprayAdviceEn: 'Favorable condition for spraying pesticides in late afternoon.',
      icon: '⛅',
    ),
    'Rajshahi': const WeatherData(
      divisionBn: 'রাজশাহী',
      divisionEn: 'Rajshahi',
      tempCelsius: 32,
      conditionBn: 'রৌদ্রোজ্জ্বল ও শুষ্ক',
      conditionEn: 'Sunny & Dry',
      humidityPercentage: 55,
      rainProbability: 10,
      sprayAdviceBn: 'রোদ কমার পর বিকেলে সেচ ও স্প্রে করুন।',
      sprayAdviceEn: 'Irrigate and spray in the afternoon when temperature cools.',
      icon: '☀️',
    ),
    'Rangpur': const WeatherData(
      divisionBn: 'রংপুর',
      divisionEn: 'Rangpur',
      tempCelsius: 27,
      conditionBn: 'হালকা কুয়াশা ও মেঘ',
      conditionEn: 'Misty & Overcast',
      humidityPercentage: 82,
      rainProbability: 35,
      sprayAdviceBn: 'কুয়াশা কাটলে ছত্রাকনাশক স্প্রে করা উচিত।',
      sprayAdviceEn: 'Apply fungicide spray once the morning fog clears.',
      icon: '🌫️',
    ),
    'Mymensingh': const WeatherData(
      divisionBn: 'ময়মনসিংহ',
      divisionEn: 'Mymensingh',
      tempCelsius: 28,
      conditionBn: 'আংশিক মেঘলা',
      conditionEn: 'Partly Cloudy',
      humidityPercentage: 75,
      rainProbability: 25,
      sprayAdviceBn: 'বিকালে স্প্রে করার উপযুক্ত সময়।',
      sprayAdviceEn: 'Good window for pesticide application in the afternoon.',
      icon: '🌤️',
    ),
    'Chattogram': const WeatherData(
      divisionBn: 'চট্টগ্রাম',
      divisionEn: 'Chattogram',
      tempCelsius: 30,
      conditionBn: 'আর্দ্র ও উষ্ণ',
      conditionEn: 'Humid & Warm',
      humidityPercentage: 80,
      rainProbability: 40,
      sprayAdviceBn: 'বৃষ্টির সম্ভাবনা যাচাই করে বালাইনাশক দিন।',
      sprayAdviceEn: 'Check local sky before spraying; rain expected.',
      icon: '🌦️',
    ),
    'Khulna': const WeatherData(
      divisionBn: 'খুলনা',
      divisionEn: 'Khulna',
      tempCelsius: 31,
      conditionBn: 'পরিষ্কার আকাশ',
      conditionEn: 'Clear Sky',
      humidityPercentage: 65,
      rainProbability: 15,
      sprayAdviceBn: 'আজ কীটনাশক স্প্রে করার জন্য ভালো দিন।',
      sprayAdviceEn: 'Optimal weather today for foliar spray and fertilizer.',
      icon: '☀️',
    ),
    'Sylhet': const WeatherData(
      divisionBn: 'সিলেট',
      divisionEn: 'Sylhet',
      tempCelsius: 26,
      conditionBn: 'হালকা বৃষ্টিপাত',
      conditionEn: 'Light Rain',
      humidityPercentage: 88,
      rainProbability: 60,
      sprayAdviceBn: 'বৃষ্টির কারণে আজ কোনো প্রকার স্প্রে করবেন না।',
      sprayAdviceEn: 'Avoid chemical spraying today due to persistent rain.',
      icon: '🌧️',
    ),
    'Barishal': const WeatherData(
      divisionBn: 'বরিশাল',
      divisionEn: 'Barishal',
      tempCelsius: 29,
      conditionBn: 'মেঘলা আবহাওয়া',
      conditionEn: 'Cloudy Weather',
      humidityPercentage: 78,
      rainProbability: 30,
      sprayAdviceBn: 'আকাশ পরিষ্কার হলে বিকেলে স্প্রে করুন।',
      sprayAdviceEn: 'Spray in the late afternoon if overcast clears.',
      icon: '⛅',
    ),
  };

  WeatherData getWeatherForDivision(String divisionKey) {
    // Lookup by English or Bangla name
    for (final entry in divisionWeather.values) {
      if (entry.divisionBn == divisionKey || entry.divisionEn.toLowerCase() == divisionKey.toLowerCase()) {
        return entry;
      }
    }
    return divisionWeather['Dhaka']!;
  }
}
