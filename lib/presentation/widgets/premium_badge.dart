import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/constants/app_colors.dart';
import '../providers/language_provider.dart';

class PremiumBadge extends StatelessWidget {
  final bool isPremium;
  final int? remainingFreeScans;
  final VoidCallback? onTap;

  const PremiumBadge({
    super.key,
    required this.isPremium,
    this.remainingFreeScans,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final isBn = context.watch<LanguageProvider>().isBangla;

    if (isPremium) {
      return InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(20),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              colors: [Color(0xFFFFB300), Color(0xFFFF8F00)],
            ),
            borderRadius: BorderRadius.circular(20),
            boxShadow: const [
              BoxShadow(
                color: Color(0x33FF8F00),
                blurRadius: 6,
                offset: Offset(0, 2),
              ),
            ],
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.workspace_premium, color: Colors.white, size: 16),
              const SizedBox(width: 4),
              Text(
                isBn ? 'bdapps প্রিমিয়াম' : 'bdapps Premium',
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 12,
                ),
              ),
            ],
          ),
        ),
      );
    }

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(20),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
        decoration: BoxDecoration(
          color: AppColors.lightGreenBg,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: AppColors.primaryLight.withOpacity(0.3)),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.flash_on, color: AppColors.primaryLight, size: 16),
            const SizedBox(width: 4),
            Text(
              isBn
                  ? 'ফ্রি স্ক্যান বাকি: ${remainingFreeScans ?? 3}'
                  : 'Free Scans: ${remainingFreeScans ?? 3}',
              style: const TextStyle(
                color: AppColors.primaryGreen,
                fontWeight: FontWeight.w600,
                fontSize: 12,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
