import 'package:flutter/material.dart';
import '../../../ widget/loading.dart';
import '../../../config/app_color.dart';

class DeviceManagementScreen extends StatefulWidget {
  const DeviceManagementScreen({super.key});

  @override
  State<DeviceManagementScreen> createState() => _DeviceManagementScreenState();
}

class _DeviceManagementScreenState extends State<DeviceManagementScreen> {
  final Color backgroundDark = const Color(0xFF1B1B1B);
  final List<Color> brandGradient = const [
    Color(0xFF8B2682),
    Color(0xFF81005B),
    Color(0xFFFF005C),
  ];

  final List<Map<String, dynamic>> _otherDevices = [
    {"id": "1", "name": "MacBook Pro 16\"", "loc": "Tokyo, Japan", "time": "2 hours ago", "icon": Icons.laptop_mac},
    {"id": "2", "name": "iPad Air", "loc": "Phnom Penh, Cambodia", "time": "Jan 28, 2026", "icon": Icons.tablet_mac},
  ];

  void _confirmLogout(BuildContext context, {String? deviceId, String? deviceName}) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: const Color(0xFF2A1621),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: Text(deviceId == null ? "Logout All Devices?" : "Logout Device?",
            style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
        content: Text(
          deviceId == null
              ? "Are you sure you want to log out from all other devices?"
              : "Are you sure you want to log out from $deviceName?",
          style: const TextStyle(color: Colors.white70),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("Cancel", style: TextStyle(color: Colors.white38)),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFFFF005C),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
            ),
            onPressed: () {
              Navigator.pop(context);
              _handleLogoutAction(deviceId);
            },
            child: const Text("Logout", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
          ),
        ],
      ),
    );
  }
  Future<void> _handleLogoutAction(String? deviceId) async {
    LoadingService.show(context, message: deviceId == null ? "Logging out all..." : "Logging out...");

    await Future.delayed(const Duration(seconds: 2));

    setState(() {
      if (deviceId == null) {
        _otherDevices.clear();
      } else {
        _otherDevices.removeWhere((device) => device['id'] == deviceId);
      }
    });

    LoadingService.hide();
    LoadingService.showSuccess(context, message: "Logged out successfully!");
  }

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
          "Device Management",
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
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text("Current Device",
                  style: TextStyle(color: Colors.white70, fontSize: 13, fontWeight: FontWeight.bold, letterSpacing: 1)),
              const SizedBox(height: 12),
              _buildDeviceCard("iPhone 15 Pro", "Phnom Penh, Cambodia", "Active Now", Icons.phone_iphone, isCurrent: true),

              if (_otherDevices.isNotEmpty) ...[
                const SizedBox(height: 30),
                const Text("Other Logged In Devices",
                    style: TextStyle(color: Colors.white70, fontSize: 13, fontWeight: FontWeight.bold, letterSpacing: 1)),
                const SizedBox(height: 12),
                ..._otherDevices.map((device) => _buildDeviceCard(
                  device['name'],
                  device['loc'],
                  device['time'],
                  device['icon'],
                  id: device['id'],
                )),

                const SizedBox(height: 40),
                Center(
                  child: TextButton(
                    onPressed: () => _confirmLogout(context),
                    child: const Text("Log out from all other devices",
                        style: TextStyle(color: Color(0xFFFF005C), fontWeight: FontWeight.bold, fontSize: 15)),
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildDeviceCard(String name, String location, String status, IconData icon, {bool isCurrent = false, String? id}) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.05),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: isCurrent ? brandGradient.last.withValues(alpha: 0.5) : Colors.white.withValues(alpha: 0.05)),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: brandGradient.last.withValues(alpha: 0.1),
              shape: BoxShape.circle,
            ),
            child: Icon(icon, color: brandGradient.last, size: 26),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(name, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16)),
                const SizedBox(height: 4),
                Text(location, style: TextStyle(color: Colors.white.withValues(alpha: 0.5), fontSize: 13)),
                Text(status, style: TextStyle(color: isCurrent ? Colors.greenAccent : Colors.white38, fontSize: 12, fontWeight: FontWeight.w500)),
              ],
            ),
          ),
          if (!isCurrent)
            IconButton(
              icon: const Icon(Icons.logout_rounded, color: Colors.white24, size: 20),
              onPressed: () => _confirmLogout(context, deviceId: id, deviceName: name),
            ),
        ],
      ),
    );
  }
}