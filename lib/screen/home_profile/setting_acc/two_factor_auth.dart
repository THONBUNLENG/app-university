import 'package:flutter/material.dart';
import '../../../ widget/loading.dart';
import '../../../config/app_color.dart';

class TwoFactorAuthScreen extends StatefulWidget {
  const TwoFactorAuthScreen({super.key});

  @override
  State<TwoFactorAuthScreen> createState() => _TwoFactorAuthScreenState();
}

class _TwoFactorAuthScreenState extends State<TwoFactorAuthScreen> {
  bool _isSmsEnabled = false;
  bool _isEmailEnabled = true;

  final Color backgroundDark = const Color(0xFF1B1B1B);
  final List<Color> brandGradient = [
    const Color(0xFF8B2682), const Color(0xFF81005B), const Color(0xFFFF005C),
  ];

  void _showOtpVerification(String method, bool newValue) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: const Color(0xFF2A1621),
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(25))),
      builder: (context) => Padding(
        padding: EdgeInsets.only(bottom: MediaQuery.of(context).viewInsets.bottom, left: 25, right: 25, top: 25),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.security_rounded, color: Colors.white, size: 50),
            const SizedBox(height: 15),
            Text("Verify your $method", style: const TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 10),
            const Text("Enter the 6-digit code we sent to you.", style: TextStyle(color: Colors.white60, fontSize: 13)),
            const SizedBox(height: 25),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: List.generate(6, (index) => _buildOtpField()),
            ),
            const SizedBox(height: 30),
            _buildVerifyButton(method, newValue),
            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }

  Widget _buildOtpField() {
    return SizedBox(
      width: 45,
      child: TextField(
        textAlign: TextAlign.center,
        keyboardType: TextInputType.number,
        maxLength: 1,
        style: const TextStyle(color: Colors.white, fontSize: 20),
        decoration: InputDecoration(
          counterText: "",
          filled: true, fillColor: Colors.white.withValues(alpha: 0.05),
          enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(10), borderSide: const BorderSide(color: Colors.white10)),
        ),
      ),
    );
  }

  Widget _buildVerifyButton(String method, bool newValue) {
    return SizedBox(
      width: double.infinity, height: 50,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(backgroundColor: brandGradient[2], shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15))),
        onPressed: () async {
          Navigator.pop(context);
          LoadingService.show(context, message: "Verifying...");
          await Future.delayed(const Duration(seconds: 2));
          setState(() {
            if (method == "SMS") {
              _isSmsEnabled = newValue;
            } else {
              _isEmailEnabled = newValue;
            }
          });
          LoadingService.hide();
          await LoadingService.showSuccess(context, message: "2FA Updated!");
        },
        child: const Text("Verify & Enable", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
      ),
    );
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
          "Tow Factor Auth",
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
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            _build2FATile("Text Message (SMS)", "+855 ••• ••• 88", Icons.sms_outlined, _isSmsEnabled, (v) => _showOtpVerification("SMS", v)),
            const SizedBox(height: 15),
            _build2FATile("Email Authentication", "st••••@nju.edu.cn", Icons.email_outlined, _isEmailEnabled, (v) => _showOtpVerification("Email", v)),
            const Spacer(),
            const Text("Recommended for high-security accounts.", style: TextStyle(color: Colors.white24, fontSize: 12)),
          ],
        ),
      ),
    );
  }

  Widget _build2FATile(String title, String subtitle, IconData icon, bool value, Function(bool) onChanged) {
    return Container(
      decoration: BoxDecoration(color: Colors.white.withValues(alpha: 0.04), borderRadius: BorderRadius.circular(20), border: Border.all(color: Colors.white.withValues(alpha: 0.05))),
      child: SwitchListTile(
        activeThumbColor: brandGradient[2],
        secondary: Icon(icon, color: brandGradient[2]),
        title: Text(title, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 15)),
        subtitle: Text(subtitle, style: const TextStyle(color: Colors.white38, fontSize: 12)),
        value: value, onChanged: onChanged,
      ),
    );
  }
}