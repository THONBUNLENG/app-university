import 'dart:io';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:school_app/extension/string_extension.dart';
import '../../../ widget/loading.dart';
import 'request_submitted.dart';
import 'package:school_app/config/app_color.dart';
class LeaveRequestForm extends StatefulWidget {
  const LeaveRequestForm({super.key});
  @override
  State<LeaveRequestForm> createState() => _LeaveRequestFormState();
}
class _LeaveRequestFormState extends State<LeaveRequestForm> {
  final ImagePicker _picker = ImagePicker();
  File? _image;
  String selectedLeaveType = 'Sick Leave';
  final TextEditingController reasonController = TextEditingController();
  Future<void> _pickImage() async {
    try {
      final ImageSource? source = await showModalBottomSheet<ImageSource>(
        context: context,
        builder: (context) => SafeArea(
          child: Wrap(
            children: [
              ListTile(
                leading: const Icon(Icons.camera_alt, color: AppColor.accentGold),
                title: Text('Take a picture'.tr),
                onTap: () => Navigator.pop(context, ImageSource.camera),
              ),
              ListTile(
                leading: const Icon(Icons.photo_library, color: AppColor.accentGold),
                title:  Text('Select from album'.tr),
                onTap: () => Navigator.pop(context, ImageSource.gallery),
              ),
            ],
          ),
        ),
      );
      if (source == null) return;

      final XFile? pickedFile = await _picker.pickImage(
        source: source,
        imageQuality: 50,
      );

      if (pickedFile != null) {
        setState(() {
          _image = File(pickedFile.path);
        });
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text("${"unable_to_open_camera_or_album".tr}: $e"),
          ),
        );
      }
    }
  }
  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: isDark ? AppColor.backgroundColor : AppColor.background,
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new,
              color: AppColor.lightGold, size: 20),
          onPressed: () => Navigator.pop(context),
        ),
        flexibleSpace: Container(
            decoration: const BoxDecoration(gradient: BrandGradient.luxury)),
        title:  Text(
          "Leave Request".tr,
          style: TextStyle(
              color: AppColor.lightGold, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView(
              padding: const EdgeInsets.all(20),
              children: [
                _section("student".tr),
                _buildStudentCard(
                  isDark: isDark,
                  name: "He Wenlin",
                  skill: "Computer Science (CS Gen 21)".tr,
                  gmail: "he.wenlin@example.com",
                ),
                const SizedBox(height: 24),

                _section("leave_type".tr),
                _card(_buildDropdown(), isDark),
                const SizedBox(height: 24),

                _section("date_range".tr),
                _card(_buildDateField(), isDark),
                const SizedBox(height: 24),

                _section("reason".tr),
                _card(_buildTextArea(isDark), isDark),
                const SizedBox(height: 24),

                _section("attachments".tr),
                _card(_buildAttachment(isDark), isDark),
              ],
            ),
          ),
          _submitButton(),
        ],
      ),
    );
  }

  Widget _section(String title) => Padding(
    padding: const EdgeInsets.only(bottom: 6),
    child: Text(
      title,
      style: const TextStyle(
          color: AppColor.accentGold, fontWeight: FontWeight.bold),
    ),
  );

  Widget _card(Widget child, bool isDark) => Container(
    padding: const EdgeInsets.all(16),
    decoration: BoxDecoration(
      color: isDark ? AppColor.surfaceColor : AppColor.surface,
      borderRadius: BorderRadius.circular(20),
      border: Border.all(
          color: isDark ? AppColor.glassBorder : Colors.grey.shade300),
    ),
    child: child,
  );

  Widget _buildStudentCard({
    required bool isDark,
    required String name,
    required String skill,
    required String gmail,
  }) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: isDark ? AppColor.surfaceColor : Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: isDark ? Colors.white10 : Colors.black.withValues(alpha: 0.05),
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: isDark ? 0.3 : 0.05),
            blurRadius: 15,
            offset: const Offset(0, 8),
          )
        ],
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(2.5),
            decoration: const BoxDecoration(
              shape: BoxShape.circle,
              gradient: BrandGradient.luxury,
            ),
            child: CircleAvatar(
              radius: 30,
              backgroundColor: Colors.grey[200],
              backgroundImage: const NetworkImage(
                'https://scontent.fpnh19-1.fna.fbcdn.net/v/t39.30808-6/565256792_869820712368021_2775110481695495555_n.jpg?stp=dst-jpg_s206x206_tt6&_nc_cat=109&ccb=1-7&_nc_sid=fe5ecc&_nc_ohc=7BtjL6ky3uQQ7kNvwEjVG-z&_nc_oc=Adl7X7IshyVs5033P91sSsshcAcZna8i2r0VF4Swn6esBfS997f9xeRJ46TQoAk9Ym0&_nc_zt=23&_nc_ht=scontent.fpnh19-1.fna&_nc_gid=Y7SuDHs0W1IrQFRmTIfJDg&oh=00_AfuRA2tkgb3xSvz-ADHBWiKddYyvjRuOUFxOYwzZDFvnzw&oe=6989FA75',
              ),
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  name,
                  style: TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.bold,
                    color: isDark ? Colors.white : AppColor.primaryColor,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  skill,
                  style: TextStyle(
                    fontSize: 13,
                    color: isDark ? Colors.grey[400] : Colors.grey[600],
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 2),
                Row(
                  children: [
                    Icon(Icons.mail_outline,
                        size: 14,
                        color: isDark ? AppColor.accentGold : AppColor.primaryColor.withValues(alpha: 0.6)
                    ),
                    const SizedBox(width: 4),
                    Expanded(
                      child: Text(
                        gmail,
                        style: TextStyle(
                          fontSize: 12,
                          color: isDark ? Colors.grey[500] : Colors.blueGrey,
                          decoration: TextDecoration.underline,
                        ),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDropdown() => DropdownButtonHideUnderline(
    child: DropdownButton<String>(
      value: selectedLeaveType,
      isExpanded: true,
      icon: const Icon(Icons.keyboard_arrow_down, color: AppColor.accentGold),
      items: ['Sick Leave', 'Casual Leave', 'Emergency Leave']
          .map((e) => DropdownMenuItem(
        value: e,
        child: Text(e.tr),
      ))
          .toList(),
      onChanged: (v) => setState(() => selectedLeaveType = v!),
    ),
  );

  Widget _buildDateField() {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    String displayText;

    if (_startDate != null && _endDate != null) {
      displayText =
      "${_startDate!.month}/${_startDate!.day}/${_startDate!.year} - ${_endDate!.month}/${_endDate!.day}/${_endDate!.year}";
    } else {
      displayText = "Select start and end dates".tr;
    }
    return InkWell(
      onTap: _pickDateRange,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 8),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
              color: isDark ? Colors.grey[600]! : Colors.grey.shade400),
          color: isDark ? AppColor.surfaceColor : AppColor.surface,
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              displayText,
              style: TextStyle(
                  color: displayText == "Select start and end dates"
                      ? Colors.grey
                      : isDark
                      ? Colors.white
                      : Colors.black),
            ),
            const Icon(Icons.calendar_today_outlined, color: AppColor.accentGold)
          ],
        ),
      ),
    );
  }
  DateTime? _startDate;
  DateTime? _endDate;
  Future<void> _pickDateRange() async {
    final _ = DateTime.now();
    final picked = await showDateRangePicker(
      context: context,
      firstDate: DateTime(2000),
      lastDate: DateTime(2100),
      initialDateRange: _startDate != null && _endDate != null
          ? DateTimeRange(start: _startDate!, end: _endDate!)
          : null,
      builder: (context, child) {
        final isDark = Theme.of(context).brightness == Brightness.dark;
        return Theme(
          data: isDark ? ThemeData.dark() : ThemeData.light(),
          child: child!,
        );
      },
    );
    if (picked != null) {
      setState(() {
        _startDate = picked.start;
        _endDate = picked.end;
      });
    }
  }
  Widget _buildTextArea(bool isDark) => TextField(
    controller: reasonController,
    maxLines: 5,
    style: TextStyle(color: isDark ? Colors.white : Colors.black),
    decoration: InputDecoration.collapsed(
      hintText: "Please provide reason".tr,
      hintStyle:
      TextStyle(color: isDark ? Colors.grey[400] : Colors.grey[600]),
    ),
  );

  Widget _buildAttachment(bool isDark) {
    return InkWell(
      onTap: _pickImage,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        decoration: BoxDecoration(
          color: isDark ? AppColor.surfaceColor : Colors.grey[100],
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: isDark ? Colors.white10 : Colors.black.withValues(alpha: 0.05),
          ),
        ),
        child: Row(
          children: [
            Icon(
              _image == null ? Icons.add_photo_alternate_rounded : Icons.check_circle_rounded,
              color: _image == null ? AppColor.accentGold : Colors.green,
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                _image == null
                    ? "Add Attachment".tr
                    : "Image selected".tr,
                style: TextStyle(
                  color: isDark ? Colors.white : AppColor.primaryColor,
                  fontWeight: _image == null ? FontWeight.normal : FontWeight.bold,
                  fontSize: 15,
                ),
                overflow: TextOverflow.ellipsis,
              ),
            ),
            Icon(
              Icons.arrow_forward_ios_rounded,
              size: 16,
              color: isDark ? Colors.grey[500] : Colors.grey[400],
            ),
          ],
        ),
      ),
    );
  }

  Widget _submitButton() => Container(
    padding: const EdgeInsets.all(16),
    child: SizedBox(
      width: double.infinity,
      height: 55,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColor.primaryColor,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
        ),
        onPressed: () async {
          LoadingService.show(context, message: "Submitting request...".tr);
          await Future.delayed(const Duration(seconds: 2));
          await LoadingService.showSuccess(context, message: "Request Submitted!".tr);
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(builder: (_) => const RequestSubmittedScreen()),
          );
        },
        child:  Text(
          "Submit Request".tr,
          style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
        ),
      ),
    ),
  );
}
