import 'package:flutter/material.dart';

import '../../../config/app_color.dart';

class RecentActivityScreen extends StatelessWidget {
  const RecentActivityScreen({super.key});

  final Color backgroundDark = const Color(0xFF1B1B1B);
  final List<Color> brandGradient = const [
    Color(0xFF8B2682),
    Color(0xFF81005B),
    Color(0xFFFF005C),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: backgroundDark,
      appBar: AppBar(
        centerTitle: true,
        flexibleSpace: Container(
          decoration: const BoxDecoration(gradient: BrandGradient.luxury),
        ),
        title: const Text(
          "Recent Activity",
          style: TextStyle(
              color: AppColor.lightGold,
              fontWeight: FontWeight.bold,
              fontSize: 18,
              letterSpacing: 1.2
          ),
        ),
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new, color: AppColor.lightGold, size: 20),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: Container(
        height: double.infinity,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [brandGradient.first.withValues(alpha: 0.1), backgroundDark],
          ),
        ),
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildSummaryCard(),
              const SizedBox(height: 30),
              _buildSectionHeader("Today"),
              _buildActivityTile(
                context,
                device: "iPhone 15 Pro (This Device)",
                location: "Phnom Penh, Cambodia",
                time: "1 minute ago",
                icon: Icons.phone_iphone,
                ip: "192.168.1.45",
                browser: "Mobile App v2.4.0",
              ),
              _buildActivityTile(
                context,
                device: "Unknown Windows PC",
                location: "Tokyo, Japan",
                time: "2 hours ago",
                icon: Icons.laptop_windows,
                isWarning: true,
                ip: "203.0.113.195",
                browser: "Chrome v120.0.6",
              ),
              const SizedBox(height: 25),
              _buildSectionHeader("Yesterday"),
              _buildActivityTile(
                context,
                device: "MacBook Pro 16\"",
                location: "Phnom Penh, Cambodia",
                time: "Feb 01, 10:20 AM",
                icon: Icons.laptop_mac,
                ip: "110.235.12.8",
                browser: "Safari v17.2",
              ),
              const SizedBox(height: 40),
            ],
          ),
        ),
      ),
    );
  }
  Widget _buildSummaryCard() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.05),
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: Colors.white.withValues(alpha: 0.1)),
      ),
      child: Row(
        children: [
          const Icon(Icons.security_update_good_rounded, color: Colors.greenAccent, size: 40),
          const SizedBox(width: 15),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: const [
                Text("Security Status", style: TextStyle(color: Colors.white70, fontSize: 13)),
                Text("All activities are verified",
                    style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16)),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSectionHeader(String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 15, left: 5),
      child: Text(title, style: const TextStyle(color: Colors.white38, fontSize: 12, fontWeight: FontWeight.bold, letterSpacing: 1.2)),
    );
  }

  Widget _buildActivityTile(BuildContext context, {
    required String device,
    required String location,
    required String time,
    required IconData icon,
    bool isWarning = false,
    required String ip,
    required String browser,
  }) {
    return GestureDetector(
      onTap: () => _showActivityDetails(context, device, location, time, ip, browser),
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white.withValues(alpha: 0.04),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: isWarning ? Colors.orangeAccent.withValues(alpha: 0.3) : Colors.transparent),
        ),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: isWarning ? Colors.orangeAccent.withValues(alpha: 0.1) : brandGradient.last.withValues(alpha: 0.1),
                shape: BoxShape.circle,
              ),
              child: Icon(icon, color: isWarning ? Colors.orangeAccent : brandGradient.last, size: 22),
            ),
            const SizedBox(width: 15),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(device, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 15)),
                  const SizedBox(height: 2),
                  Text("$location • $time", style: TextStyle(color: Colors.white.withValues(alpha: 0.4), fontSize: 12)),
                ],
              ),
            ),
            const Icon(Icons.arrow_forward_ios_rounded, color: Colors.white24, size: 12),
          ],
        ),
      ),
    );
  }

  void _showActivityDetails(BuildContext context, String device, String loc, String time, String ip, String browser) {
    showModalBottomSheet(
      context: context,
      backgroundColor: const Color(0xFF2A1621),
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(25))),
      builder: (context) => Padding(
        padding: const EdgeInsets.all(25),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text("Activity Details", style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 20),
            _detailRow("Device", device),
            _detailRow("Location", loc),
            _detailRow("Time", time),
            _detailRow("IP Address", ip),
            _detailRow("Client", browser),
            const SizedBox(height: 20),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(backgroundColor: brandGradient.last, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12))),
                onPressed: () => Navigator.pop(context),
                child: const Text("OK", style: TextStyle(color: Colors.white)),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _detailRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: const TextStyle(color: Colors.white38)),
          Text(value, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w500)),
        ],
      ),
    );
  }
}