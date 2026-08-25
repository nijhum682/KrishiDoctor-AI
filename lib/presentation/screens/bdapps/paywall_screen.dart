import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../core/constants/app_colors.dart';
import '../../../data/models/subscription_model.dart';
import '../../providers/language_provider.dart';
import '../../providers/subscription_provider.dart';
import 'subscription_manager_screen.dart';

class PaywallScreen extends StatefulWidget {
  const PaywallScreen({super.key});

  @override
  State<PaywallScreen> createState() => _PaywallScreenState();
}

class _PaywallScreenState extends State<PaywallScreen> {
  SubscriptionPlan _selectedPlan = SubscriptionPlan.daily;
  final TextEditingController _phoneController = TextEditingController();
  final TextEditingController _otpController = TextEditingController();
  bool _otpSent = false;

  @override
  void dispose() {
    _phoneController.dispose();
    _otpController.dispose();
    super.dispose();
  }

  void _handleRequestOtp() async {
    final subProvider = context.read<SubscriptionProvider>();
    final langProvider = context.read<LanguageProvider>();
    final isBn = langProvider.isBangla;
    final phone = _phoneController.text.trim();

    if (phone.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(isBn ? 'অনুগ্রহ করে মোবাইল নম্বর লিখুন' : 'Please enter mobile number')),
      );
      return;
    }

    final success = await subProvider.requestOtp(
      phoneNumber: phone,
      plan: _selectedPlan,
    );

    if (!mounted) return;

    if (success) {
      setState(() => _otpSent = true);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          backgroundColor: AppColors.primaryGreen,
          content: Text(isBn ? '৪ ডিজিটের ওটিপি পাঠানো হয়েছে (টেস্ট কোড: 1234)' : '4-digit OTP sent (Test Code: 1234)'),
        ),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          backgroundColor: Colors.redAccent,
          content: Text(subProvider.errorMessage ?? (isBn ? 'ওটিপি পাঠাতে ত্রুটি হয়েছে' : 'Error sending OTP')),
        ),
      );
    }
  }

  void _handleVerifyOtp() async {
    final subProvider = context.read<SubscriptionProvider>();
    final langProvider = context.read<LanguageProvider>();
    final isBn = langProvider.isBangla;
    final otp = _otpController.text.trim();

    final success = await subProvider.verifyOtpAndSubscribe(
      otp: otp,
      phoneNumber: _phoneController.text.trim(),
      plan: _selectedPlan,
    );

    if (!mounted) return;

    if (success) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          backgroundColor: AppColors.primaryGreen,
          content: Text(isBn ? 'অভিনন্দন! আপনার প্রিমিয়াম সাবস্ক্রিপশন সফল হয়েছে।' : 'Congratulations! Premium subscription activated.'),
        ),
      );
      Navigator.pop(context);
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          backgroundColor: Colors.redAccent,
          content: Text(subProvider.errorMessage ?? (isBn ? 'ওটিপি যাচাইকরণে ত্রুটি' : 'OTP verification failed')),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final subProvider = context.watch<SubscriptionProvider>();
    final langProvider = context.watch<LanguageProvider>();
    final isBn = langProvider.isBangla;

    if (subProvider.isPremium) {
      return const SubscriptionManagerScreen();
    }

    return Scaffold(
      appBar: AppBar(
        title: Text(langProvider.tr('paywallTitle')),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Hero Banner
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [AppColors.primaryGreen, AppColors.primaryLight],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Column(
                children: [
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: const BoxDecoration(
                      color: AppColors.gold,
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(Icons.workspace_premium, size: 36, color: Colors.white),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    isBn ? 'কৃষি ডাক্তার এআই প্রিমিয়াম' : 'KrishiDoctor AI Premium',
                    style: const TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    isBn
                        ? 'আপনার স্মার্ট ফসলের সার্বক্ষণিক এআই যত্ন নিন bdapps মোবাইল ব্যালেন্স দিয়ে'
                        : 'Unlock 24/7 AI crop care using bdapps Direct Carrier Billing',
                    textAlign: TextAlign.center,
                    style: const TextStyle(fontSize: 13, color: Colors.white70),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),

            // Benefits Checklist
            Text(
              isBn ? 'প্রিমিয়াম সুবিধাসমূহ:' : 'Premium Benefits:',
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: AppColors.darkText),
            ),
            const SizedBox(height: 10),
            _benefitRow(Icons.all_inclusive, isBn ? 'সীমাহীন এআই পাতা ও রোগ নির্ণয় স্ক্যান' : 'Unlimited AI leaf disease diagnosis scans'),
            _benefitRow(Icons.support_agent, isBn ? '২৪/৭ "কৃষি বন্ধু" এআই ভয়েস ও চ্যাট সহকারী' : '24/7 Krishi Bondhu AI voice & chat specialist'),
            _benefitRow(Icons.sms, isBn ? 'প্রতিদিনের আবহাওয়া ও রোগ সতর্কবার্তা সরাসরি মোবাইলে' : 'Daily SMS weather & pest warnings to mobile'),
            _benefitRow(Icons.picture_as_pdf, isBn ? 'অনুমোদিত বালাইনাশক ও প্রেসক্রিপশন ডাউনলোড' : 'Save and download chemical prescriptions'),
            const SizedBox(height: 20),

            // Plan Selector
            Text(
              isBn ? 'প্যাকেজ বেছে নিন:' : 'Select Plan:',
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: AppColors.darkText),
            ),
            const SizedBox(height: 10),
            Row(
              children: [
                Expanded(
                  child: _planCard(
                    title: langProvider.tr('dailyPlan'),
                    price: langProvider.tr('dailyPrice'),
                    duration: isBn ? '১ দিন' : '1 Day',
                    plan: SubscriptionPlan.daily,
                    isPopular: false,
                    isBn: isBn,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _planCard(
                    title: langProvider.tr('weeklyPlan'),
                    price: langProvider.tr('weeklyPrice'),
                    duration: isBn ? '৭ দিন' : '7 Days',
                    plan: SubscriptionPlan.weekly,
                    isPopular: true,
                    isBn: isBn,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),

            // Phone Input or OTP Input
            if (!_otpSent) ...[
              TextField(
                controller: _phoneController,
                keyboardType: TextInputType.phone,
                decoration: InputDecoration(
                  labelText: isBn ? 'মোবাইল নম্বর (রবি / এয়ারটেল / জিপি / বাংলালিংক)' : 'Mobile Number (Robi / Airtel / GP / BL)',
                  hintText: '018XXXXXXXX',
                  prefixIcon: const Icon(Icons.phone_android, color: AppColors.primaryGreen),
                ),
              ),
              const SizedBox(height: 16),
              ElevatedButton(
                onPressed: subProvider.isLoading ? null : _handleRequestOtp,
                child: subProvider.isLoading
                    ? const SizedBox(
                        height: 20,
                        width: 20,
                        child: CircularProgressIndicator(color: Colors.white, strokeWidth: 2),
                      )
                    : Text(isBn ? 'ওটিপি পাঠান (Send OTP)' : 'Send OTP'),
              ),
            ] else ...[
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: AppColors.lightGreenBg,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: AppColors.accentGreen),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Text(
                      isBn
                          ? '${_phoneController.text}-এ প্রেরিত ৪ ডিজিটের কোডটি লিখুন:'
                          : 'Enter 4-digit code sent to ${_phoneController.text}:',
                      style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13),
                    ),
                    const SizedBox(height: 10),
                    TextField(
                      controller: _otpController,
                      keyboardType: TextInputType.number,
                      textAlign: TextAlign.center,
                      maxLength: 4,
                      style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold, letterSpacing: 8),
                      decoration: const InputDecoration(
                        hintText: '1234',
                        counterText: '',
                      ),
                    ),
                    const SizedBox(height: 12),
                    ElevatedButton(
                      onPressed: subProvider.isLoading ? null : _handleVerifyOtp,
                      child: subProvider.isLoading
                          ? const SizedBox(
                              height: 20,
                              width: 20,
                              child: CircularProgressIndicator(color: Colors.white, strokeWidth: 2),
                            )
                          : Text(isBn ? 'যাচাই ও সাবস্ক্রাইব সম্পন্ন করুন' : 'Verify & Subscribe'),
                    ),
                  ],
                ),
              ),
            ],
            const SizedBox(height: 20),

            // Compliance & Direct Carrier Billing note
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.grey.shade100,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.grey.shade300),
              ),
              child: Column(
                children: [
                  Row(
                    children: [
                      const Icon(Icons.verified_user, size: 18, color: AppColors.primaryGreen),
                      const SizedBox(width: 8),
                      Text(
                        isBn ? 'bdapps প্ল্যাটফর্ম সিকিউরিটি' : 'bdapps Platform Security',
                        style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 12),
                      ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Text(
                    isBn
                        ? 'সাবস্ক্রিপশন ফি আপনার মোবাইল ব্যালেন্স থেকে কর্তন করা হবে। যেকোনো সময় অ্যাপ থেকে অথবা 21213 এ STOP KD পাঠিয়ে আনসাবস্ক্রাইব করা যাবে।'
                        : 'Subscription fee will be deducted from mobile balance (DCB). You can unsubscribe anytime in 1 click or SMS STOP KD to 21213.',
                    style: const TextStyle(fontSize: 11, color: AppColors.mediumText),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _benefitRow(IconData icon, String text) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        children: [
          Icon(icon, color: AppColors.primaryLight, size: 20),
          const SizedBox(width: 10),
          Expanded(
            child: Text(text, style: const TextStyle(fontSize: 13, color: AppColors.darkText)),
          ),
        ],
      ),
    );
  }

  Widget _planCard({
    required String title,
    required String price,
    required String duration,
    required SubscriptionPlan plan,
    required bool isPopular,
    required bool isBn,
  }) {
    final isSelected = _selectedPlan == plan;

    return InkWell(
      onTap: () => setState(() => _selectedPlan = plan),
      borderRadius: BorderRadius.circular(16),
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: isSelected ? AppColors.lightGreenBg : Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: isSelected ? AppColors.primaryGreen : AppColors.dividerColor,
            width: isSelected ? 2 : 1,
          ),
        ),
        child: Column(
          children: [
            if (isPopular)
              Container(
                margin: const EdgeInsets.only(bottom: 6),
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                decoration: BoxDecoration(
                  color: AppColors.gold,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Text(
                  isBn ? 'জনপ্রিয়' : 'Popular',
                  style: const TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.bold),
                ),
              ),
            Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
            const SizedBox(height: 6),
            Text(
              price,
              style: const TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.bold,
                color: AppColors.primaryGreen,
              ),
            ),
            Text('${isBn ? "মেয়াদ:" : "Duration:"} $duration', style: const TextStyle(fontSize: 11, color: AppColors.mediumText)),
          ],
        ),
      ),
    );
  }
}
