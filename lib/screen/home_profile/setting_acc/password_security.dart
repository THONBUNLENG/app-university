import 'package:flutter/material.dart';
import 'package:local_auth/local_auth.dart';
import 'package:school_app/screen/home_profile/setting_acc/recent_activity.dart';
import 'package:school_app/screen/home_profile/setting_acc/two_factor_auth.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../../ widget/loading.dart';
import '../../../config/app_color.dart';
import 'change_password.dart';
import 'device_management.dart';

class SecurityCenterScreen extends StatefulWidget {
  const SecurityCenterScreen({super.key});

  @override
  State<SecurityCenterScreen> createState() => _SecurityCenterScreenState();
}

class _SecurityCenterScreenState extends State<SecurityCenterScreen> {
  final LocalAuthentication auth = LocalAuthentication();

  String _userName = "Loading...";
  String _userEmail = "...";
  bool _isBiometricEnabled = false;

  final Color backgroundDark = const Color(0xFF1B1B1B);
  final List<Color> brandGradient = const [
    Color(0xFF8B2682),
    Color(0xFF81005B),
    Color(0xFFFF005C),
  ];
  final Color cardColor = const Color(0xFF2A1621);

  @override
  void initState() {
    super.initState();
    _loadUserData();
  }
  Future<void> _loadUserData() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      _userName = prefs.getString('user_name') ?? "He Wenlin";
      _userEmail = prefs.getString('user_email') ?? "student@nju.edu.cn";
      _isBiometricEnabled = prefs.getBool('biometric_enabled') ?? false;
    });
  }
  Future<void> _toggleBiometric(bool value) async {
    if (value) {
      try {
        bool didAuthenticate = await auth.authenticate(
          localizedReason: 'Please authenticate to enable biometric protection',
          options: const AuthenticationOptions(biometricOnly: true, stickyAuth: true),
        );
        if (didAuthenticate) {
          final prefs = await SharedPreferences.getInstance();
          await prefs.setBool('biometric_enabled', true);
          setState(() => _isBiometricEnabled = true);
          _showSnack("Biometric protection enabled!", isError: false);
        }
      } catch (e) {
        _showSnack("Biometric not supported or authentication failed.");
      }
    } else {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setBool('biometric_enabled', false);
      setState(() => _isBiometricEnabled = false);
      _showSnack("Biometric protection disabled.", isError: false);
    }
  }

  // មុខងារ Secure Account ជាមួយ Loading Overlay
  Future<void> _handleSecureAccount() async {
    LoadingService.show(context, message: "Scanning system security...");
    await Future.delayed(const Duration(seconds: 2));
    if (mounted) {
      await LoadingService.showSuccess(context, message: "Account is Secure!");
    }
  }

  @override
  Widget build(BuildContext context) {
    const double avatarRadius = 45;

    return Scaffold(
      backgroundColor: backgroundDark,
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [brandGradient.first.withValues(alpha: 0.15), backgroundDark],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: CustomScrollView(
          physics: const BouncingScrollPhysics(),
          slivers: [
            SliverAppBar (
              centerTitle: true,
              flexibleSpace: Container(
                decoration: const BoxDecoration(gradient: BrandGradient.luxury),
              ),
              title: const Text(
                "Password & Security",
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

            SliverPadding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              sliver: SliverList(
                delegate: SliverChildListDelegate([
                  const SizedBox(height: 60),

                  // Profile Header Section
                  Stack(
                    clipBehavior: Clip.none,
                    alignment: Alignment.topCenter,
                    children: [
                      _buildSectionCard(
                        title: "",
                        child: Padding(
                          padding: const EdgeInsets.only(top: 45, bottom: 15),
                          child: ListTile(
                            title: Text(_userName, textAlign: TextAlign.center,
                                style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 20)),
                            subtitle: Text(_userEmail, textAlign: TextAlign.center,
                                style: const TextStyle(color: Colors.white60)),
                          ),
                        ),
                      ),
                      Positioned(
                        top: -avatarRadius,
                        child: Container(
                          padding: const EdgeInsets.all(3),
                          decoration: BoxDecoration(shape: BoxShape.circle, gradient: LinearGradient(colors: brandGradient)),
                          child: const CircleAvatar(
                            radius: avatarRadius,
                            backgroundImage: NetworkImage("https://scontent.fpnh19-1.fna.fbcdn.net/v/t39.30808-6/565256792_869820712368021_2775110481695495555_n.jpg?stp=dst-jpg_s206x206_tt6&_nc_cat=109&ccb=1-7&_nc_sid=fe5ecc&_nc_ohc=aETkoslTPmMQ7kNvwG46mV0&_nc_oc=AdkkPu-WZakaD75Iq5wUQpq5kBtSLnCdgOV7H5NYk74endTqLQapRIg9Ih6ldgJltTQ&_nc_zt=23&_nc_ht=scontent.fpnh19-1.fna&_nc_gid=Om-11pZeKtMGXs98Oz8nyw&oh=00_AfswhII9esdTEbt1zKgWtFZhQcw0ATYGuyPC3cjap91YcA&oe=698362F5"),
                          ),
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 10),
                  _buildSectionCard(
                    title: "Advanced Security",
                    child: SwitchListTile(
                      activeThumbColor: brandGradient.last,
                      secondary: Icon(Icons.fingerprint, color: brandGradient.last),
                      title: const Text("Face ID / Fingerprint", style: TextStyle(color: Colors.white, fontWeight: FontWeight.w600)),
                      subtitle: const Text("Protect your account with biometrics", style: TextStyle(color: Colors.white54, fontSize: 12)),
                      value: _isBiometricEnabled,
                      onChanged: _toggleBiometric,
                    ),
                  ),

                  _buildSectionCard(
                    title: "Access Control & Safety",
                    child: Column(
                      children: [
                        _buildMenuTile(
                          Icons.lock_outline_rounded,
                          "Change Password",
                          "Last changed: Jan 25, 2026",
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(builder: (context) => const ChangePasswordScreen()),
                            );
                          },
                        ),
                        _buildDivider(),
                        _buildMenuTile(
                          Icons.devices_other_rounded,
                          "Device Management",
                          "2 active devices found",
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(builder: (context) => const DeviceManagementScreen()),
                            );
                          },
                        ),
                        _buildDivider(),
                        _buildMenuTile(
                          Icons.verified_user_outlined,
                          "Two-Factor Authentication",
                          "Extra layer of protection",
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(builder: (context) => const TwoFactorAuthScreen()),
                            );
                          },
                        ),
                      ],
                    ),
                  ),
                  _buildSectionCard(
                    title: "Activity Monitoring",
                    child: _buildMenuTile(
                      Icons.security_rounded,
                      "Activity Log",
                      "Last activity: 1 min ago",
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) => const RecentActivityScreen()),
                        );
                      },
                    ),
                  ),
                  const SizedBox(height: 30),
                  _buildSecureButton(),
                  const SizedBox(height: 40),
                ]),
              ),
            ),
          ],
        ),
      ),
    );
  }
  Widget _buildSectionCard({required String title, required Widget child}) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
        color: cardColor.withValues(alpha: 0.8),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.white.withValues(alpha: 0.05)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (title.isNotEmpty)
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              child: Text(title, style: const TextStyle(color: Colors.white38, fontSize: 12, fontWeight: FontWeight.bold, letterSpacing: 0.5)),
            ),
          child,
        ],
      ),
    );
  }
  Widget _buildDivider() {
    return Divider(
      color: Colors.white.withValues(alpha: 0.05),
      height: 1,
      indent: 60,
      endIndent: 20,
    );
  }
  Widget _buildMenuTile(IconData icon, String title, String subtitle, {VoidCallback? onTap}) {
    return ListTile(
      onTap: onTap,
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      leading: Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: Colors.white.withValues(alpha: 0.05),
          borderRadius: BorderRadius.circular(10),
        ),
        child: Icon(icon, color: Colors.white, size: 22),
      ),
      title: Text(title, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w600, fontSize: 15)),
      subtitle: Text(subtitle, style: const TextStyle(color: Colors.white70, fontSize: 12)),
      trailing: const Icon(Icons.arrow_forward_ios_rounded, size: 14, color: Colors.white24),
    );
  }

  Widget _buildSecureButton() {
    return Container(
      width: double.infinity,
      height: 56,
      decoration: BoxDecoration(
        gradient: LinearGradient(colors: brandGradient),
        borderRadius: BorderRadius.circular(16),
        boxShadow: [BoxShadow(color: brandGradient.last.withValues(alpha: 0.3), blurRadius: 15, offset: const Offset(0, 8))],
      ),
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.transparent,
          shadowColor: Colors.transparent,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        ),
        onPressed: _handleSecureAccount,
        child: const Text("Secure Your Account", style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.white)),
      ),
    );
  }

  void _showSnack(String msg, {bool isError = true}) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(msg), backgroundColor: isError ? Colors.redAccent : Colors.green),
    );
  }
}