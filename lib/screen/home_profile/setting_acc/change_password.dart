import 'package:flutter/material.dart';
import '../../../ widget/loading.dart';
import '../../../config/app_color.dart';

class ChangePasswordScreen extends StatefulWidget {
  const ChangePasswordScreen({super.key});

  @override
  State<ChangePasswordScreen> createState() => _ChangePasswordScreenState();
}

class _ChangePasswordScreenState extends State<ChangePasswordScreen> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _currentPassController = TextEditingController();
  final TextEditingController _newPassController = TextEditingController();
  final TextEditingController _confirmPassController = TextEditingController();

  bool _isObscure = true;
  double _strength = 0;
  String _strengthText = "";
  Color _strengthColor = Colors.grey;

  final Color backgroundDark = const Color(0xFF1B1B1B);
  final List<Color> brandGradient = [
    const Color(0xFF8B2682), const Color(0xFF81005B), const Color(0xFFFF005C),
  ];

  void _checkPasswordStrength(String value) {
    double strength = 0;
    if (value.length >= 8) strength += 0.25;
    if (RegExp(r'(?=.*[A-Z])').hasMatch(value)) strength += 0.25;
    if (RegExp(r'(?=.*[a-z])').hasMatch(value)) strength += 0.25;
    if (RegExp(r'(?=.*[0-9])').hasMatch(value)) strength += 0.25;

    setState(() {
      _strength = strength;
      if (strength <= 0.25) { _strengthText = "Weak"; _strengthColor = Colors.redAccent; }
      else if (strength <= 0.75) { _strengthText = "Medium"; _strengthColor = Colors.orangeAccent; }
      else { _strengthText = "Strong"; _strengthColor = Colors.greenAccent; }
    });
  }

  Future<void> _handleUpdatePassword() async {
    if (_formKey.currentState!.validate()) {
      LoadingService.show(context, message: "Updating password...");
      await Future.delayed(const Duration(seconds: 2));
      LoadingService.hide();
      await LoadingService.showSuccess(context, message: "Password Changed!");
      if (mounted) Navigator.pop(context);
    }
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
          "Change Password",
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
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text("Secure your account with a strong password.", style: TextStyle(color: Colors.white70, fontSize: 14)),
              const SizedBox(height: 30),
              _buildPasswordField("Current Password", _currentPassController, validator: (v) => v!.isEmpty ? "Required" : null),
              const SizedBox(height: 20),
              _buildPasswordField("New Password", _newPassController, onChanged: _checkPasswordStrength,
                  validator: (v) => v!.length < 8 ? "Must be at least 8 characters" : null),
              const SizedBox(height: 10),
              ClipRRect(
                borderRadius: BorderRadius.circular(10),
                child: LinearProgressIndicator(value: _strength, backgroundColor: Colors.white10, valueColor: AlwaysStoppedAnimation<Color>(_strengthColor), minHeight: 6),
              ),
              const SizedBox(height: 5),
              Text("Strength: $_strengthText", style: TextStyle(color: _strengthColor, fontSize: 12, fontWeight: FontWeight.bold)),
              const SizedBox(height: 20),
              _buildPasswordField("Confirm New Password", _confirmPassController,
                  validator: (v) => v != _newPassController.text ? "Passwords do not match" : null),
              const SizedBox(height: 40),
              _buildSubmitButton(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildPasswordField(String label, TextEditingController controller, {Function(String)? onChanged, String? Function(String?)? validator}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: const TextStyle(color: Colors.white60, fontSize: 13)),
        const SizedBox(height: 8),
        TextFormField(
          controller: controller,
          obscureText: _isObscure,
          onChanged: onChanged,
          validator: validator,
          style: const TextStyle(color: Colors.white),
          decoration: InputDecoration(
            filled: true, fillColor: Colors.white.withValues(alpha: 0.05),
            suffixIcon: IconButton(icon: Icon(_isObscure ? Icons.visibility_off : Icons.visibility, color: Colors.white24), onPressed: () => setState(() => _isObscure = !_isObscure)),
            enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(15), borderSide: BorderSide(color: Colors.white.withValues(alpha: 0.1))),
            focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(15), borderSide: BorderSide(color: brandGradient[1])),
            errorBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(15), borderSide: const BorderSide(color: Colors.redAccent)),
          ),
        ),
      ],
    );
  }

  Widget _buildSubmitButton() {
    return Container(
      width: double.infinity, height: 56,
      decoration: BoxDecoration(gradient: LinearGradient(colors: brandGradient), borderRadius: BorderRadius.circular(16)),
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(backgroundColor: Colors.transparent, shadowColor: Colors.transparent),
        onPressed: _handleUpdatePassword,
        child: const Text("Update Password", style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.white)),
      ),
    );
  }
}