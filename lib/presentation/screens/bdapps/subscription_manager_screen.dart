import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import '../../../core/constants/app_colors.dart';
import '../../../data/models/subscription_model.dart';
import '../../providers/subscription_provider.dart';

class SubscriptionManagerScreen extends StatelessWidget {
  const SubscriptionManagerScreen({super.key});

  void _confirmUnsubscribe(BuildContext context) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: const Row(
          children: [
            Icon(Icons.warning_amber_rounded, color: Colors.redAccent),
            SizedBox(width: 8),
            Text('সাবস্ক্রিপশন বাতিল করবেন?'),
          ],
        ),
        content: const Text(
          'আপনি কি নিশ্চিত যে আপনার bdapps প্রিমিয়াম সুবিধা বন্ধ করতে চান? এর পর থেকে আপনি প্রতিদিনের সতর্কতা ও সীমাহীন এআই সুবিধা পাবেন না।',
          style: TextStyle(fontSize: 13),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('না, ফিরে যান'),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: Colors.redAccent),
            onPressed: () async {
              Navigator.pop(ctx);
              final provider = context.read<SubscriptionProvider>();
              final ok = await provider.unsubscribe();
              if (ok && context.mounted) {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    backgroundColor: AppColors.primaryGreen,
                    content: Text('আপনার প্রিমিয়াম সাবস্ক্রিপশন সফলভাবে বাতিল করা হয়েছে।'),
                  ),
                );
              }
            },
            child: const Text('হ্যাঁ, বাতিল করুন'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final subProvider = context.watch<SubscriptionProvider>();
    final sub = subProvider.subscription;

    final expiryDate = sub.expiresAt != null
        ? DateFormat('dd MMM yyyy, hh:mm a').format(sub.expiresAt!)
        : 'সক্রিয়';

    return Scaffold(
      appBar: AppBar(
        title: const Text('সাবস্ক্রিপশন ব্যবস্থাপনা'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Status Card
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: AppColors.accentGreen.withOpacity(0.5)),
                boxShadow: const [
                  BoxShadow(
                    color: Color(0x11000000),
                    blurRadius: 10,
                    offset: Offset(0, 4),
                  ),
                ],
              ),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        'বর্তমান স্ট্যাটাস',
                        style: TextStyle(fontSize: 14, color: AppColors.lightText),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                        decoration: BoxDecoration(
                          color: sub.isPremium ? AppColors.accentGreen : Colors.grey,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Text(
                          sub.isPremium ? 'সক্রিয় (Active)' : 'নিষ্ক্রিয় (Free)',
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 12,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const Divider(height: 24),
                  _detailRow('প্যাকেজ', sub.plan == SubscriptionPlan.weekly ? 'সাপ্তাহিক প্যাকেজ (Weekly)' : 'দৈনিক প্যাকেজ (Daily)'),
                  _detailRow('মোবাইল নম্বর', sub.phoneNumber ?? '018XXXXXXXX'),
                  _detailRow('মেয়াদ উত্তীর্ণের সময়', expiryDate),
                  _detailRow('লেনদেন আইডি', sub.transactionId ?? 'TXN_BDAPPS_9824'),
                  _detailRow('অটো-রিনিউয়াল', 'চালু রয়েছে'),
                ],
              ),
            ),
            const SizedBox(height: 24),

            // Mandatory 1-Click Unsubscribe Button
            ElevatedButton.icon(
              onPressed: subProvider.isLoading ? null : () => _confirmUnsubscribe(context),
              icon: const Icon(Icons.cancel_outlined, color: Colors.white),
              label: subProvider.isLoading
                  ? const SizedBox(
                      height: 20,
                      width: 20,
                      child: CircularProgressIndicator(color: Colors.white, strokeWidth: 2),
                    )
                  : const Text('সাবস্ক্রিপশন বাতিল করুন (Unsubscribe)'),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red.shade700,
                padding: const EdgeInsets.symmetric(vertical: 14),
              ),
            ),
            const SizedBox(height: 20),

            // SMS & USSD Manual Opt-Out Notice (Compliance)
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.amber.shade50,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: Colors.amber.shade300),
              ),
              child: const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(Icons.sms_outlined, color: Colors.amber, size: 20),
                      SizedBox(width: 8),
                      Text(
                        'বিকল্প আনসাবস্ক্রাইব পদ্ধতি (bdapps SMS/USSD):',
                        style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13),
                      ),
                    ],
                  ),
                  SizedBox(height: 8),
                  Text(
                    '• আপনার রবি বা এয়ারটেল মেসেজ অপশনে গিয়ে STOP KD লিখে পাঠিয়ে দিন 21213 নম্বরে।\n'
                    '• অথবা ইউএসএসডি ডায়াল করুন *21213# এবং অপশন মেনে আনসাবস্ক্রাইব সম্পন্ন করুন।',
                    style: TextStyle(fontSize: 12, height: 1.4, color: AppColors.darkText),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _detailRow(String title, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(title, style: const TextStyle(fontSize: 13, color: AppColors.mediumText)),
          Text(
            value,
            style: const TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.bold,
              color: AppColors.darkText,
            ),
          ),
        ],
      ),
    );
  }
}
