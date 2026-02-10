import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:school_app/config/app_color.dart';
import 'package:school_app/extension/string_extension.dart';
import 'package:school_app/screen/home/home_screen/main_holder.dart';
import 'package:shimmer/shimmer.dart';
import '../../../extension/change_notifier.dart';
import '../../../sever_url_and_list/list_man_screen.dart';
import '../../../sever_url_and_list/list_new.dart';
import '../../campus_life/canteen/menu_screen.dart';
import '../../campus_life/library_screen.dart';
import '../../campus_life/timetable_screen.dart';
import '../../campus_life/wifi_screen.dart';
import '../setting_acc/setting.dart';
import 'list_item.dart';
class ManScreenUser extends StatefulWidget {
  const ManScreenUser({super.key});

  @override
  State<ManScreenUser> createState() => _ManScreenUserState();
}

class _ManScreenUserState extends State<ManScreenUser> {
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _fetchNews();
  }

  Future<void> _fetchNews() async {
    setState(() => _isLoading = true);
    await Future.delayed(const Duration(seconds: 2));
    if (mounted) setState(() => _isLoading = false);
  }

  @override
  Widget build(BuildContext context) {
    final themeManager = Provider.of<ThemeManager>(context);
    final bool isDarkMode = themeManager.isDarkMode;

    final Color bgColor = isDarkMode
        ? const Color(0xFF121212)
        : const Color(0xFFF8F9FA);
    final Color textColor = isDarkMode ? Colors.white : Colors.black87;
    final Color cardColor = isDarkMode ? const Color(0xFF1E1E1E) : Colors.white;

    return Scaffold(
      backgroundColor: bgColor,
      body: RefreshIndicator(
        color: AppColor.accentGold,
        onRefresh: _fetchNews,
        child: CustomScrollView(
          physics: const BouncingScrollPhysics(
            parent: AlwaysScrollableScrollPhysics(),
          ),
          slivers: [
            _buildSliverAppBar(isDarkMode),
            SliverToBoxAdapter(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildOrientationBanner(),
                  _section("Campus Life", textColor),
                  _campusLife(context, isDarkMode),
                  _section("Quick Access", textColor),
                  _quickAccess(textColor),
                  _section("Announcements", textColor),
                  _announcements(context, cardColor, textColor),
                  _section("News Updates", textColor),
                ],
              ),
            ),
            _isLoading
                ? _buildSliverShimmer(isDarkMode)
                : _buildSliverNewsList(newsList, cardColor, textColor),
            const SliverToBoxAdapter(child: SizedBox(height: 50)),
          ],
        ),
      ),
    );
  }
  // kbal ler
  Widget _buildSliverAppBar(bool isDarkMode) {
    return SliverAppBar(
      pinned: true,
      expandedHeight: 80.0,
      elevation: 0,

      flexibleSpace: Container(
        decoration: const BoxDecoration(gradient: BrandGradient.luxury),
      ),
      centerTitle: true,
      title: const Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            '南京大學',
            style: TextStyle(
              color: AppColor.lightGold,
              fontWeight: FontWeight.bold,
              fontSize: 20,
              fontFamily: 'MaoTi',
              letterSpacing: 4,
            ),
          ),
          Text(
            'NANJING UNIVERSITY',
            style: TextStyle(
              color: Colors.white60,
              fontSize: 9,
              fontWeight: FontWeight.w900,
              letterSpacing: 1.5,
            ),
          ),
        ],
      ),
      leading: IconButton(
        icon: const Icon(
          Icons.arrow_back_ios_new,
          color: AppColor.lightGold,
          size: 20,
        ),
        onPressed: () => Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => MainHolder()),
        ),
      ),
      actions: [
        IconButton(
          icon: Icon(
            isDarkMode ? Icons.settings_rounded : Icons.settings_outlined,
            color: AppColor.lightGold,
            size: 22,
          ),
          onPressed: () => Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const SettingApp()),
          ),
        ),
        const SizedBox(width: 8),
      ],
    );
  }

  Widget _section(String title, Color color) => Padding(
    padding: const EdgeInsets.fromLTRB(20, 25, 20, 12),
    child: Text(
      title.tr,
      maxLines: 1,
      overflow: TextOverflow.ellipsis,
      style: TextStyle(
        fontSize: 17,
        fontWeight: FontWeight.bold,
        color: color,
        letterSpacing: 0.5,
      ),
    ),
  );

  Widget _buildOrientationBanner() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      height: 160,
      width: double.infinity,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: AppColor.primaryColor.withValues(alpha: 0.3),
            blurRadius: 15,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(20),
        child: Stack(
          children: [
            Positioned.fill(
              child: Image.network(
                'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRdsOIJUDcOO-aFL5tI1gkHbLxQATi6njP-VA&s',
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) => Container(
                  color: AppColor.primaryColor,
                  child: const Icon(Icons.broken_image, color: Colors.white24, size: 50),
                ),
              ),
            ),
            Positioned.fill(
              child: Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.centerLeft,
                    end: Alignment.centerRight,
                    colors: [
                      AppColor.primaryColor.withValues(alpha: 0.95),
                      AppColor.primaryColor.withValues(alpha: 0.4),
                    ],
                  ),
                ),
              ),
            ),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 25, vertical: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                    decoration: BoxDecoration(
                      color: AppColor.lightGold.withValues(alpha: 0.2),
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(
                        color: AppColor.lightGold.withValues(alpha: 0.4),
                      ),
                    ),
                    child:  Text(
                      "ADMISSION 2026".tr,
                      style: TextStyle(
                        color: AppColor.lightGold,
                        fontSize: 10,
                        fontWeight: FontWeight.w900,
                        letterSpacing: 1.0,
                      ),
                    ),
                  ),

                  const SizedBox(height: 12),
               Text(
                    "Orientation Day".tr,
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 22,
                      fontWeight: FontWeight.w900,
                      height: 1.1,
                    ),
                  ),

                Text(
                    "Complete guide for new NJU students".tr,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      color: Colors.white70,
                      fontSize: 13,
                      fontWeight: FontWeight.w500,
                    ),
                  ),

                  const Spacer(),


                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                     Text(
                        "Learn More".tr,
                        style: TextStyle(
                          color: AppColor.lightGold,
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(width: 5),
                      Icon(
                        Icons.arrow_forward_ios_rounded,
                        color: AppColor.lightGold.withValues(alpha: 0.8),
                        size: 10,
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _campusLife(BuildContext context, bool isDark) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          LifeItem(
            icon: Icons.access_time,
            label: "timetable".tr,
            isDark: isDark,
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const NanjingTimetable(
                    url:
                        'https://hwxy.nju.edu.cn/English/Academics/AcademicCalendar/Timetables/index.html',
                  ),
                ),
              );
            },
          ),
          LifeItem(
            icon: Icons.restaurant,
            label: "canteen".tr,
            isDark: isDark,
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const MenuScreen()),
              );
            },
          ),
          LifeItem(
            icon: Icons.book,
            label: "library".tr,
            isDark: isDark,
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const NanjingLibrary(
                    url: 'https://njunju.nju.edu.cn/EN/5073/list.htm',
                  ),
                ),
              );
            },
          ),
          LifeItem(
            icon: Icons.wifi,
            label: "WiFi".tr,
            isDark: isDark,
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const NanjingWifi(
                    url:
                        'https://stuex.nju.edu.cn/en_/NJUAPPwSingleSignwonAccount/list.htm',
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _quickAccess(Color textColor) {
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      padding: const EdgeInsets.symmetric(horizontal: 20),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 5,
        mainAxisSpacing: 10,
        crossAxisSpacing: 10,
        childAspectRatio: 0.8,
      ),
      itemCount: itemsList.length,
      itemBuilder: (context, i) {
        final item = itemsList[i];

        final String label = item['label']?.toString() ?? '';

        return GestureDetector(
          onTap: () {
            if (item['page'] != null) {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => item['page']),
              );
            }
          },
          child: Column(
            children: [
              CircleAvatar(
                radius: 22,
                backgroundColor: (item['color'] as Color).withValues(
                  alpha: 0.1,
                ),
                child: Icon(item['icon'] as IconData?, color: item['color'], size: 20),
              ),
              const SizedBox(height: 4),
              Text(
                label.tr,
                textAlign: TextAlign.center,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(fontSize: 9, color: textColor),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _announcements(
      BuildContext context,
      Color cardColor,
      Color textColor,
      ) {
    if (announcementData.isEmpty) return const SizedBox.shrink();

    return SizedBox(
      height: 110,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 5),
        physics: const BouncingScrollPhysics(),
        itemCount: announcementData.length,
        itemBuilder: (context, index) {
          final item = announcementData[index];
          final String title = item['text'] ?? 'No Title';
          final bool isImportant = item['important'] ?? false;
          final String imgUrl = item['image'] ?? '';

          return Container(
            width: 280,
            margin: const EdgeInsets.only(right: 12),
            child: AnnouncementCard(
              text: title,
              important: isImportant,
              imageUrl: imgUrl,
              cardColor: cardColor,
              textColor: textColor,
            ),
          );
        },
      ),
    );
  }

  Widget _buildSliverNewsList(
    List<News> list,
    Color cardColor,
    Color textColor,
  ) {
    return SliverToBoxAdapter(
      child: SizedBox(
        height: 260,
        child: ListView.builder(
          scrollDirection: Axis.horizontal,
          padding: const EdgeInsets.symmetric(horizontal: 20),
          itemCount: list.length,
          itemBuilder: (context, index) => Container(
            width: 280,
            margin: const EdgeInsets.only(right: 15),
            child: Card(
              color: cardColor,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(15),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  ClipRRect(
                    borderRadius: const BorderRadius.vertical(
                      top: Radius.circular(15),
                    ),
                    child: Image.network(
                      list[index].image,
                      height: 140,
                      width: double.infinity,
                      fit: BoxFit.cover,
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(12),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          list[index].category,
                          style: const TextStyle(
                            color: AppColor.primaryColor,
                            fontWeight: FontWeight.bold,
                            fontSize: 10,
                          ),
                        ),
                        Text(
                          list[index].title,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            color: textColor,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildSliverShimmer(bool isDark) {
    return SliverToBoxAdapter(
      child: Shimmer.fromColors(
        baseColor: isDark ? Colors.grey[800]! : Colors.grey[300]!,
        highlightColor: isDark ? Colors.grey[700]! : Colors.grey[100]!,
        child: Container(
          height: 200,
          margin: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(15),
          ),
        ),
      ),
    );
  }
}
