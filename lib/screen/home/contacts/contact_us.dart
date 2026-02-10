import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:school_app/extension/string_extension.dart';
import '../../../config/app_color.dart';
import '../../../extension/change_notifier.dart';

class ContactUsPage extends StatelessWidget {
  const ContactUsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final bool isDark = Provider.of<ThemeManager>(context).isDarkMode;

    return Scaffold(
      backgroundColor: isDark ? AppColor.backgroundColor : const Color(0xFFF8F9FA),
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 180,
            pinned: true,
            backgroundColor: isDark ? AppColor.backgroundColor : AppColor.primaryColor,
            elevation: 0,
            flexibleSpace: FlexibleSpaceBar(
              centerTitle: true,
              titlePadding: const EdgeInsets.only(bottom: 16),
              title:  Text(
                "Contact Us".tr,
                style: TextStyle(
                  color: AppColor.lightGold,
                  fontWeight: FontWeight.w900,
                  fontSize: 18,
                  letterSpacing: 2,
                ),
              ),
              background: Container(
                decoration: const BoxDecoration(gradient: BrandGradient.luxury),
                child: Stack(
                  children: [
                    const Align(
                      alignment: Alignment.bottomRight,
                      child: Padding(
                        padding: EdgeInsets.all(20),
                        child: Icon(Icons.contact_page, size: 120, color: Colors.white12),
                      ),
                    ),
                    Positioned(
                      top: -20,
                      left: -20,
                      child: Icon(Icons.call, size: 150, color: Colors.white.withValues(alpha: 0.05)),
                    ),
                  ],
                ),
              ),
            ),
            leading: IconButton(
              icon: const Icon(Icons.arrow_back_ios_new, color: AppColor.lightGold, size: 20),
              onPressed: () => Navigator.pop(context),
            ),
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _infoCard(
                    icon: Icons.business_rounded,
                    title: "Nanjing University Education Development Foundation".tr,
                    content: "163 Xianlin Road, Qixia District, Nanjing, Jiangsu Province, 210023".tr,
                    isDark: isDark,
                  ),
                  _infoCard(
                    icon: Icons.phone_android_rounded,
                    title: "Telephone".tr,
                    content: "(86) - 25-89686186",
                    isDark: isDark,
                  ),
                  _infoCard(
                    icon: Icons.alternate_email_rounded,
                    title: "E-mail".tr,
                    content: "foundation@nju.edu.cn",
                    isDark: isDark,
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

  Widget _infoCard({
    required IconData icon,
    required String title,
    required String content,
    required bool isDark,
  }) {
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
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: AppColor.accentGold, size: 24),
          const SizedBox(width: 15),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title,
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: isDark ? Colors.white : Colors.black,
                    )),
                const SizedBox(height: 8),
                Text(
                  content,
                  style: TextStyle(
                    fontSize: 13,
                    height: 1.5,
                    color: isDark ? Colors.white70 : Colors.black87,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}