import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:school_app/chat_bot/ai_chatbot_screen.dart';
import 'dart:math' as math;
import 'package:school_app/config/app_color.dart';
import 'package:school_app/extension/string_extension.dart';
import '../topup/net_topup_page.dart';
import 'glow_painter.dart';
import 'history_electricity.dart';


class ElectricityPage extends StatefulWidget {
  const ElectricityPage({super.key});

  @override
  State<ElectricityPage> createState() => _UtilityDashboardState();
}

class _UtilityDashboardState extends State<ElectricityPage> {
  final PageController _pageController = PageController(initialPage: 1);
  int _currentPage = 1;

  final List<Map<String, dynamic>> _utilities = [
    {
      'title': 'NJU Water Service'.tr,
      'label': 'Total Usage'.tr,
      'value': 12.8,
      'unit': 'm³',
      'color': const Color(0xFF00E5FF),
      'balance': '\$45.20',
      'monthly': '\$8.10',
    },
    {
      'title': 'NJU Electricity Service'.tr,
      'label': 'Total Usage'.tr,
      'value': 23.5,
      'unit': 'kWh',
      'color': const Color(0xFF76FF03),
      'balance': '\$88.75',
      'monthly': '\$15.30',
    },
    {
      'title': 'NJU Gas Service'.tr,
      'label': 'Total Usage'.tr,
      'value': 5.2,
      'unit': 'm³',
      'color': const Color(0xFFFFAB40),
      'balance': '\$120.00',
      'monthly': '\$12.40',
    },
  ];

