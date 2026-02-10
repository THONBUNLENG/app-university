import 'package:flutter/material.dart';
import 'package:school_app/extension/string_extension.dart';

import '../../../config/app_color.dart';


class UsageHistoryPage extends StatelessWidget {
  const UsageHistoryPage({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, dynamic>> historyData = [
      {
        'date': 'Feb 05, 2026',
        'type': 'Electricity'.tr,
        'amount': '\$15.30',
        'icon': Icons.bolt,
        'color': const Color(0xFF76FF03),
      },
      {
        'date': 'Jan 28, 2026',
        'type': 'Water'.tr,
        'amount': '\$8.10',
        'icon': Icons.water_drop,
        'color': const Color(0xFF00E5FF),
      },
      {
        'date': 'Jan 20, 2026',
        'type': 'Gas'.tr,
        'amount': '\$12.40',
        'icon': Icons.local_fire_department,
        'color': const Color(0xFFFFAB40),
      },
      {
        'date': 'Jan 15, 2026',
        'type': 'Electricity',
        'amount': '\$22.00',
        'icon': Icons.bolt,
        'color': const Color(0xFF76FF03),
      },
      {
        'date': 'Jan 05, 2026',
        'type': 'Water',
        'amount': '\$5.50',
        'icon': Icons.water_drop,
        'color': const Color(0xFF00E5FF),
      },
      {
        'date': 'Dec 28, 2025',
        'type': 'Gas',
        'amount': '\$10.20',
        'icon': Icons.local_fire_department,
        'color': const Color(0xFFFFAB40),
      },
    ];

    return Scaffold(
      backgroundColor: const Color(0xFF0F172A),
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(
            Icons.arrow_back_ios_new,
            color: AppColor.lightGold,
            size: 20,
          ),
          onPressed: () {
            Navigator.of(context).pop();
          },
        ),
        flexibleSpace: Container(
          decoration: const BoxDecoration(gradient: BrandGradient.luxury),
        ),
        elevation: 0,
        title:  Text(
          'Usage History'.tr,
          style: TextStyle(
            color: AppColor.lightGold,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
        iconTheme: const IconThemeData(color: AppColor.lightGold),
      ),
      body: Column(
        children: [
          _buildTotalSummaryCard(),
      Padding(
            padding: EdgeInsets.symmetric(horizontal: 20, vertical: 15),
            child: Row(
              children: [
                Icon(
                  Icons.receipt_long_outlined,
                  color: Color(0xFFFFD700),
                  size: 18,
                ),
                SizedBox(width: 8),
                Text(
                  'Recent Transactions'.tr,
                  style: TextStyle(
                    color: Colors.white70,
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 15),
              physics: const BouncingScrollPhysics(),
              itemCount: historyData.length,
              itemBuilder: (context, index) {
                if (index == historyData.length - 1) {
                  return Column(
                    children: [
                      _buildHistoryItem(historyData[index]),
                      const SizedBox(height: 100),
                    ],
                  );
                }
                return _buildHistoryItem(historyData[index]);
              },
            ),
          ),
        ],
      ),

      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {
          _showDownloadToast(context);
        },
        backgroundColor: const Color(0xFFFFD700),
        elevation: 8,
        icon: const Icon(Icons.picture_as_pdf_rounded, color: Colors.black),
        label:  Text(
          "Download Statement".tr,
          style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
        ),
      ),
    );
  }

  Widget _buildTotalSummaryCard() {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.all(15),
      padding: const EdgeInsets.all(25),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFF1E293B), Color(0xFF0F172A)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(30),
        border: Border.all(color: Colors.white.withValues(alpha: 0.1)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.3),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Stack(
        children: [
          Positioned(
            right: -15,
            bottom: -15,
            child: Icon(
              Icons.analytics_outlined,
              size: 110,
              color: Colors.white.withValues(alpha: 0.03),
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
            Text(
                'Total Spent This Month'.tr,
                style: TextStyle(color: Colors.white60, fontSize: 13),
              ),
              const SizedBox(height: 12),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    '\$35.80',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 38,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 8,
                    ),
                    decoration: BoxDecoration(
                      color: const Color(0xFF76FF03).withValues(alpha: 0.15),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: const Row(
                      children: [
                        Icon(
                          Icons.trending_up,
                          color: Color(0xFF76FF03),
                          size: 16,
                        ),
                        SizedBox(width: 5),
                        Text(
                          '12%',
                          style: TextStyle(
                            color: Color(0xFF76FF03),
                            fontSize: 14,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildHistoryItem(Map<String, dynamic> item) {
    return Container(
      margin: const EdgeInsets.only(bottom: 15),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.05),
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: Colors.white.withValues(alpha: 0.05)),
      ),
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 20,
          vertical: 10,
        ),
        leading: Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: (item['color'] as Color).withValues(alpha: 0.15),
            shape: BoxShape.circle,
            boxShadow: [
              BoxShadow(
                color: (item['color'] as Color).withValues(alpha: 0.2),
                blurRadius: 10,
                spreadRadius: 1,
              ),
            ],
          ),
          child: Icon(item['icon'], color: item['color'], size: 24),
        ),
        title: Text(
          item['type'],
          style: const TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 16,
            color: Colors.white,
          ),
        ),
        subtitle: Text(
          item['date'],
          style: const TextStyle(color: Colors.white38, fontSize: 12),
        ),
        trailing: Text(
          item['amount'],
          style: TextStyle(
            fontWeight: FontWeight.w900,
            fontSize: 18,
            color: item['color'],
          ),
        ),
      ),
    );
  }

  void _showDownloadToast(BuildContext context) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content:  Row(
          children: [
            Icon(Icons.cloud_download, color: Colors.white),
            SizedBox(width: 10),
            Text("Preparing your statement...".tr),
          ],
        ),
        backgroundColor: Colors.blueGrey[900],
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      ),
    );
  }
}
