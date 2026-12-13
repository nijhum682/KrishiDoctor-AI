import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../core/constants/app_colors.dart';
import '../../../data/models/user_profile_model.dart';
import '../../providers/auth_provider.dart';
import '../../providers/language_provider.dart';
import '../../widgets/app_background.dart';
import '../../widgets/language_selector_button.dart';

class SignUpScreen extends StatefulWidget {
  const SignUpScreen({super.key});

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameCtrl = TextEditingController();
  final _phoneCtrl = TextEditingController();
  final _passwordCtrl = TextEditingController();
  String _selectedDistrict = 'Dhaka';
  String _selectedCrop = 'Rice';
  bool _obscurePassword = true;
  bool _isLoading = false;

  static const List<Map<String, String>> _districts = [
    {'key': 'Dhaka', 'bn': 'ঢাকা', 'en': 'Dhaka'},
    {'key': 'Rajshahi', 'bn': 'রাজশাহী', 'en': 'Rajshahi'},
    {'key': 'Rangpur', 'bn': 'রংপুর', 'en': 'Rangpur'},
    {'key': 'Mymensingh', 'bn': 'ময়মনসিংহ', 'en': 'Mymensingh'},
    {'key': 'Chattogram', 'bn': 'চট্টগ্রাম', 'en': 'Chattogram'},
    {'key': 'Khulna', 'bn': 'খুলনা', 'en': 'Khulna'},
    {'key': 'Sylhet', 'bn': 'সিলেট', 'en': 'Sylhet'},
    {'key': 'Barishal', 'bn': 'বরিশাল', 'en': 'Barishal'},
  ];

  static const List<Map<String, String>> _crops = [
    {'key': 'Rice', 'bn': 'ধান', 'en': 'Rice (Paddy)'},
    {'key': 'Potato', 'bn': 'আলু', 'en': 'Potato'},
    {'key': 'Vegetables', 'bn': 'সবজি', 'en': 'Vegetables'},
    {'key': 'Fruits', 'bn': 'ফলমূল', 'en': 'Fruits'},
    {'key': 'Jute', 'bn': 'পাট', 'en': 'Jute'},
    {'key': 'Other', 'bn': 'অন্যান্য', 'en': 'Other'},
  ];

  @override
  void dispose() {
    _nameCtrl.dispose();
    _phoneCtrl.dispose();
    _passwordCtrl.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _isLoading = true);

    final auth = context.read<AuthProvider>();
    final isBn = context.read<LanguageProvider>().isBangla;

    final err = await auth.signUp(
      UserProfile(
        fullName: _nameCtrl.text.trim(),
        phone: _phoneCtrl.text.trim(),
        district: _selectedDistrict,
        primaryCrop: _selectedCrop,
        password: _passwordCtrl.text,
      ),
    );

    if (!mounted) return;
    setState(() => _isLoading = false);

