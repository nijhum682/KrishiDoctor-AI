import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/constants/app_colors.dart';
import '../providers/language_provider.dart';
import '../providers/market_provider.dart';
import '../providers/subscription_provider.dart';
import '../widgets/app_background.dart';
import '../widgets/language_selector_button.dart';
import '../widgets/premium_badge.dart';
import '../widgets/weather_widget.dart';
import 'bdapps/paywall_screen.dart';
import 'bdapps/subscription_manager_screen.dart';
import 'calculators/fertilizer_calculator_screen.dart';
import 'chat/ai_chat_screen.dart';
import 'history/scan_history_screen.dart';
import 'library/crop_library_screen.dart';
import 'market/market_prices_screen.dart';
import 'scanner/scan_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    final subProvider = context.watch<SubscriptionProvider>();
    final langProvider = context.watch<LanguageProvider>();

    return Scaffold(
      appBar: AppBar(
        title: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text('🌾 ', style: TextStyle(fontSize: 20)),
            Text(
              langProvider.tr('appName'),
              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 17),
            ),
          ],
        ),
        actions: [
          const LanguageSelectorButton(),
          const SizedBox(width: 8),
          Padding(
            padding: const EdgeInsets.only(right: 12),
            child: PremiumBadge(
              isPremium: subProvider.isPremium,
              remainingFreeScans: subProvider.remainingFreeScans,
              onTap: () {
                if (subProvider.isPremium) {
                  Navigator.push(context, MaterialPageRoute(builder: (_) => const SubscriptionManagerScreen()));
                } else {
                  Navigator.push(context, MaterialPageRoute(builder: (_) => const PaywallScreen()));
                }
              },
            ),
          ),
        ],
      ),
      body: AppBackground(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 680),
            child: _buildBody(),
          ),
        ),
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _currentIndex,
        onDestinationSelected: (idx) {
          if (idx == 1) {
            Navigator.push(context, MaterialPageRoute(builder: (_) => const ScanScreen()));
          } else if (idx == 2) {
            Navigator.push(context, MaterialPageRoute(builder: (_) => const AiChatScreen()));
          } else if (idx == 3) {
            Navigator.push(context, MaterialPageRoute(builder: (_) => const MarketPricesScreen()));
          } else {
            setState(() => _currentIndex = idx);
          }
        },
        destinations: [
          NavigationDestination(
            icon: const Icon(Icons.home_outlined),
            selectedIcon: const Icon(Icons.home),
            label: langProvider.tr('navHome'),
          ),
          NavigationDestination(
            icon: const Icon(Icons.qr_code_scanner),
            label: langProvider.tr('navScanner'),
          ),
          NavigationDestination(
            icon: const Icon(Icons.smart_toy_outlined),
            label: langProvider.tr('navChat'),
          ),
          NavigationDestination(
            icon: const Icon(Icons.storefront_outlined),
            label: langProvider.tr('navMarket'),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        backgroundColor: AppColors.primaryGreen,
        foregroundColor: Colors.white,
        icon: const Icon(Icons.camera_alt),
        label: Text(langProvider.tr('fabScan'), style: const TextStyle(fontWeight: FontWeight.bold)),
        onPressed: () {
          Navigator.push(context, MaterialPageRoute(builder: (_) => const ScanScreen()));
        },
      ),
    );
  }

  Widget _buildBody() {
    final subProvider = context.watch<SubscriptionProvider>();
    final market = context.watch<MarketProvider>();
    final langProvider = context.watch<LanguageProvider>();
    final isBn = langProvider.isBangla;

    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Weather Widget with Division selector
          const WeatherWidget(),
          const SizedBox(height: 14),

          // bdapps Promotion Banner (If not premium)
          if (!subProvider.isPremium)
            InkWell(
              onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const PaywallScreen())),
              borderRadius: BorderRadius.circular(16),
              child: Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [Color(0xFFFFA000), Color(0xFFFF8F00)],
                  ),
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: const [
                    BoxShadow(color: Color(0x33FFA000), blurRadius: 6, offset: Offset(0, 2)),
                  ],
                ),
                child: Row(
                  children: [
                    const Icon(Icons.workspace_premium, color: Colors.white, size: 24),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            langProvider.tr('premiumBannerTitle'),
                            style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 13),
                          ),
                          Text(
                            langProvider.tr('premiumBannerSub'),
                            style: const TextStyle(color: Colors.white, fontSize: 11),
                          ),
                        ],
                      ),
                    ),
                    const Icon(Icons.arrow_forward_ios, color: Colors.white, size: 14),
                  ],
                ),
              ),
            ),
          if (!subProvider.isPremium) const SizedBox(height: 14),

          // Quick Scan Hero Card with 3D Krishi AI Mascot
          InkWell(
            onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const ScanScreen())),
            borderRadius: BorderRadius.circular(16),
            child: Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.94),
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: AppColors.accentGreen.withAlpha(120)),
                boxShadow: const [
                  BoxShadow(color: AppColors.shadowColor, blurRadius: 6, offset: Offset(0, 2)),
                ],
              ),
              child: Row(
                children: [
                  Container(
                    width: 54,
                    height: 54,
                    decoration: BoxDecoration(
                      color: AppColors.lightGreenBg,
                      borderRadius: BorderRadius.circular(14),
                      border: Border.all(color: AppColors.primaryLight.withOpacity(0.3)),
                    ),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(14),
                      child: Image.asset(
                        'assets/images/krishi_ai_mascot.jpg',
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Text(
                              langProvider.tr('heroScanTitle'),
                              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15, color: AppColors.primaryGreen),
                            ),
                            const SizedBox(width: 6),
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 1),
                              decoration: BoxDecoration(
                                color: AppColors.lightGreenBg,
                                borderRadius: BorderRadius.circular(6),
                              ),
                              child: const Text('AI Specialist', style: TextStyle(fontSize: 9, fontWeight: FontWeight.bold, color: AppColors.primaryGreen)),
                            ),
                          ],
                        ),
                        const SizedBox(height: 2),
                        Text(
                          langProvider.tr('heroScanSub'),
                          style: const TextStyle(fontSize: 11, color: AppColors.mediumText),
                        ),
                      ],
                    ),
                  ),
                  const Icon(Icons.arrow_forward_ios, size: 14, color: AppColors.primaryGreen),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),

          // Quick Action Grid
          Text(
            langProvider.tr('mainServicesTitle'),
            style: const TextStyle(fontSize: 15, fontWeight: FontWeight.bold, color: AppColors.darkText),
          ),
          const SizedBox(height: 8),
          GridView.count(
            crossAxisCount: 3,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            mainAxisSpacing: 10,
            crossAxisSpacing: 10,
            childAspectRatio: 1.1,
            children: [
              _buildFeatureTile(
                icon: Icons.smart_toy,
                title: langProvider.tr('serviceAiDoctor'),
                color: const Color(0xFFE8F5E9),
                iconColor: AppColors.primaryGreen,
                onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const AiChatScreen())),
              ),
              _buildFeatureTile(
                icon: Icons.calculate,
                title: langProvider.tr('serviceFertilizerCalc'),
                color: const Color(0xFFFFF8E1),
                iconColor: AppColors.gold,
                onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const FertilizerCalculatorScreen())),
              ),
              _buildFeatureTile(
                icon: Icons.storefront,
                title: langProvider.tr('serviceMarketPrice'),
                color: const Color(0xFFE1F5FE),
                iconColor: AppColors.skyBlue,
                onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const MarketPricesScreen())),
              ),
              _buildFeatureTile(
                icon: Icons.menu_book,
                title: langProvider.tr('serviceCropLibrary'),
                color: const Color(0xFFF3E5F5),
                iconColor: Colors.purple,
                onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const CropLibraryScreen())),
              ),
              _buildFeatureTile(
                icon: Icons.receipt_long,
                title: langProvider.tr('servicePrescriptions'),
                color: const Color(0xFFE0F2F1),
                iconColor: Colors.teal,
                onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const ScanHistoryScreen())),
              ),
              _buildFeatureTile(
                icon: Icons.workspace_premium,
                title: langProvider.tr('serviceBdappsPackages'),
                color: const Color(0xFFFFEBEE),
                iconColor: AppColors.coralRed,
                onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const PaywallScreen())),
              ),
            ],
          ),
          const SizedBox(height: 16),

          // Market Price Snapshot
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                langProvider.tr('todaysMarketTitle'),
                style: const TextStyle(fontSize: 15, fontWeight: FontWeight.bold, color: AppColors.darkText),
              ),
              TextButton(
                onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const MarketPricesScreen())),
                child: Text(
                  langProvider.tr('viewAll'),
                  style: const TextStyle(color: AppColors.primaryGreen, fontWeight: FontWeight.bold, fontSize: 12),
                ),
              ),
            ],
          ),
          ...market.prices.take(3).map((p) => Card(
            margin: const EdgeInsets.only(bottom: 8),
            color: Colors.white.withOpacity(0.94),
            child: ListTile(
              dense: true,
              leading: const Icon(Icons.shopping_bag_outlined, color: AppColors.primaryGreen, size: 20),
              title: Text(isBn ? p.nameBn : p.nameEn, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13)),
              subtitle: Text(p.category, style: const TextStyle(fontSize: 10)),
              trailing: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    '৳${p.retailPrice.toInt()}${langProvider.tr('retailPerKg')}',
                    style: const TextStyle(fontWeight: FontWeight.bold, color: AppColors.primaryGreen, fontSize: 12),
                  ),
                  Text(
                    '${langProvider.tr('wholesalePerMaund')}${p.wholesalePrice.toInt()}${langProvider.tr('perMaund')}',
                    style: const TextStyle(fontSize: 10, color: AppColors.lightText),
                  ),
                ],
              ),
            ),
          )),
          const SizedBox(height: 40),
        ],
      ),
    );
  }

  Widget _buildFeatureTile({
    required IconData icon,
    required String title,
    required Color color,
    required Color iconColor,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(14),
      child: Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(0.94),
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: AppColors.dividerColor),
          boxShadow: const [
            BoxShadow(color: AppColors.shadowColor, blurRadius: 4, offset: Offset(0, 2)),
          ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(color: color, shape: BoxShape.circle),
              child: Icon(icon, color: iconColor, size: 20),
            ),
            const SizedBox(height: 6),
            Text(
              title,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 11,
                fontWeight: FontWeight.bold,
                color: AppColors.darkText,
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ],
        ),
      ),
    );
  }
}
