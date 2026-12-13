import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_translations.dart';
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
import 'profile/profile_screen.dart';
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
    final isWide = MediaQuery.of(context).size.width >= 750;

    return Scaffold(
      appBar: AppBar(
        title: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text('🌾 ', style: TextStyle(fontSize: isWide ? 24 : 20)),
            Text(
              langProvider.tr('appName'),
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: isWide ? 21 : 18),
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
            constraints: const BoxConstraints(maxWidth: 1160),
            child: _buildBody(isWide),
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
          } else if (idx == 4) {
            Navigator.push(context, MaterialPageRoute(builder: (_) => const ProfileScreen()));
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
          NavigationDestination(
            icon: const Icon(Icons.person_outline),
            selectedIcon: const Icon(Icons.person),
            label: langProvider.tr('navProfile'),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        backgroundColor: AppColors.primaryGreen,
        foregroundColor: Colors.white,
        icon: Icon(Icons.camera_alt, size: isWide ? 24 : 20),
        label: Text(
          langProvider.tr('fabScan'),
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: isWide ? 16 : 14),
        ),
        onPressed: () {
          Navigator.push(context, MaterialPageRoute(builder: (_) => const ScanScreen()));
        },
      ),
    );
  }

  Widget _buildBody(bool isWide) {
    final subProvider = context.watch<SubscriptionProvider>();
    final market = context.watch<MarketProvider>();
    final langProvider = context.watch<LanguageProvider>();
    final isBn = langProvider.isBangla;

    return SingleChildScrollView(
      padding: EdgeInsets.symmetric(horizontal: isWide ? 28 : 16, vertical: isWide ? 20 : 14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Weather Widget with Division selector
          const WeatherWidget(),
          SizedBox(height: isWide ? 18 : 14),

          // bdapps Promotion Banner (If not premium)
          if (!subProvider.isPremium)
            InkWell(
              onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const PaywallScreen())),
              borderRadius: BorderRadius.circular(16),
              child: Container(
                padding: EdgeInsets.all(isWide ? 18 : 13),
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
                    Icon(Icons.workspace_premium, color: Colors.white, size: isWide ? 32 : 24),
                    SizedBox(width: isWide ? 14 : 10),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            langProvider.tr('premiumBannerTitle'),
                            style: TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                              fontSize: isWide ? 17.5 : 14,
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            langProvider.tr('premiumBannerSub'),
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: isWide ? 14.5 : 12,
                            ),
                          ),
                        ],
                      ),
                    ),
                    Icon(Icons.arrow_forward_ios, color: Colors.white, size: isWide ? 18 : 14),
                  ],
                ),
              ),
            ),
          if (!subProvider.isPremium) SizedBox(height: isWide ? 18 : 14),

          // Quick Scan Hero Card with 3D Krishi AI Mascot
          InkWell(
            onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const ScanScreen())),
            borderRadius: BorderRadius.circular(16),
            child: Container(
              padding: EdgeInsets.all(isWide ? 20 : 14),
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
                    width: isWide ? 74 : 56,
                    height: isWide ? 74 : 56,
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
                  SizedBox(width: isWide ? 18 : 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Flexible(
                              child: Text(
                                langProvider.tr('heroScanTitle'),
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: isWide ? 20 : 16,
                                  color: AppColors.primaryGreen,
                                ),
                              ),
                            ),
                            const SizedBox(width: 8),
                            Container(
                              padding: EdgeInsets.symmetric(horizontal: isWide ? 10 : 6, vertical: isWide ? 3 : 1),
                              decoration: BoxDecoration(
                                color: AppColors.lightGreenBg,
                                borderRadius: BorderRadius.circular(6),
                              ),
                              child: Text(
                                isBn ? 'এআই বিশেষজ্ঞ' : 'AI Specialist',
                                style: TextStyle(
                                  fontSize: isWide ? 12 : 9.5,
                                  fontWeight: FontWeight.bold,
                                  color: AppColors.primaryGreen,
                                ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 4),
                        Text(
                          langProvider.tr('heroScanSub'),
                          style: TextStyle(
                            fontSize: isWide ? 15 : 12,
                            color: AppColors.mediumText,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Icon(Icons.arrow_forward_ios, size: isWide ? 18 : 14, color: AppColors.primaryGreen),
                ],
              ),
            ),
          ),
          SizedBox(height: isWide ? 22 : 16),

          // Quick Action Grid
          Text(
            langProvider.tr('mainServicesTitle'),
            style: TextStyle(
              fontSize: isWide ? 20 : 16,
              fontWeight: FontWeight.bold,
              color: AppColors.darkText,
            ),
          ),
          SizedBox(height: isWide ? 12 : 8),
          GridView.count(
            crossAxisCount: 3,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            mainAxisSpacing: isWide ? 14 : 10,
            crossAxisSpacing: isWide ? 14 : 10,
            childAspectRatio: isWide ? 1.85 : 1.05,
            children: [
              _buildFeatureTile(
                icon: Icons.smart_toy,
                title: langProvider.tr('serviceAiDoctor'),
                color: const Color(0xFFE8F5E9),
                iconColor: AppColors.primaryGreen,
                isWide: isWide,
                onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const AiChatScreen())),
              ),
              _buildFeatureTile(
                icon: Icons.calculate,
                title: langProvider.tr('serviceFertilizerCalc'),
                color: const Color(0xFFFFF8E1),
                iconColor: AppColors.gold,
                isWide: isWide,
                onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const FertilizerCalculatorScreen())),
              ),
              _buildFeatureTile(
                icon: Icons.storefront,
                title: langProvider.tr('serviceMarketPrice'),
                color: const Color(0xFFE1F5FE),
                iconColor: AppColors.skyBlue,
                isWide: isWide,
                onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const MarketPricesScreen())),
              ),
              _buildFeatureTile(
                icon: Icons.menu_book,
                title: langProvider.tr('serviceCropLibrary'),
                color: const Color(0xFFF3E5F5),
                iconColor: Colors.purple,
                isWide: isWide,
                onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const CropLibraryScreen())),
              ),
              _buildFeatureTile(
                icon: Icons.receipt_long,
                title: langProvider.tr('servicePrescriptions'),
                color: const Color(0xFFE0F2F1),
                iconColor: Colors.teal,
                isWide: isWide,
                onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const ScanHistoryScreen())),
              ),
              _buildFeatureTile(
                icon: Icons.workspace_premium,
                title: langProvider.tr('serviceBdappsPackages'),
                color: const Color(0xFFFFEBEE),
                iconColor: AppColors.coralRed,
                isWide: isWide,
                onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const PaywallScreen())),
              ),
            ],
          ),
          SizedBox(height: isWide ? 22 : 16),

          // Market Price Snapshot
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                langProvider.tr('todaysMarketTitle'),
                style: TextStyle(
                  fontSize: isWide ? 20 : 16,
                  fontWeight: FontWeight.bold,
                  color: AppColors.darkText,
                ),
              ),
              TextButton(
                onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const MarketPricesScreen())),
                child: Text(
                  langProvider.tr('viewAll'),
                  style: TextStyle(
                    color: AppColors.primaryGreen,
                    fontWeight: FontWeight.bold,
                    fontSize: isWide ? 15 : 13,
                  ),
                ),
              ),
            ],
          ),
          ...market.prices.take(3).map((p) => Card(
            margin: EdgeInsets.only(bottom: isWide ? 10 : 8),
            color: Colors.white.withOpacity(0.94),
            child: ListTile(
              dense: !isWide,
              contentPadding: EdgeInsets.symmetric(horizontal: isWide ? 20 : 14, vertical: isWide ? 6 : 2),
              leading: Icon(Icons.shopping_bag_outlined, color: AppColors.primaryGreen, size: isWide ? 28 : 22),
              title: Text(
                isBn ? p.nameBn : p.nameEn,
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: isWide ? 16.5 : 14),
              ),
              subtitle: Text(
                AppTranslations.translateCategory(p.category, isBn),
                style: TextStyle(fontSize: isWide ? 13 : 11),
              ),
              trailing: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    '৳${p.retailPrice.toInt()}${langProvider.tr('retailPerKg')}',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      color: AppColors.primaryGreen,
                      fontSize: isWide ? 15.5 : 13,
                    ),
                  ),
                  Text(
                    '${langProvider.tr('wholesalePerMaund')}${p.wholesalePrice.toInt()}${langProvider.tr('perMaund')}',
                    style: TextStyle(fontSize: isWide ? 12.5 : 10.5, color: AppColors.lightText),
                  ),
                ],
              ),
            ),
          )),
          const SizedBox(height: 50),
        ],
      ),
    );
  }

  Widget _buildFeatureTile({
    required IconData icon,
    required String title,
    required Color color,
    required Color iconColor,
    required bool isWide,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(14),
      child: Container(
        padding: EdgeInsets.all(isWide ? 14 : 8),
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
              padding: EdgeInsets.all(isWide ? 14 : 9),
              decoration: BoxDecoration(color: color, shape: BoxShape.circle),
              child: Icon(icon, color: iconColor, size: isWide ? 32 : 22),
            ),
            SizedBox(height: isWide ? 10 : 6),
            Text(
              title,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: isWide ? 16 : 12.5,
                fontWeight: FontWeight.bold,
                color: AppColors.darkText,
              ),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
          ],
        ),
      ),
    );
  }
}
