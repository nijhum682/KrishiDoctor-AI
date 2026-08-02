import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../core/constants/app_colors.dart';
import '../../../data/models/crop_disease_model.dart';
import '../../providers/diagnosis_provider.dart';
import '../../providers/language_provider.dart';

class DiagnosisResultScreen extends StatefulWidget {
  const DiagnosisResultScreen({super.key});

  @override
  State<DiagnosisResultScreen> createState() => _DiagnosisResultScreenState();
}

class _DiagnosisResultScreenState extends State<DiagnosisResultScreen> {
  bool _isSaved = false;

  void _savePrescription() async {
    final diagProvider = context.read<DiagnosisProvider>();
    final langProvider = context.read<LanguageProvider>();
    await diagProvider.saveCurrentPrescription();
    setState(() => _isSaved = true);
    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          backgroundColor: AppColors.primaryGreen,
          content: Text(
            langProvider.isBangla
                ? 'ডিজিটাল ব্যবস্থাপত্র সফলভাবে সংরক্ষিত হয়েছে!'
                : 'Digital prescription saved successfully!',
          ),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final diagProvider = context.watch<DiagnosisProvider>();
    final langProvider = context.watch<LanguageProvider>();
    final isBn = langProvider.isBangla;
    final diag = diagProvider.currentDiagnosis;

    if (diag == null) {
      return Scaffold(
        appBar: AppBar(title: Text(langProvider.tr('reportTitle'))),
        body: Center(
          child: Text(isBn ? 'কোনো তথ্য পাওয়া যায়নি' : 'No diagnosis data found'),
        ),
      );
    }

    final confidencePercent = (diag.confidence * 100).toInt();

    return Scaffold(
      appBar: AppBar(
        title: Text(langProvider.tr('reportTitle')),
        actions: [
          IconButton(
            icon: Icon(_isSaved ? Icons.bookmark : Icons.bookmark_border),
            onPressed: _isSaved ? null : _savePrescription,
            tooltip: langProvider.tr('saveRxBtn'),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Header Diagnosis Card
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [AppColors.primaryGreen, AppColors.primaryLight],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(20),
                boxShadow: const [
                  BoxShadow(color: Color(0x221B5E20), blurRadius: 10, offset: Offset(0, 4)),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.2),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Text(
                          '${langProvider.tr('cropLabel')} ${isBn ? diag.cropNameBn : diag.cropNameEn}',
                          style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 13),
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                        decoration: BoxDecoration(
                          color: diag.severity == DiseaseSeverity.severe ? AppColors.coralRed : AppColors.gold,
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Text(
                          diag.severity == DiseaseSeverity.severe
                              ? (isBn ? 'তীব্র আক্রমণ (Severe)' : 'Severe Infection')
                              : (isBn ? 'মাঝারি (Moderate)' : 'Moderate Infection'),
                          style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 12),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Text(
                    isBn ? diag.diseaseNameBn : diag.diseaseNameEn,
                    style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.white),
                  ),
                  Text(
                    '${langProvider.tr('scientificNameLabel')} ${diag.scientificName}',
                    style: const TextStyle(fontSize: 12, fontStyle: FontStyle.italic, color: Colors.white70),
                  ),
                  const SizedBox(height: 14),
                  // Confidence Meter
                  Row(
                    children: [
                      Expanded(
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(6),
                          child: LinearProgressIndicator(
                            value: diag.confidence,
                            minHeight: 8,
                            backgroundColor: Colors.white24,
                            valueColor: const AlwaysStoppedAnimation<Color>(AppColors.gold),
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Text(
                        '${langProvider.tr('accuracyLabel')} $confidencePercent%',
                        style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 13),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),

            // Description
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      langProvider.tr('diseaseDescTitle'),
                      style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15, color: AppColors.primaryGreen),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      diag.descriptionBn,
                      style: const TextStyle(fontSize: 13, height: 1.4, color: AppColors.darkText),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 12),

            // Symptoms & Causes Card
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      langProvider.tr('symptomsTitle'),
                      style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15, color: AppColors.darkText),
                    ),
                    const SizedBox(height: 8),
                    ...diag.symptomsBn.map((s) => _bulletItem(s, Icons.check_circle_outline, AppColors.primaryLight)),
                    const Divider(height: 20),
                    Text(
                      langProvider.tr('causesTitle'),
                      style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15, color: AppColors.darkText),
                    ),
                    const SizedBox(height: 8),
                    ...diag.causesBn.map((c) => _bulletItem(c, Icons.warning_amber_rounded, AppColors.gold)),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 12),

            // Chemical Pesticide Prescription Card
            Card(
              color: AppColors.lightGreenBg,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
                side: const BorderSide(color: AppColors.accentGreen),
              ),
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        const Icon(Icons.medical_services, color: AppColors.primaryGreen, size: 20),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Text(
                            langProvider.tr('chemicalRxTitle'),
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 15,
                              color: AppColors.primaryGreen,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    ...diag.chemicalPesticides.map((p) => Container(
                      margin: const EdgeInsets.only(bottom: 10),
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: AppColors.dividerColor),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            p.tradeName,
                            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14, color: AppColors.primaryGreen),
                          ),
                          Text(
                            '${langProvider.tr('genericNameLabel')} ${p.genericName}',
                            style: const TextStyle(fontSize: 11, fontStyle: FontStyle.italic, color: AppColors.mediumText),
                          ),
                          const SizedBox(height: 6),
                          Row(
                            children: [
                              Container(
                                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                                decoration: BoxDecoration(
                                  color: AppColors.lightGreenBg,
                                  borderRadius: BorderRadius.circular(6),
                                ),
                                child: Text(
                                  '${langProvider.tr('dosageLabel')} ${p.dosage}',
                                  style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 12, color: AppColors.primaryLight),
                                ),
                              ),
                              const SizedBox(width: 8),
                              Text(
                                '${langProvider.tr('withholdingLabel')} ${p.withholdingPeriod}',
                                style: const TextStyle(fontSize: 11, color: AppColors.lightText),
                              ),
                            ],
                          ),
                          const SizedBox(height: 6),
                          Text(
                            '${langProvider.tr('methodLabel')} ${p.instructions}',
                            style: const TextStyle(fontSize: 12, color: AppColors.darkText),
                          ),
                        ],
                      ),
                    )),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 12),

            // Organic Remedies Card
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        const Icon(Icons.eco, color: AppColors.accentGreen, size: 20),
                        const SizedBox(width: 8),
                        Text(
                          langProvider.tr('organicRxTitle'),
                          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15, color: AppColors.darkText),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    ...diag.organicRemediesBn.map((r) => _bulletItem(r, Icons.spa, AppColors.accentGreen)),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 12),

            // Preventive Tips
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        const Icon(Icons.shield_outlined, color: AppColors.skyBlue, size: 20),
                        const SizedBox(width: 8),
                        Text(
                          langProvider.tr('preventiveTitle'),
                          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15, color: AppColors.darkText),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    ...diag.preventiveTipsBn.map((t) => _bulletItem(t, Icons.done, AppColors.skyBlue)),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 20),

            // Action Buttons
            ElevatedButton.icon(
              onPressed: _isSaved ? null : _savePrescription,
              icon: Icon(_isSaved ? Icons.check : Icons.save_alt),
              label: Text(_isSaved ? langProvider.tr('rxSavedBtn') : langProvider.tr('saveRxBtn')),
            ),
            const SizedBox(height: 12),
          ],
        ),
      ),
    );
  }

  Widget _bulletItem(String text, IconData icon, Color color) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, size: 16, color: color),
          const SizedBox(width: 8),
          Expanded(
            child: Text(text, style: const TextStyle(fontSize: 13, height: 1.3, color: AppColors.darkText)),
          ),
        ],
      ),
    );
  }
}
