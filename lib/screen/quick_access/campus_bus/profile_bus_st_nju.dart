import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:school_app/extension/string_extension.dart';
import '../../../chat_bot/ai_chatbot_screen.dart';
import '../../../config/app_color.dart';
import '../../../extension/change_notifier.dart';
import '../../home/home_screen/change_language.dart';
import '../../home/home_screen/menu_screen/about_app.dart';
import '../../home/home_screen/menu_screen/how_to_use.dart';
import '../wallet/wallet_add_card.dart';

class ProfileBusStNju extends StatefulWidget {
  const ProfileBusStNju({super.key});

  @override
  State<ProfileBusStNju> createState() => _ProfileBusStNjuState();
}

class _ProfileBusStNjuState extends State<ProfileBusStNju> {
  bool _isNotificationOn = true;

  @override
  Widget build(BuildContext context) {
    final themeManager = Provider.of<ThemeManager>(context);
    final isDark = themeManager.isDarkMode;

    return Scaffold(
      backgroundColor: isDark
          ? AppColor.backgroundColor
          : const Color(0xFFFBFBFB),
      body: SingleChildScrollView(
        child: Column(
          children: [
            _buildProfileHeader(context, isDark),
            const SizedBox(height: 25),
            _buildQuickActions(context, isDark),
            const SizedBox(height: 25),
            _buildSettingsList(context, isDark, themeManager),
            const SizedBox(height: 100),
          ],
        ),
      ),
    );
  }

  Widget _buildProfileHeader(BuildContext context, bool isDark) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.only(
        top: MediaQuery.of(context).padding.top + 20,
        bottom: 50,
        left: 30,
        right: 30,
      ),
      decoration: BoxDecoration(
        gradient: BrandGradient.luxury,
        borderRadius: const BorderRadius.vertical(bottom: Radius.circular(45)),
        boxShadow: [
          BoxShadow(
            color: isDark
                ? Colors.black54
                : AppColor.primaryColor.withValues(alpha: 0.3),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(3),
            decoration: const BoxDecoration(
              color: AppColor.lightGold,
              shape: BoxShape.circle,
            ),
            child: const CircleAvatar(
              radius: 42,
              backgroundColor: Colors.white24,
              backgroundImage: NetworkImage(
                'https://scontent.fpnh19-1.fna.fbcdn.net/v/t39.30808-6/565256792_869820712368021_2775110481695495555_n.jpg?stp=dst-jpg_s206x206_tt6&_nc_cat=109&ccb=1-7&_nc_sid=fe5ecc&_nc_ohc=9N8jEe8PahYQ7kNvwFvGJmu&_nc_oc=Adkk_WpUkOWj4Ui2stlKEsmo-AWI4poyMWvl00h2xU2zyqQSQ9ixfBDB8PQIAvs63Jw&_nc_zt=23&_nc_ht=scontent.fpnh19-1.fna&_nc_gid=MerwkXMRUPHs1xizE_il8Q&oh=00_AftxvyfoojmX4FIZ8jk2Rwn38YGAGYaeOaMO8rZwIWT93g&oe=698605F5',
              ),
            ),
          ),
          const SizedBox(width: 20),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
             Text(
                "NJU Student".tr,
                style: TextStyle(
                  color: AppColor.lightGold,
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 0.5,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                "ID: 2026123456",
                style: TextStyle(
                  color: Colors.white.withValues(alpha: 0.7),
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildQuickActions(BuildContext context, bool isDark) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20),
      padding: const EdgeInsets.symmetric(vertical: 25, horizontal: 10),
      decoration: BoxDecoration(
        color: isDark ? AppColor.surfaceColor : Colors.white,
        borderRadius: BorderRadius.circular(30),
        border: Border.all(
          color: isDark ? Colors.white10 : AppColor.glassBorder,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: isDark ? 0.4 : 0.05),
            blurRadius: 15,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _actionIcon(
            context,
            Icons.account_balance_wallet_rounded,
            "Wallet".tr,
            Colors.orange,
            isDark,
            () => Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => WalletScreen(title: '')),
            ),
          ),
          _actionIcon(
            context,
            Icons.history_rounded,
            "History",
            Colors.blue,
            isDark,
            () => debugPrint("History Tapped"),
          ),
          _actionIcon(
            context,
            Icons.star_rounded,
            "Saved",
            Colors.redAccent,
            isDark,
            () => debugPrint("Saved Tapped"),
          ),
          _actionIcon(
            context,
            Icons.help_center_rounded,
            "Help",
            Colors.green,
            isDark,
            () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const NJUHowToUseScreen(),
                ),
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _actionIcon(
    BuildContext context,
    IconData icon,
    String label,
    Color color,
    bool isDark,
    VoidCallback onTap,
  ) {
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: color.withValues(alpha: 0.15),
              shape: BoxShape.circle,
            ),
            child: Icon(icon, color: color, size: 26),
          ),
          const SizedBox(height: 10),
          Text(
            label,
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.bold,
              letterSpacing: 0.3,
              color: isDark ? Colors.white70 : Colors.black87,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSettingsList(
    BuildContext context,
    bool isDark,
    ThemeManager themeManager,
  ) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20),
      decoration: BoxDecoration(
        color: isDark ? AppColor.surfaceColor : Colors.white,
        borderRadius: BorderRadius.circular(30),
        border: Border.all(
          color: isDark ? Colors.white10 : AppColor.glassBorder,
        ),
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(30),
        child: Column(
          children: [
            _settingsTile(
              icon: _isNotificationOn
                  ? Icons.notifications_active_rounded
                  : Icons.notifications_off_rounded,
              title: "Notifications",
              isDark: isDark,
              trailing: Switch(
                value: _isNotificationOn,
                activeThumbColor: AppColor.lightGold,
                onChanged: (val) => setState(() => _isNotificationOn = val),
              ),
              onTap: () =>
                  setState(() => _isNotificationOn = !_isNotificationOn),
            ),
            _settingsTile(
              icon: Icons.auto_awesome_outlined,
              title: "FAQ",
              isDark: isDark,
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const AiChatbotScreen(),
                  ),
                );
              },
            ),
            _settingsTile(
              icon: Icons.language_rounded,
              title: "Language",
              isDark: isDark,
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const ChangeLanguageScreen(),
                  ),
                );
              },
            ),
            _settingsTile(
              icon: Icons.info_outline_rounded,
              title: "About NJU Shuttle",
              isDark: isDark,
              isLast: true,
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const AboutScreen()),
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _settingsTile({
    required IconData icon,
    required String title,
    required bool isDark,
    required VoidCallback onTap,
    Widget? trailing,
    bool isLast = false,
  }) {
    return ListTile(
      onTap: onTap,
      leading: Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: isDark
              ? AppColor.lightGold.withValues(alpha: 0.1)
              : AppColor.primaryColor.withValues(alpha: 0.1),
          borderRadius: BorderRadius.circular(10),
        ),
        child: Icon(
          icon,
          color: isDark ? AppColor.lightGold : AppColor.primaryColor,
          size: 22,
        ),
      ),
      title: Text(
        title.tr,
        style: TextStyle(
          fontSize: 15,
          fontWeight: FontWeight.w600,
          color: isDark ? Colors.white.withValues(alpha: 0.9) : Colors.black87,
        ),
      ),
      trailing:
          trailing ??
          const Icon(Icons.chevron_right_rounded, size: 22, color: Colors.grey),
      shape: isLast
          ? null
          : Border(
              bottom: BorderSide(
                color: isDark ? Colors.white10 : Colors.black12,
              ),
            ),
    );
  }
}
