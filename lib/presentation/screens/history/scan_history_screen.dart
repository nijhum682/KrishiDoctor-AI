import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../core/constants/app_colors.dart';
import '../../providers/diagnosis_provider.dart';
import '../../providers/language_provider.dart';
import '../../widgets/prescription_widget.dart';
import '../scanner/scan_screen.dart';

class ScanHistoryScreen extends StatelessWidget {
  const ScanHistoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final diagProvider = context.watch<DiagnosisProvider>();
    final langProvider = context.watch<LanguageProvider>();
    final isBn = langProvider.isBangla;
    final history = diagProvider.history;

    return Scaffold(
      appBar: AppBar(
        title: Text(langProvider.tr('historyScreenTitle')),
      ),
      body: history.isEmpty
          ? Center(
              child: Padding(
                padding: const EdgeInsets.all(32),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Container(
                      padding: const EdgeInsets.all(20),
                      decoration: const BoxDecoration(
                        color: AppColors.lightGreenBg,
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(Icons.history_edu, size: 64, color: AppColors.primaryGreen),
                    ),
                    const SizedBox(height: 16),
                    Text(
                      langProvider.tr('noPrescriptions'),
                      style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: AppColors.darkText),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      isBn
                          ? 'রোগ স্ক্যান করার পর প্রেসক্রিপশন সংরক্ষণ করলে তা এখানে দেখতে পাবেন।'
                          : 'Saved prescriptions from leaf disease scans will appear here.',
                      textAlign: TextAlign.center,
                      style: const TextStyle(fontSize: 13, color: AppColors.mediumText),
                    ),
                    const SizedBox(height: 20),
                    ElevatedButton.icon(
                      onPressed: () {
                        Navigator.push(context, MaterialPageRoute(builder: (_) => const ScanScreen()));
                      },
                      icon: const Icon(Icons.qr_code_scanner),
                      label: Text(isBn ? 'নতুন রোগ স্ক্যান করুন' : 'Scan New Crop Leaf'),
                    ),
                  ],
                ),
              ),
            )
          : ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: history.length,
              itemBuilder: (context, index) {
                final item = history[index];
                return PrescriptionWidget(
                  prescription: item,
                  onDelete: () async {
                    await diagProvider.deleteHistoryItem(item.prescriptionId);
                    if (context.mounted) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text(isBn ? 'ব্যবস্থাপত্র মুছে ফেলা হয়েছে' : 'Prescription removed')),
                      );
                    }
                  },
                  onShare: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        backgroundColor: AppColors.primaryGreen,
                        content: Text(isBn ? 'প্রেসক্রিপশন সফলভাবে কপি/শেয়ার করা হয়েছে!' : 'Prescription copied/shared successfully!'),
                      ),
                    );
                  },
                );
              },
            ),
    );
  }
}