  @override
  Widget build(BuildContext context) {
    final Color currentThemeColor = _utilities[_currentPage]['color'];

    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        flexibleSpace: Container(
          decoration: const BoxDecoration(gradient: BrandGradient.luxury),
        ),
        elevation: 0,
        centerTitle: true,
        title: AnimatedSwitcher(
          duration: const Duration(milliseconds: 500),
          transitionBuilder: (Widget child, Animation<double> animation) {
            return FadeTransition(
              opacity: animation,
              child: SlideTransition(
                position: animation.drive(
                  Tween(begin: const Offset(0.0, 0.5), end: Offset.zero),
                ),
                child: child,
              ),
            );
          },
          child: Text(
            _utilities[_currentPage]['title'].toString().tr,
            key: ValueKey(_currentPage),
            style: const TextStyle(
              color: AppColor.lightGold,
              fontSize: 18,
              fontWeight: FontWeight.bold,
              letterSpacing: 1.1,
            ),
          ),
        ),
        leading: IconButton(
          icon: const Icon(
            Icons.arrow_back_ios_new,
            color: AppColor.lightGold,
            size: 20,
          ),
          onPressed: () => Navigator.of(context).pop(),
        ),
      ),
      body: Container(
        width: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [Color(0xFF0F172A), Color(0xFF1E293B)],
          ),
        ),
        child: Column(
          children: [
            const SizedBox(height: kToolbarHeight + 40),
            Expanded(
              child: PageView.builder(
                controller: _pageController,
                onPageChanged: (index) {
                  setState(() => _currentPage = index);
                  HapticFeedback.lightImpact();
                },
                itemCount: _utilities.length,
                itemBuilder: (context, index) {
                  return UtilityPageContent(data: _utilities[index]);
                },
              ),
            ),
            const SizedBox(height: 10),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(
                _utilities.length,
                (index) => _dot(index == _currentPage),
              ),
            ),
            const SizedBox(height: 30),
            _buildBottomStatus(currentThemeColor),
            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }

  Widget _dot(bool active) => AnimatedContainer(
    duration: const Duration(milliseconds: 300),
    margin: const EdgeInsets.symmetric(horizontal: 4),
    width: active ? 22 : 6,
    height: 6,
    decoration: BoxDecoration(
      borderRadius: BorderRadius.circular(3),
      color: active
          ? const Color(0xFFFFD700)
          : Colors.white.withValues(alpha: 0.2),
    ),
  );

  Widget _buildBottomStatus(Color primaryColor) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 40),
      padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 24),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            primaryColor.withValues(alpha: 0.12),
            primaryColor.withValues(alpha: 0.02),
          ],
        ),
        borderRadius: BorderRadius.circular(30),
        border: Border.all(
          color: AppColor.lightGold.withValues(alpha: 0.3),
          width: 1.0,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.3),
            blurRadius: 12,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          const SizedBox(
            width: 14,
            height: 14,
            child: CircularProgressIndicator(
              strokeWidth: 2.0,
              color: AppColor.lightGold,
            ),
          ),
          const SizedBox(width: 14),
          RichText(
            text: TextSpan(
              style: const TextStyle(
                fontSize: 12,
                color: Colors.white70,
                letterSpacing: 0.5,
              ),
              children:  [
                TextSpan(text: 'Status:'.tr),
                TextSpan(
                  text: 'Processing Real-time Data...'.tr,
                  style: TextStyle(
                    color: AppColor.lightGold,
                    fontWeight: FontWeight.w600,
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

class UtilityPageContent extends StatefulWidget {
  final Map<String, dynamic> data;

  const UtilityPageContent({super.key, required this.data});

  @override
  State<UtilityPageContent> createState() => _UtilityPageContentState();
}

class _UtilityPageContentState extends State<UtilityPageContent>
    with TickerProviderStateMixin {
  late AnimationController _progressController;
  late AnimationController _rotationController;
  bool _showCurrency = false;

  @override
  void initState() {
    super.initState();
    _progressController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1500),
    );
    _rotationController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 5),
    )..repeat();
    _progressController.forward();
  }

  @override
  void didUpdateWidget(UtilityPageContent oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.data['title'] != widget.data['title']) {
      _progressController.reset();
      _progressController.forward();
    }
  }

  @override
  void dispose() {
    _progressController.dispose();
    _rotationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      physics: const BouncingScrollPhysics(),
      child: Column(
        children: [
          const SizedBox(height: 20),
          GestureDetector(
            onTap: () {
              setState(() => _showCurrency = !_showCurrency);
              HapticFeedback.mediumImpact();
            },
            child: AnimatedBuilder(
              animation: Listenable.merge([
                _progressController,
                _rotationController,
              ]),
              builder: (context, child) {
                return SizedBox(
                  width: 240,
                  height: 240,
                  child: CustomPaint(
                    painter: GlowPainter(
                      progress: _progressController.value * 0.75,
                      color: widget.data['color'],
                      rotationAngle: _rotationController.value * 2 * math.pi,
                    ),
                    child: Center(
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            _showCurrency
                                ? "Estimated Cost".tr
                                : widget.data['label'],
                            style: const TextStyle(
                              color: Colors.white54,
                              fontSize: 14,
                            ),
                          ),
                          Text(
                            _showCurrency
                                ? "\$${(widget.data['value'] * 0.65 * _progressController.value).toStringAsFixed(2)}"
                                : (widget.data['value'] *
                                          _progressController.value)
                                      .toStringAsFixed(1),
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 50,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          Text(
                            _showCurrency ? "USD" : widget.data['unit'],
                            style: const TextStyle(
                              color: Colors.white70,
                              fontSize: 18,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
          const SizedBox(height: 50),
          _buildInfoCard(),
          _buildWeeklyGraph(widget.data['color']),
        ],
      ),
    );
  }

  Widget _buildInfoCard() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 24),
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.05),
        borderRadius: BorderRadius.circular(28),
        border: Border.all(color: Colors.white.withValues(alpha: 0.1)),
      ),
      child: Column(
        children: [
          Row(
            children: [
              Expanded(
                child: _buildStatItem('This Month'.tr, widget.data['monthly'.tr]),
              ),
              Container(width: 1, height: 40, color: Colors.white10),
              Expanded(
                child: _buildStatItem('Balance'.tr, widget.data['balance'.tr]),
              ),
            ],
          ),
          const SizedBox(height: 30),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _buildActionIcon(
                Icons.account_balance_wallet_outlined,
                'Top Up'.tr,
                () {
                  Navigator.push(context, MaterialPageRoute(builder: (context)=>TopUpWallet()));
                },
              ),
              _buildActionIcon(Icons.analytics_outlined, 'History'.tr, () {
                Navigator.push(context, MaterialPageRoute(builder: (context)=> UsageHistoryPage() ));
              }),
              _buildActionIcon(Icons.headset_mic_outlined, 'Help'.tr, () {
                Navigator.push(context, MaterialPageRoute(builder: (context)=>AiChatbotScreen()));
              }),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildWeeklyGraph(Color color) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.05),
        borderRadius: BorderRadius.circular(28),
        border: Border.all(color: Colors.white.withValues(alpha: 0.1)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Weekly Consumption".tr,
            style: TextStyle(
              color: Colors.white70,
              fontSize: 14,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 20),
          SizedBox(
            height: 80,
            width: double.infinity,
            child: CustomPaint(painter: LineGraphPainter(color: color)),
          ),
          const SizedBox(height: 10),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: ["M", "T", "W", "T", "F", "S", "S"]
                .map(
                  (d) => Text(
                    d,
                    style: const TextStyle(color: Colors.white38, fontSize: 10),
                  ),
                )
                .toList(),
          ),
        ],
      ),
    );
  }

  Widget _buildStatItem(String label, String value) {
    return Column(
      children: [
        Text(
          label,
          style: const TextStyle(color: Colors.white38, fontSize: 12),
        ),
        const SizedBox(height: 8),
        Text(
          value,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 22,
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    );
  }

  Widget _buildActionIcon(IconData icon, String label, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.08),
              shape: BoxShape.circle,
              border: Border.all(
                color: AppColor.lightGold.withValues(alpha: 0.2),
                width: 1.5,
              ),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.1),
                  blurRadius: 8,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: Icon(icon, color: AppColor.lightGold, size: 26),
          ),
          const SizedBox(height: 10),
          Text(
            label,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 12,
              fontWeight: FontWeight.w500,
              letterSpacing: 0.3,
            ),
          ),
        ],
      ),
    );
  }
}
