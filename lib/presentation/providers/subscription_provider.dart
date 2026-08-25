import 'package:flutter/material.dart';
import '../../data/models/subscription_model.dart';
import '../../data/services/bdapps_service.dart';
import '../../data/services/storage_service.dart';

class SubscriptionProvider with ChangeNotifier {
  final BdappsService _bdappsService;
  final StorageService _storageService;

  SubscriptionModel _subscription = const SubscriptionModel();
  bool _isLoading = false;
  String? _errorMessage;
  String? _lastRefId;

  SubscriptionProvider({
    BdappsService? bdappsService,
    StorageService? storageService,
  })  : _bdappsService = bdappsService ?? BdappsService(),
        _storageService = storageService ?? StorageService() {
    loadSubscription();
  }

  SubscriptionModel get subscription => _subscription;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;
  bool get isPremium => _subscription.isPremium;
  int get remainingFreeScans => _subscription.scansRemainingFree;

  Future<void> loadSubscription() async {
    _subscription = await _storageService.getSubscription();
    notifyListeners();
  }

  Future<bool> requestOtp({
    required String phoneNumber,
    required SubscriptionPlan plan,
  }) async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      final res = await _bdappsService.requestSubscriptionOtp(
        msisdn: phoneNumber,
        plan: plan,
      );

      _isLoading = false;
      if (res['success'] == true) {
        _lastRefId = res['referenceId'];
        notifyListeners();
        return true;
      } else {
        _errorMessage = res['message'];
        notifyListeners();
        return false;
      }
    } catch (e) {
      _isLoading = false;
      _errorMessage = 'সার্ভারে সংযোগ করা সম্ভব হয়নি। আবার চেষ্টা করুন।';
      notifyListeners();
      return false;
    }
  }

  Future<bool> verifyOtpAndSubscribe({
    required String otp,
    required String phoneNumber,
    required SubscriptionPlan plan,
  }) async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      final res = await _bdappsService.verifyOtpAndSubscribe(
        referenceId: _lastRefId ?? 'REF_MANUAL',
        otp: otp,
        msisdn: phoneNumber,
        plan: plan,
      );

      _isLoading = false;
      if (res['success'] == true) {
        _subscription = res['subscription'] as SubscriptionModel;
        notifyListeners();
        return true;
      } else {
        _errorMessage = res['message'];
        notifyListeners();
        return false;
      }
    } catch (e) {
      _isLoading = false;
      _errorMessage = 'ওটিপি যাচাইকরণে ত্রুটি হয়েছে।';
      notifyListeners();
      return false;
    }
  }

  /// Mandatory 1-Click Unsubscribe flow complying with bdapps guidelines
  Future<bool> unsubscribe() async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      final res = await _bdappsService.unsubscribeUser();
      _isLoading = false;
      if (res['success'] == true) {
        _subscription = res['subscription'] as SubscriptionModel;
        notifyListeners();
        return true;
      } else {
        _errorMessage = res['message'];
        notifyListeners();
        return false;
      }
    } catch (e) {
      _isLoading = false;
      _errorMessage = 'আনসাবস্ক্রাইব প্রক্রিয়ায় ত্রুটি হয়েছে।';
      notifyListeners();
      return false;
    }
  }

  Future<bool> consumeScanAllowance() async {
    if (isPremium) return true;
    if (_subscription.scansRemainingFree > 0) {
      _subscription = await _bdappsService.useScan(_subscription);
      notifyListeners();
      return true;
    }
    return false;
  }
}
