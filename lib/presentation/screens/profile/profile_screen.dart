import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../core/constants/app_colors.dart';
import '../../providers/auth_provider.dart';
import '../../providers/language_provider.dart';
import '../../providers/subscription_provider.dart';
import '../../widgets/app_background.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _nameCtrl;
  late final TextEditingController _phoneCtrl;
  final _newPasswordCtrl = TextEditingController();
  late String _selectedDistrict;
  late String _selectedCrop;
  bool _isSaving = false;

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
  void initState() {
    super.initState();
    final user = context.read<AuthProvider>().currentUser;
    _nameCtrl = TextEditingController(text: user?.fullName ?? '');
    _phoneCtrl = TextEditingController(text: user?.phone ?? '');
    _selectedDistrict = user?.district ?? 'Dhaka';
    _selectedCrop = user?.primaryCrop ?? 'Rice';
  }

  @override
  void dispose() {
    _nameCtrl.dispose();
    _phoneCtrl.dispose();
    _newPasswordCtrl.dispose();
    super.dispose();
  }

  Future<void> _saveProfile() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _isSaving = true);

    final auth = context.read<AuthProvider>();
    final isBn = context.read<LanguageProvider>().isBangla;

    final err = await auth.updateProfile(
      fullName: _nameCtrl.text,
      phone: _phoneCtrl.text,
      district: _selectedDistrict,
      primaryCrop: _selectedCrop,
      newPassword: _newPasswordCtrl.text,
    );

    if (!mounted) return;
    setState(() => _isSaving = false);

    if (err == 'DUPLICATE_PHONE') {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          backgroundColor: Colors.orange,
          content: Text(
            isBn
                ? 'এই মোবাইল নম্বরটি অন্য অ্যাকাউন্টে ব্যবহৃত হচ্ছে।'
                : 'This phone number is already used by another account.',
          ),
        ),
      );
      return;
    }

    _newPasswordCtrl.clear();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        backgroundColor: AppColors.primaryGreen,
        content: Text(
          isBn
              ? 'প্রোফাইল সফলভাবে আপডেট করা হয়েছে!'
              : 'Profile updated successfully!',
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final auth = context.watch<AuthProvider>();
    final sub = context.watch<SubscriptionProvider>();
    final isBn = context.watch<LanguageProvider>().isBangla;
    final user = auth.currentUser;

    return Scaffold(
      appBar: AppBar(
        title: Text(isBn ? 'আমার প্রোফাইল' : 'My Profile'),
      ),
      body: AppBackground(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(20),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 640),
              child: Card(
                elevation: 3,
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
                        Row(
                          children: [
                            CircleAvatar(
                              radius: 34,
                              backgroundColor: AppColors.primaryGreen,
                              child: Text(
                                (user?.fullName.isNotEmpty ?? false)
                                    ? user!.fullName[0].toUpperCase()
                                    : 'K',
                                style: const TextStyle(
                                  fontSize: 28,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.white,
                                ),
                              ),
                            ),
                            const SizedBox(width: 16),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    user?.fullName ?? '',
                                    style: const TextStyle(
                                      fontSize: 20,
                                      fontWeight: FontWeight.bold,
                                      color: AppColors.darkText,
                                    ),
                                  ),
                                  const SizedBox(height: 4),
                                  Text(
                                    user?.phone ?? '',
                                    style: const TextStyle(
                                      fontSize: 14,
                                      color: AppColors.mediumText,
                                    ),
                                  ),
                                  const SizedBox(height: 4),
                                  Container(
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 10, vertical: 3),
                                    decoration: BoxDecoration(
                                      color: sub.isPremium
                                          ? const Color(0xFFFFF8E1)
                                          : AppColors.lightGreenBg,
                                      borderRadius: BorderRadius.circular(12),
                                    ),
                                    child: Text(
                                      sub.isPremium
                                          ? (isBn
                                              ? 'bdapps প্রিমিয়াম সদস্য'
                                              : 'bdapps Premium Member')
                                          : (isBn
                                              ? 'সাধারণ সদস্য'
                                              : 'Standard Member'),
                                      style: TextStyle(
                                        fontSize: 12,
                                        fontWeight: FontWeight.bold,
                                        color: sub.isPremium
                                            ? const Color(0xFFFF8F00)
                                            : AppColors.primaryGreen,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                        const Divider(height: 32),
                        Text(
                          isBn ? 'তথ্য দেখুন ও আপডেট করুন' : 'View & Update Profile Info',
                          style: const TextStyle(
                            fontSize: 17,
                            fontWeight: FontWeight.bold,
                            color: AppColors.primaryGreen,
                          ),
                        ),
                        const SizedBox(height: 16),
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
                              ? (isBn ? 'নাম লিখুন' : 'Enter your name')
                              : null,
                        ),
                        const SizedBox(height: 14),
                        TextFormField(
                          controller: _phoneCtrl,
                          keyboardType: TextInputType.phone,
                          decoration: InputDecoration(
                            labelText: isBn ? 'মোবাইল নম্বর' : 'Phone Number',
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
                          value: _districts.any((d) => d['key'] == _selectedDistrict)
                              ? _selectedDistrict
                              : 'Dhaka',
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
                          value: _crops.any((c) => c['key'] == _selectedCrop)
                              ? _selectedCrop
                              : 'Rice',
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
                          controller: _newPasswordCtrl,
                          obscureText: true,
                          decoration: InputDecoration(
                            labelText: isBn
                                ? 'নতুন পাসওয়ার্ড (পরিবর্তন করতে চাইলে)'
                                : 'New Password (optional)',
                            prefixIcon: const Icon(Icons.lock_outline),
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                        ),
                        const SizedBox(height: 22),
                        SizedBox(
                          height: 48,
                          child: ElevatedButton.icon(
                            onPressed: _isSaving ? null : _saveProfile,
                            icon: const Icon(Icons.save_outlined),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: AppColors.primaryGreen,
                              foregroundColor: Colors.white,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                            ),
                            label: _isSaving
                                ? const SizedBox(
                                    width: 20,
                                    height: 20,
                                    child: CircularProgressIndicator(
                                      strokeWidth: 2,
                                      color: Colors.white,
                                    ),
                                  )
                                : Text(
                                    isBn ? 'প্রোফাইল আপডেট করুন' : 'Update Profile',
                                    style: const TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                          ),
                        ),
                        const SizedBox(height: 12),
                        OutlinedButton.icon(
                          onPressed: () async {
                            await auth.signOut();
                            if (context.mounted) {
                              Navigator.of(context).popUntil((route) => route.isFirst);
                            }
                          },
                          icon: const Icon(Icons.logout, color: Colors.redAccent),
                          style: OutlinedButton.styleFrom(
                            side: const BorderSide(color: Colors.redAccent),
                            padding: const EdgeInsets.symmetric(vertical: 12),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                          label: Text(
                            isBn ? 'সাইন আউট করুন' : 'Sign Out',
                            style: const TextStyle(
                              color: Colors.redAccent,
                              fontWeight: FontWeight.bold,
                              fontSize: 15,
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
