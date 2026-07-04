import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:krishi_doctor_ai/data/models/subscription_model.dart';
import 'package:krishi_doctor_ai/data/services/ai_diagnosis_service.dart';
import 'package:krishi_doctor_ai/data/services/bdapps_service.dart';
import 'package:krishi_doctor_ai/data/services/weather_service.dart';
import 'package:krishi_doctor_ai/data/services/market_price_service.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });

  group('KrishiDoctor AI Core Services & Models Tests', () {
    test('AI Diagnosis Service should identify crop disease correctly', () async {
      final aiService = AiDiagnosisService();
      final diagnosis = await aiService.analyzeCropImage(
        imagePath: null,
        selectedCropId: 'rice',
        targetDiseaseHint: 'diag_rice_blast',
      );

      expect(diagnosis.cropId, 'rice');
      expect(diagnosis.diseaseNameBn.contains('ব্লাস্ট'), isTrue);
      expect(diagnosis.confidence, greaterThanOrEqualTo(0.90));
      expect(diagnosis.chemicalPesticides.isNotEmpty, isTrue);
      expect(diagnosis.chemicalPesticides.first.dosage.isNotEmpty, isTrue);
    });

    test('bdapps Carrier Billing API OTP validation test', () async {
      final bdappsService = BdappsService();
      
      // Request OTP
      final otpRes = await bdappsService.requestSubscriptionOtp(
        msisdn: '01812345678',
        plan: SubscriptionPlan.daily,
      );
      expect(otpRes['success'], isTrue);
      expect(otpRes['mockOtp'], '1234');

      // Verify OTP
      final verifyRes = await bdappsService.verifyOtpAndSubscribe(
        referenceId: otpRes['referenceId'],
        otp: '1234',
        msisdn: '01812345678',
        plan: SubscriptionPlan.daily,
      );
      expect(verifyRes['success'], isTrue);
      final sub = verifyRes['subscription'] as SubscriptionModel;
      expect(sub.isSubscribed, isTrue);
      expect(sub.isPremium, isTrue);

      // Unsubscribe compliance flow
      final unsubRes = await bdappsService.unsubscribeUser();
      expect(unsubRes['success'], isTrue);
      final unsubModel = unsubRes['subscription'] as SubscriptionModel;
      expect(unsubModel.isSubscribed, isFalse);
      expect(unsubModel.isPremium, isFalse);
    });

    test('Weather Service provides localized spray advisory', () {
      final weatherService = WeatherService();
      final dhakaWeather = weatherService.getWeatherForDivision('ঢাকা');
      
      expect(dhakaWeather.division, 'ঢাকা');
      expect(dhakaWeather.tempCelsius, greaterThan(0));
      expect(dhakaWeather.sprayAdviceBn.isNotEmpty, isTrue);
    });

    test('Market Price Service returns commodity list with prices', () {
      final prices = MarketPriceService.getSampleMarketPrices('রাজশাহী');
      expect(prices.isNotEmpty, isTrue);
      expect(prices.any((p) => p.nameBn.contains('ধান') || p.nameBn.contains('আলু')), isTrue);
    });
  });
}