    if (err == 'DUPLICATE_PHONE') {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          backgroundColor: Colors.orange,
          content: Text(
            isBn
                ? 'এই নম্বরে আগেই অ্যাকাউন্ট তৈরি করা আছে। অনুগ্রহ করে সাইন ইন করুন।'
                : 'An account with this phone number already exists. Please Sign In.',
          ),
        ),
      );
      return;
    }

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        backgroundColor: AppColors.primaryGreen,
        content: Text(
          isBn
              ? 'সাইন আপ সফল হয়েছে! এখন আপনার নম্বর ও পাসওয়ার্ড দিয়ে সাইন ইন করুন।'
              : 'Sign Up successful! Please Sign In with your phone & password.',
        ),
      ),
    );
    Navigator.pop(context, _phoneCtrl.text.trim());
  }

  @override
  Widget build(BuildContext context) {
    final isBn = context.watch<LanguageProvider>().isBangla;

    return Scaffold(
      appBar: AppBar(
        title: Text(isBn ? 'নতুন অ্যাকাউন্ট (সাইন আপ)' : 'Create Account (Sign Up)'),
        actions: const [
          Padding(
            padding: EdgeInsets.only(right: 12),
            child: LanguageSelectorButton(),
          ),
        ],
      ),
      body: AppBackground(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(20),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 480),
              child: Card(
                elevation: 4,
                color: Colors.white.withOpacity(0.96),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(24),
                  child: Form(
                    key: _formKey,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Text(
                          isBn ? 'কৃষি ডাক্তার সাইন আপ' : 'Krishi Doctor Sign Up',
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                            color: AppColors.primaryGreen,
                          ),
                        ),
                        const SizedBox(height: 6),
                        Text(
                          isBn
                              ? 'আপনার তথ্য দিয়ে নিবন্ধন করুন'
                              : 'Register your farmer profile details',
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                            fontSize: 13.5,
                            color: AppColors.mediumText,
                          ),
                        ),
                        const SizedBox(height: 20),
                        TextFormField(
                          controller: _nameCtrl,
                          decoration: InputDecoration(
                            labelText: isBn ? 'পূর্ণ নাম' : 'Full Name',
                            prefixIcon: const Icon(Icons.person_outline),
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                          validator: (v) => (v == null || v.trim().isEmpty)
                              ? (isBn ? 'নাম লিখুন' : 'Enter your full name')
                              : null,
                        ),
                        const SizedBox(height: 14),
                        TextFormField(
                          controller: _phoneCtrl,
                          keyboardType: TextInputType.phone,
                          decoration: InputDecoration(
                            labelText: isBn ? 'মোবাইল নম্বর' : 'Phone Number',
                            hintText: '01XXXXXXXXX',
                            prefixIcon: const Icon(Icons.phone_android),
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                          validator: (v) => (v == null || v.trim().length < 6)
                              ? (isBn ? 'সঠিক মোবাইল নম্বর দিন' : 'Enter a valid phone number')
                              : null,
                        ),
                        const SizedBox(height: 14),
                        DropdownButtonFormField<String>(
                          value: _selectedDistrict,
                          decoration: InputDecoration(
                            labelText: isBn ? 'বিভাগ / জেলা' : 'Division / District',
                            prefixIcon: const Icon(Icons.location_on_outlined),
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                          items: _districts
                              .map((d) => DropdownMenuItem(
                                    value: d['key'],
                                    child: Text(isBn ? d['bn']! : d['en']!),
                                  ))
                              .toList(),
                          onChanged: (val) {
                            if (val != null) setState(() => _selectedDistrict = val);
                          },
                        ),
                        const SizedBox(height: 14),
                        DropdownButtonFormField<String>(
                          value: _selectedCrop,
                          decoration: InputDecoration(
                            labelText: isBn ? 'প্রধান ফসল' : 'Primary Crop',
                            prefixIcon: const Icon(Icons.eco_outlined),
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                          items: _crops
                              .map((c) => DropdownMenuItem(
                                    value: c['key'],
                                    child: Text(isBn ? c['bn']! : c['en']!),
                                  ))
                              .toList(),
                          onChanged: (val) {
                            if (val != null) setState(() => _selectedCrop = val);
                          },
                        ),
                        const SizedBox(height: 14),
                        TextFormField(
                          controller: _passwordCtrl,
                          obscureText: _obscurePassword,
                          decoration: InputDecoration(
                            labelText: isBn ? 'পাসওয়ার্ড' : 'Password',
                            prefixIcon: const Icon(Icons.lock_outline),
                            suffixIcon: IconButton(
                              icon: Icon(
                                _obscurePassword
                                    ? Icons.visibility_off
                                    : Icons.visibility,
                              ),
                              onPressed: () => setState(
                                () => _obscurePassword = !_obscurePassword,
                              ),
                            ),
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                          validator: (v) => (v == null || v.length < 4)
                              ? (isBn
                                  ? 'কমপক্ষে ৪ অক্ষরের পাসওয়ার্ড দিন'
                                  : 'Password must be at least 4 characters')
                              : null,
                        ),
                        const SizedBox(height: 22),
                        SizedBox(
                          height: 48,
                          child: ElevatedButton(
                            onPressed: _isLoading ? null : _submit,
                            style: ElevatedButton.styleFrom(
                              backgroundColor: AppColors.primaryGreen,
                              foregroundColor: Colors.white,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                            ),
                            child: _isLoading
                                ? const SizedBox(
                                    width: 22,
                                    height: 22,
                                    child: CircularProgressIndicator(
                                      strokeWidth: 2,
                                      color: Colors.white,
                                    ),
                                  )
                                : Text(
                                    isBn ? 'সাইন আপ করুন' : 'Sign Up',
                                    style: const TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                          ),
                        ),
                        const SizedBox(height: 12),
                        TextButton(
                          onPressed: () => Navigator.pop(context),
                          child: Text(
                            isBn
                                ? 'আগেই অ্যাকাউন্ট আছে? সাইন ইন করুন'
                                : 'Already have an account? Sign In',
                            style: const TextStyle(
                              color: AppColors.primaryGreen,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
