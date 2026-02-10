import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:school_app/config/app_color.dart';
import 'package:school_app/extension/string_extension.dart';
import 'package:school_app/screen/quick_access/repair_hub/report_form_screen.dart';
import '../../../extension/change_notifier.dart';
import '../../../network/api/api_repair_service.dart';
import 'service_button.dart';

class RepairHubScreen extends StatefulWidget {
  const RepairHubScreen({super.key});

  @override
  State<RepairHubScreen> createState() => _RepairHubScreenState();
}

class _RepairHubScreenState extends State<RepairHubScreen> {
  String statusText = "Loading...".tr;
  double progress = 0.0;
  bool loading = true;

  @override
  void initState() {
    super.initState();
    loadStatus();
  }

  Future<void> loadStatus() async {
    if (!mounted) return;
    setState(() => loading = true);

    try {
      final data = await RepairService.fetchStatus();
      if (!mounted) return;

      setState(() {
        statusText = data['status'] ?? "No Active Request".tr;
        progress = (data['progress'] as num?)?.toDouble() ?? 0.0;
        loading = false;
      });
    } catch (_) {
      if (!mounted) return;
      setState(() {
        statusText = "Unable to download data.".tr;
        loading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Provider.of<ThemeManager>(context).isDarkMode;

    return Scaffold(
      backgroundColor: isDark
          ? AppColor.backgroundColor
          : const Color(0xFFFBFBFB),
      appBar: _buildAppBar(),
      body: RefreshIndicator(
        onRefresh: loadStatus,
        color: AppColor.accentGold,
        child: SingleChildScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 30),
              _buildHeader(isDark),
              const SizedBox(height: 35),
              _buildServiceGrid(),
              const SizedBox(height: 40),
              _buildStatusCard(isDark),
              const SizedBox(height: 30),
              _buildMainReportButton(),
              const SizedBox(height: 40),
            ],
          ),
        ),
      ),
    );
  }

  PreferredSizeWidget _buildAppBar() {
    return AppBar(
      leading: IconButton(
        icon: const Icon(Icons.arrow_back_ios_new, color: AppColor.lightGold, size: 20),
        onPressed: () => Navigator.pop(context),
      ),
      flexibleSpace: Container(
        decoration: const BoxDecoration(gradient: BrandGradient.luxury),
      ),
      iconTheme: const IconThemeData(color: AppColor.lightGold),
      title:  Text(
        "RepairHub".tr,
        style: TextStyle(
          color: AppColor.lightGold,
          fontWeight: FontWeight.bold,
        ),
      ),
      centerTitle: true,
      elevation: 0,
    );
  }

  Widget _buildHeader(bool isDark) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "Maintenance Services".tr,
          style: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.w900,
            color: isDark ? Colors.white : AppColor.primaryColor,
          ),
        ),
        const SizedBox(height: 8),
    Text(
          "Select the type of service to report".tr,
          style: TextStyle(color: Colors.grey, fontSize: 14),
        ),
      ],
    );
  }

  Widget _buildServiceGrid() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [

        _buildServiceItem(Icons.flash_on_rounded, "Electricity".tr, Colors.orange),
        _buildServiceItem(Icons.water_drop_rounded, "Plumbing".tr, Colors.blue),
        _buildServiceItem(Icons.chair_rounded, "Furniture".tr, Colors.brown),
        _buildServiceItem(Icons.wifi_rounded, "Internet".tr, Colors.indigo),
      ],
    );
  }

  Widget _buildServiceItem(IconData icon, String label, Color color) {
    return GestureDetector(
      onTap: () => _navigateToReport(label),
      child: ServiceButton(
        icon: icon,
        label: label,
        color: color,
      ),
    );
  }

  Widget _buildStatusCard(bool isDark) {
    return Container(
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        color: isDark ? AppColor.surfaceColor : Colors.white,
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: AppColor.glassBorder),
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
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
               Text(
                "Current situation".tr,
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
              ),
              if (loading)
                const SizedBox(
                  width: 15,
                  height: 15,
                  child: CircularProgressIndicator(
                    strokeWidth: 2,
                    color: AppColor.accentGold,
                  ),
                ),
            ],
          ),
          const SizedBox(height: 18),
          Text(
            statusText,
            style: const TextStyle(
              color: AppColor.accentGold,
              fontSize: 15,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 12),
          ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: LinearProgressIndicator(
              value: progress,
              minHeight: 8,
              backgroundColor: isDark ? Colors.white10 : Colors.grey.shade200,
              valueColor: const AlwaysStoppedAnimation<Color>(
                AppColor.accentGold,
              ),
            ),
          ),
          const SizedBox(height: 8),
          Align(
            alignment: Alignment.centerRight,
            child: Text(
              "${(progress * 100).toInt()}%",
              style: const TextStyle(
                color: Colors.grey,
                fontSize: 12,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMainReportButton() {
    return Container(
      width: double.infinity,
      height: 58,
      decoration: BoxDecoration(
        gradient: BrandGradient.goldMetallic,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: AppColor.accentGold.withValues(alpha: 0.3),
            blurRadius: 12,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.transparent,
          shadowColor: Colors.transparent,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
        ),
        onPressed: () => _navigateToReport("General".tr),
        child: Text(
          "Report a new issue".tr,
          style: TextStyle(
            color: AppColor.primaryColor,
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }

  void _navigateToReport(String category) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => ReportFormScreen(category: category),
      ),
    ).then((_) => loadStatus());
  }
}
