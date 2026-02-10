import 'package:flutter/material.dart';

import '../../../../config/app_color.dart';
import '../../../../sever_url_and_list/list_how_to.dart';

class NJUHowToUseScreen extends StatefulWidget {
  const NJUHowToUseScreen({super.key});

  @override
  State<NJUHowToUseScreen> createState() => _NJUHowToUseScreenState();
}

class _NJUHowToUseScreenState extends State<NJUHowToUseScreen> {
  final PageController _pageController = PageController();
  int _currentPage = 0;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.darkBg,
      appBar: AppBar(
        centerTitle: true,
        flexibleSpace: Container(
          decoration: const BoxDecoration(gradient: BrandGradient.luxury),
        ),
        title: const Text(
          "HOW TO USE",
          style: TextStyle(
              color: AppColor.lightGold,
              fontWeight: FontWeight.bold,
              fontSize: 18,
              letterSpacing: 2.0),
        ),
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.close, color: AppColor.lightGold),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: Column(
        children: [
          Expanded(
            child: PageView.builder(
              controller: _pageController,
              onPageChanged: (index) => setState(() => _currentPage = index),
              itemCount: guideData.length,
              itemBuilder: (context, index) {
                return _buildPage(guideData[index]);
              },
            ),
          ),
          _buildBottomControls(),
        ],
      ),
    );
  }

  Widget _buildPage(Map<String, String> data) {
    return Padding(
      padding: const EdgeInsets.all(40.0),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            padding: const EdgeInsets.all(30),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(color: AppColor.lightGold, width: 2),
              boxShadow: [
                BoxShadow(
                  color: AppColor.lightGold.withValues(alpha: 0.2),
                  blurRadius: 20,
                  spreadRadius: 5,
                )
              ],
            ),
            child: Icon(
              _getIcon(data['icon']!),
              size: 80,
              color: AppColor.lightGold,
            ),
          ),
          const SizedBox(height: 50),
          Text(
            data['title']!,
            textAlign: TextAlign.center,
            style: const TextStyle(
              color: AppColor.lightGold,
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 20),
          Text(
            data['desc']!,
            textAlign: TextAlign.center,
            style: TextStyle(
              color: Colors.white.withValues(alpha: 0.7),
              fontSize: 16,
              height: 1.5,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBottomControls() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(30, 0, 30, 50),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: List.generate(
              guideData.length,
                  (index) => Container(
                margin: const EdgeInsets.only(right: 8),
                height: 8,
                width: _currentPage == index ? 24 : 8,
                decoration: BoxDecoration(
                  color: _currentPage == index ? AppColor.lightGold : Colors.grey[800],
                  borderRadius: BorderRadius.circular(4),
                ),
              ),
            ),
          ),
          // Action Button
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColor.lightGold,
              foregroundColor: Colors.black,
              padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 15),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
            ),
            onPressed: () {
              if (_currentPage < guideData.length - 1) {
                _pageController.nextPage(
                  duration: const Duration(milliseconds: 300),
                  curve: Curves.easeInOut,
                );
              } else {
                Navigator.pop(context);
              }
            },
            child: Text(
              _currentPage == guideData.length - 1 ? "GET STARTED" : "NEXT",
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
          ),
        ],
      ),
    );
  }

  IconData _getIcon(String name) {
    switch (name) {
      case 'school': return Icons.school_outlined;
      case 'qr_code_2': return Icons.qr_code_2_rounded;
      case 'account_balance_wallet': return Icons.account_balance_wallet_outlined;
      case 'bus_alert': return Icons.directions_bus_filled_outlined;
      default: return Icons.help_outline;
    }
  }
}