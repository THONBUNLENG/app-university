import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:school_app/extension/string_extension.dart';
import '../../../config/app_color.dart';
import '../../../extension/change_notifier.dart';

class WaysOfGivingPage extends StatelessWidget {
  const WaysOfGivingPage({super.key});

  @override
  Widget build(BuildContext context) {
    final bool isDark = Provider.of<ThemeManager>(context).isDarkMode;

    return Scaffold(
      backgroundColor: isDark ? AppColor.backgroundColor : const Color(0xFFF8F9FA),
      body: CustomScrollView(
        slivers: [
          _buildHeader(context, isDark),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _sectionCard(
                    "Donation Channels".tr,
                    "The Nanjing University Education Development Foundation (NJUEDF) welcomes donations from individuals caring about education. Contributions range from small gifts to endowment funds, including cash, checks, bank drafts, stocks, real estate, and more.".tr,
                    isDark,
                    icon: Icons.wifi_channel_outlined,
                  ),
                  _sectionCard(
                    "Postal Remittance".tr,
                    "${"Beneficiary: Nanjing University Education Development Foundation".tr}\n"
                        "${"Address: Room 734, North Administration Building, Xianlin Campus, 163 Xianlin Avenue, Nanjing, 210023, China".tr}\n"
                        "${"Tel/Fax: +86-25-89686186".tr}\n"
                        "${"Email: foundation@nju.edu.cn".tr}",
                    isDark,
                    icon: Icons.local_post_office_outlined,
                  ),
                  _sectionCard(
                    "Wire Transfer Information".tr,
                    "Details for RMB, USD, HKD, CAD, and EUR are maintained by NJUEDF. Donors should confirm account info and SWIFT codes with the foundation before transfer.".tr,
                    isDark,
                    icon: Icons.account_balance_outlined,
                  ),
                  _sectionCard(
                    "Donor Recognition".tr,
                    "• Certificates of Appreciation\n• Named projects/buildings\n• Acknowledgement at exhibitions\n• Annual report listing\n• Bronze engraving (with consent)".tr,
                    isDark,
                    icon: Icons.workspace_premium_outlined,
                  ),
                  _sectionCard(
                    "Donation Management".tr,
                    "NJUEDF ensures all grants are earmarked and managed per agreement. Endowment fund investments and regular donations are handled through special funds with transparent administrative rules.".tr,
                    isDark,
                    icon: Icons.manage_accounts_outlined,
                  ),
                  const SizedBox(height: 40),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  SliverAppBar _buildHeader(BuildContext context, bool isDark) {
    return SliverAppBar(
      expandedHeight: 180,
      pinned: true,
      elevation: 0,
      backgroundColor: isDark ? AppColor.backgroundColor : AppColor.primaryColor,
      leading: IconButton(
        icon: const Icon(Icons.arrow_back_ios_new, color: AppColor.lightGold, size: 20),
        onPressed: () => Navigator.pop(context),
      ),
      flexibleSpace: FlexibleSpaceBar(
        centerTitle: true,
        titlePadding: const EdgeInsets.only(bottom: 16),
        title: Text(
          "Ways of Giving".tr,
          style: TextStyle(
            color: AppColor.lightGold,
            fontWeight: FontWeight.w900,
            fontSize: 16,
            letterSpacing: 1.5,
          ),
        ),
        background: Stack(
          fit: StackFit.expand,
          children: [
            Container(decoration: const BoxDecoration(gradient: BrandGradient.luxury)),
            const Align(
              alignment: Alignment.bottomRight,
              child: Padding(
                padding: EdgeInsets.all(20),
                child: Icon(Icons.volunteer_activism, size: 120, color: Colors.white10),
              ),
            ),
            Positioned(
              top: -10,
              left: -10,
              child: Icon(Icons.favorite_rounded, size: 100, color: Colors.white.withValues(alpha: 0.05)),
            ),
          ],
        ),
      ),
    );
  }

  Widget _sectionCard(String title, String content, bool isDark, {IconData? icon}) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 10),
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: isDark ? AppColor.surfaceColor : Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppColor.accentGold.withValues(alpha: 0.15)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha:isDark ? 0.3 : 0.05),
            blurRadius: 15,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              if (icon != null) ...[
                Icon(icon, color: AppColor.accentGold, size: 20),
                const SizedBox(width: 10),
              ],
              Expanded(
                child: Text(title,
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: isDark ? Colors.white : Colors.black,
                    )),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Text(content,
              style: TextStyle(
                fontSize: 13,
                height: 1.6,
                color: isDark ? Colors.white70 : Colors.black87,
              )),
        ],
      ),
    );
  }
}