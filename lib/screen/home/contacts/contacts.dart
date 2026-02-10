import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:school_app/extension/string_extension.dart';
import 'package:school_app/screen/home/contacts/ways_of_giving.dart';
import '../../../config/app_color.dart';
import '../../../extension/change_notifier.dart';
import '../../home_profile/home_profile_screen/home_profile_screen.dart';
import 'contact_us.dart';
import 'learn_more.dart';

class Contacts extends StatefulWidget {
  const Contacts({super.key});

  @override
  State<Contacts> createState() => _ContactsState();
}

class _ContactsState extends State<Contacts> {
  final ScrollController _scrollController = ScrollController();
  final GlobalKey _whyGivingKey = GlobalKey();

  @override
  Widget build(BuildContext context) {
    final bool isDark = Provider.of<ThemeManager>(context).isDarkMode;

    return Scaffold(
      backgroundColor: isDark
          ? AppColor.backgroundColor
          : const Color(0xFFF8F9FA),
      body: CustomScrollView(
        controller: _scrollController,
        physics: const BouncingScrollPhysics(),
        slivers: [
          _buildMainHeader(),
          SliverToBoxAdapter(child: _buildNavigationMenu(isDark)),

          SliverToBoxAdapter(
            child: Container(
              key: _whyGivingKey,
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 25),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Why Giving".tr,
                        style: TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.w900,
                          color: isDark ? Colors.white : AppColor.primaryColor,
                          letterSpacing: 0.5,
                        ),
                      ),
                      const SizedBox(height: 5),
                      Container(
                        width: 50,
                        height: 4,
                        decoration: BoxDecoration(
                          color: AppColor.accentGold,
                          borderRadius: BorderRadius.circular(2),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 25),

                  _sectionText(
                    "Fundraising".tr,
                    "In the history of Nanjing University’s development, we have received great support both from governments and society. Adequate funding is the primary guarantee for the reform and building of a world-class university.".tr,
                    isDark,
                    icon: Icons.monetization_on_outlined,
                  ),
                  _sectionText(
                    "Student Cultivation".tr,
                    "NJUEDF is committed to creating scholarships and student aid, enabling students to participate in overseas exchanges and broaden their horizons to improve social and innovation skills.".tr,
                    isDark,
                    icon: Icons.school_outlined,
                  ),
                  _sectionText(
                    "Faculty Development".tr,
                    "By establishing research grants and talent support plans, the university attracts influential faculty and stimulates the vitality of the whole academic community.".tr,
                    isDark,
                    icon: Icons.groups_outlined,
                  ),
                  _sectionText(
                    "Subject Support".tr,
                    "Major breakthroughs in fundamental subjects require long-term support from alumni and friends to ensure the quality and depth of academic development.".tr,
                    isDark,
                    icon: Icons.biotech_outlined,
                  ),
                  _sectionText(
                    "Campus Construction".tr,
                    "To create an excellent working and learning environment across our Gulou, Pukou, and Xianlin campuses, campus construction remains a vital aspect of our fundraising.".tr,
                    isDark,
                    icon: Icons.account_balance_outlined,
                  ),

                  const SizedBox(height: 40),
                ],
              ),
            ),
          ),
          SliverToBoxAdapter(child: SizedBox(height: 400)),
        ],
      ),
    );
  }

  Widget _buildMainHeader() {
    return SliverAppBar(
      expandedHeight: 180.0,
      pinned: true,
      elevation: 0,
      backgroundColor: AppColor.primaryColor,

      iconTheme: const IconThemeData(color: AppColor.lightGold),

      leading: IconButton(
        icon: const Icon(Icons.arrow_back_ios_new, size: 20),
        onPressed: () {
          if (Navigator.canPop(context)) {
            Navigator.pop(context);
          } else {
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(
                builder: (context) => const HomeProfileScreen(),
              ),
            );
          }
        },
      ),

      flexibleSpace: FlexibleSpaceBar(
        centerTitle: true,
        titlePadding: const EdgeInsets.only(bottom: 16),

        title: Text(
          "Contacts".tr,
          style: TextStyle(
            color: AppColor.lightGold,
            fontWeight: FontWeight.w900,
            fontSize: 16,
            letterSpacing: 2,
          ),
        ),
        background: Stack(
          fit: StackFit.expand,
          children: [
            Container(
              decoration: const BoxDecoration(gradient: BrandGradient.luxury),
            ),
            Positioned(
              right: -20,
              top: -20,
              child: Icon(
                Icons.call,
                size: 150,
                color: Colors.white.withValues(alpha: 0.05),
              ),
            ),

            Positioned(
              left: -10,
              bottom: -10,
              child: Icon(
                Icons.contact_phone,
                size: 100,
                color: Colors.white.withValues(alpha: 0.03),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildNavigationMenu(bool isDark) {
    final List<Map<String, dynamic>> menuItems = [
      {"title": "Why Giving".tr, "isScroll": true, "key": _whyGivingKey},
      {"title": "Ways of Giving".tr, "page": const WaysOfGivingPage()},
      {"title": "Contact Us".tr, "page": const ContactUsPage()},
      {"title": "Learn More".tr, "page": const LearnMorePage()},
    ];

    return Container(
      height: 50,
      margin: const EdgeInsets.symmetric(vertical: 15),
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 15),
        itemCount: menuItems.length,
        itemBuilder: (context, index) {
          final item = menuItems[index];
          return Padding(
            padding: const EdgeInsets.only(right: 10),
            child: ActionChip(
              onPressed: () {
                if (item["isScroll"] == true &&
                    item["key"].currentContext != null) {
                  Scrollable.ensureVisible(
                    item["key"].currentContext!,
                    duration: const Duration(milliseconds: 600),
                    curve: Curves.easeInOut,
                  );
                } else {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => item["page"]),
                  );
                }
              },
              backgroundColor: isDark
                  ? AppColor.surfaceColor
                  : AppColor.primaryColor,
              label: Text(
                item["title"],
                style: TextStyle(
                  color: isDark ? AppColor.lightGold : Colors.white,
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                ),
              ),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
              ),
              elevation: 2,
            ),
          );
        },
      ),
    );
  }

  Widget _sectionText(
    String title,
    String content,
    bool isDark, {
    IconData? icon,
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
            color: Colors.black.withValues(alpha: isDark ? 0.3 : 0.05),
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
                child: Text(
                  title,
                  style: TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.bold,
                    color: isDark ? Colors.white : AppColor.primaryColor,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            content,
            style: TextStyle(
              fontSize: 14,
              height: 1.6,
              color: isDark ? Colors.white70 : Colors.black87,
            ),
          ),
        ],
      ),
    );
  }
}

class DummyPage extends StatelessWidget {
  const DummyPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(body: Center(child: Text("Dummy Page".tr)));
  }
}
