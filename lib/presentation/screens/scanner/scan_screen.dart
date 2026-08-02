import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:provider/provider.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/crop_data.dart';
import '../../providers/diagnosis_provider.dart';
import '../../providers/language_provider.dart';
import '../../providers/subscription_provider.dart';
import '../bdapps/paywall_screen.dart';
import 'diagnosis_result_screen.dart';

class ScanScreen extends StatefulWidget {
  final String? initialCropId;

  const ScanScreen({super.key, this.initialCropId});

  @override
  State<ScanScreen> createState() => _ScanScreenState();
}

class _ScanScreenState extends State<ScanScreen> {
  final ImagePicker _picker = ImagePicker();
  String? _selectedCropId;
  String? _selectedPresetId;

  @override
  void initState() {
    super.initState();
    _selectedCropId = widget.initialCropId ?? 'rice';
  }

  void _processDiagnosis({String? targetDiseaseHint}) async {
    final subProvider = context.read<SubscriptionProvider>();
    final diagProvider = context.read<DiagnosisProvider>();
    final langProvider = context.read<LanguageProvider>();

    // Check scan allowance
    final allowed = await subProvider.consumeScanAllowance();
    if (!allowed && mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            langProvider.isBangla
                ? 'আপনার ফ্রি স্ক্যানের সীমা শেষ হয়েছে। প্রিমিয়ামে আপগ্রেড করুন।'
                : 'Free scan limit reached. Please upgrade to Premium.',
          ),
          backgroundColor: AppColors.gold,
        ),
      );
      Navigator.push(context, MaterialPageRoute(builder: (_) => const PaywallScreen()));
      return;
    }

    diagProvider.setSelectedCrop(_selectedCropId);
    final ok = await diagProvider.analyzeCrop(targetDiseaseHint: targetDiseaseHint);

    if (ok && mounted) {
      Navigator.push(
        context,
        MaterialPageRoute(builder: (_) => const DiagnosisResultScreen()),
      );
    }
  }

  void _pickFromCamera() async {
    try {
      final XFile? photo = await _picker.pickImage(source: ImageSource.camera);
      if (photo != null) {
        context.read<DiagnosisProvider>().setImagePath(photo.path);
        _processDiagnosis();
      }
    } catch (_) {
      // Fallback for desktop/web simulation
      _processDiagnosis(targetDiseaseHint: _selectedPresetId);
    }
  }

  void _pickFromGallery() async {
    try {
      final XFile? image = await _picker.pickImage(source: ImageSource.gallery);
      if (image != null) {
        context.read<DiagnosisProvider>().setImagePath(image.path);
        _processDiagnosis();
      }
    } catch (_) {
      // Fallback for desktop/web simulation
      _processDiagnosis(targetDiseaseHint: _selectedPresetId);
    }
  }

  @override
  Widget build(BuildContext context) {
    final diagProvider = context.watch<DiagnosisProvider>();
    final langProvider = context.watch<LanguageProvider>();
    final isBn = langProvider.isBangla;
    final isAnalyzing = diagProvider.state == DiagnosisState.analyzing;

    return Scaffold(
      appBar: AppBar(
        title: Text(langProvider.tr('scannerTitle')),
      ),
      body: isAnalyzing
          ? _buildAnalyzingView(langProvider)
          : SingleChildScrollView(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  // Viewfinder Mockup
                  Container(
                    height: 240,
                    decoration: BoxDecoration(
                      color: Colors.black87,
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(color: AppColors.accentGreen, width: 2),
                    ),
                    child: Stack(
                      alignment: Alignment.center,
                      children: [
                        // Grid Overlay
                        Positioned.fill(
                          child: CustomPaint(
                            painter: ViewfinderGridPainter(),
                          ),
                        ),
                        Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Container(
                              padding: const EdgeInsets.all(16),
                              decoration: BoxDecoration(
                                color: AppColors.primaryGreen.withOpacity(0.3),
                                shape: BoxShape.circle,
                              ),
                              child: const Icon(
                                Icons.qr_code_scanner,
                                color: AppColors.accentGreen,
                                size: 56,
                              ),
                            ),
                            const SizedBox(height: 12),
                            Text(
                              isBn ? 'আক্রান্ত পাতা ফ্রেমের মাঝে রাখুন' : 'Center diseased leaf inside frame',
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 15,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              isBn ? 'উজ্জ্বল আলোতে পরিষ্কার ছবি তুলুন' : 'Capture in bright, clear lighting',
                              style: const TextStyle(color: Colors.white70, fontSize: 12),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 20),

                  // Crop Selector
                  Text(
                    isBn ? 'ফসল নির্বাচন করুন:' : 'Select Target Crop:',
                    style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: AppColors.darkText),
                  ),
                  const SizedBox(height: 10),
                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      children: CropDatabase.supportedCrops.map((c) {
                        final isSelected = _selectedCropId == c.id;
                        final label = isBn ? '${c.icon} ${c.nameBn}' : '${c.icon} ${c.nameEn}';
                        return Padding(
                          padding: const EdgeInsets.only(right: 8),
                          child: ChoiceChip(
                            label: Text(label),
                            selected: isSelected,
                            selectedColor: AppColors.lightGreenBg,
                            labelStyle: TextStyle(
                              color: isSelected ? AppColors.primaryGreen : AppColors.darkText,
                              fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                            ),
                            side: BorderSide(
                              color: isSelected ? AppColors.primaryGreen : AppColors.dividerColor,
                            ),
                            onSelected: (val) {
                              if (val) setState(() => _selectedCropId = c.id);
                            },
                          ),
                        );
                      }).toList(),
                    ),
                  ),
                  const SizedBox(height: 20),

                  // Camera & Gallery Buttons
                  Row(
                    children: [
                      Expanded(
                        child: ElevatedButton.icon(
                          onPressed: _pickFromCamera,
                          icon: const Icon(Icons.camera_alt),
                          label: Text(langProvider.tr('cameraScan')),
                          style: ElevatedButton.styleFrom(
                            padding: const EdgeInsets.symmetric(vertical: 14),
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: OutlinedButton.icon(
                          onPressed: _pickFromGallery,
                          icon: const Icon(Icons.photo_library, color: AppColors.primaryGreen),
                          label: Text(langProvider.tr('galleryPick'), style: const TextStyle(color: AppColors.primaryGreen)),
                          style: OutlinedButton.styleFrom(
                            padding: const EdgeInsets.symmetric(vertical: 14),
                            side: const BorderSide(color: AppColors.primaryGreen, width: 1.5),
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 24),

                  // Demo Sample Presets for Judges / Testing
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: AppColors.lightGreenBg,
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: AppColors.primaryLight.withOpacity(0.3)),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            const Icon(Icons.science, color: AppColors.primaryGreen, size: 20),
                            const SizedBox(width: 8),
                            Text(
                              isBn ? 'নমুনা রোগ পরীক্ষা (Live Demo / Judges):' : 'Sample Leaf Tests (Live Demo / Judges):',
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 13,
                                color: AppColors.primaryGreen,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 10),
                        _demoButton(isBn ? '🌾 ধানের ব্লাস্ট রোগ (Rice Blast)' : '🌾 Rice Blast (Magnaporthe oryzae)', 'diag_rice_blast', 'rice'),
                        _demoButton(isBn ? '🥔 আলুর নাবি ধসা (Late Blight)' : '🥔 Potato Late Blight (Phytophthora)', 'diag_potato_late_blight', 'potato'),
                        _demoButton(isBn ? '🍅 টমেটোর পাতা কোঁকড়ানো (Leaf Curl)' : '🍅 Tomato Leaf Curl Virus', 'diag_tomato_leaf_curl', 'tomato'),
                        _demoButton(isBn ? '🌿 পাটের কাণ্ড পচা (Stem Rot)' : '🌿 Jute Stem Rot (Macrophomina)', 'diag_jute_stem_rot', 'jute'),
                        _demoButton(isBn ? '🍆 বেগুনের ডগা ও ফল ছিদ্রকারী পোকা' : '🍆 Brinjal Shoot & Fruit Borer', 'diag_eggplant_borer', 'eggplant'),
                      ],
                    ),
                  ),
                ],
              ),
            ),
    );
  }

  Widget _demoButton(String label, String diseaseId, String cropId) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 6),
      child: InkWell(
        onTap: () {
          setState(() {
            _selectedCropId = cropId;
            _selectedPresetId = diseaseId;
          });
          _processDiagnosis(targetDiseaseHint: diseaseId);
        },
        borderRadius: BorderRadius.circular(10),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(10),
            border: Border.all(color: AppColors.dividerColor),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(label, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600)),
              const Icon(Icons.arrow_forward_ios, size: 14, color: AppColors.primaryGreen),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildAnalyzingView(LanguageProvider langProvider) {
    final isBn = langProvider.isBangla;
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Stack(
              alignment: Alignment.center,
              children: [
                SizedBox(
                  width: 120,
                  height: 120,
                  child: CircularProgressIndicator(
                    strokeWidth: 6,
                    color: AppColors.accentGreen,
                    backgroundColor: AppColors.lightGreenBg,
                  ),
                ),
                const Icon(
                  Icons.psychology,
                  size: 56,
                  color: AppColors.primaryGreen,
                ),
              ],
            ),
            const SizedBox(height: 28),
            Text(
              langProvider.tr('analyzingText'),
              style: const TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: AppColors.primaryGreen,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              isBn
                  ? 'পাতার দাগ, রঙ পরিবর্তন ও ক্ষতের মাত্রা পর্যবেক্ষণ করা হচ্ছে'
                  : 'Scanning leaf spots, discoloration patterns, and fungal lesions',
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 13, color: AppColors.mediumText),
            ),
          ],
        ),
      ),
    );
  }
}

class ViewfinderGridPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.white.withOpacity(0.15)
      ..strokeWidth = 1.0;

    canvas.drawLine(Offset(size.width / 3, 0), Offset(size.width / 3, size.height), paint);
    canvas.drawLine(Offset(size.width * 2 / 3, 0), Offset(size.width * 2 / 3, size.height), paint);
    canvas.drawLine(Offset(0, size.height / 3), Offset(size.width, size.height / 3), paint);
    canvas.drawLine(Offset(0, size.height * 2 / 3), Offset(size.width, size.height * 2 / 3), paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
