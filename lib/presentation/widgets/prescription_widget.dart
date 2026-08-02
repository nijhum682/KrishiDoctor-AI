import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../../core/constants/app_colors.dart';
import '../../data/models/prescription_model.dart';

class PrescriptionWidget extends StatelessWidget {
  final PrescriptionModel prescription;
  final VoidCallback? onShare;
  final VoidCallback? onDelete;

  const PrescriptionWidget({
    super.key,
    required this.prescription,
    this.onShare,
    this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    final diag = prescription.diagnosis;
    final dateStr = DateFormat('dd MMM yyyy, hh:mm a').format(prescription.createdAt);

    return Card(
      margin: const EdgeInsets.symmetric(vertical: 8),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: const BorderSide(color: AppColors.dividerColor),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header Rx
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: AppColors.primaryGreen,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: const Text(
                        '℞',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'ডিজিটাল কৃষি ব্যবস্থাপত্র',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 16,
                            color: AppColors.primaryGreen,
                          ),
                        ),
                        Text(
                          'আইডি: ${prescription.prescriptionId}',
                          style: const TextStyle(
                            fontSize: 11,
                            color: AppColors.lightText,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
                Text(
                  dateStr,
                  style: const TextStyle(fontSize: 11, color: AppColors.lightText),
                ),
              ],
            ),
            const Divider(height: 24),
            // Patient/Crop info
            Row(
              children: [
                Expanded(
                  child: _infoBlock('ফসল', diag.cropNameBn),
                ),
                Expanded(
                  child: _infoBlock('রোগ নির্ণয়', diag.diseaseNameBn),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                Expanded(
                  child: _infoBlock('নির্ভুলতা', '${(diag.confidence * 100).toInt()}%'),
                ),
                Expanded(
                  child: _infoBlock('তীব্রতা', diag.severity.name.toUpperCase()),
                ),
              ],
            ),
            const SizedBox(height: 12),
            const Text(
              'প্রস্তাবিত বালাইনাশক ও সেবনমাত্রা:',
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 14,
                color: AppColors.darkText,
              ),
            ),
            const SizedBox(height: 6),
            ...diag.chemicalPesticides.map((p) => Container(
              margin: const EdgeInsets.only(bottom: 6),
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: AppColors.lightGreenBg,
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: AppColors.accentGreen.withOpacity(0.3)),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    '💊 ${p.tradeName}',
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 13,
                      color: AppColors.primaryGreen,
                    ),
                  ),
                  Text(
                    'মাত্রা: ${p.dosage} • অনুশাসন: ${p.instructions}',
                    style: const TextStyle(fontSize: 12, color: AppColors.darkText),
                  ),
                ],
              ),
            )),
            const SizedBox(height: 8),
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: Colors.amber.withOpacity(0.1),
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: Colors.amber.withOpacity(0.4)),
              ),
              child: Row(
                children: [
                  const Icon(Icons.info_outline, size: 16, color: Colors.amber),
                  const SizedBox(width: 6),
                  Expanded(
                    child: Text(
                      prescription.doctorNotes,
                      style: const TextStyle(fontSize: 11, color: AppColors.darkText),
                    ),
                  ),
                ],
              ),
            ),
            if (onShare != null || onDelete != null) ...[
              const SizedBox(height: 12),
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  if (onDelete != null)
                    IconButton(
                      icon: const Icon(Icons.delete_outline, color: Colors.redAccent, size: 20),
                      onPressed: onDelete,
                      tooltip: 'মুছে ফেলুন',
                    ),
                  if (onShare != null)
                    ElevatedButton.icon(
                      onPressed: onShare,
                      icon: const Icon(Icons.share, size: 16),
                      label: const Text('শেয়ার করুন', style: TextStyle(fontSize: 12)),
                      style: ElevatedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                      ),
                    ),
                ],
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _infoBlock(String label, String value) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(fontSize: 11, color: AppColors.lightText),
        ),
        Text(
          value,
          style: const TextStyle(
            fontWeight: FontWeight.w600,
            fontSize: 13,
            color: AppColors.darkText,
          ),
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
      ],
    );
  }
}
