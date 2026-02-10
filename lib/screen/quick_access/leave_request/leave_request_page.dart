import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import 'package:school_app/extension/string_extension.dart';
import 'package:school_app/sever_url_and_list/list_leave_requests.dart';
import '../../home_profile/home_profile_screen/home_profile_screen.dart';
import 'leave_request_profile.dart';
import 'package:school_app/config/app_color.dart';

class LeaveRequestApp extends StatelessWidget {
  const LeaveRequestApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      themeMode: ThemeMode.system,
      theme: ThemeData(
        brightness: Brightness.light,
        primaryColor: AppColor.primaryColor,
        scaffoldBackgroundColor: AppColor.background,
        textTheme: GoogleFonts.interTextTheme(),
        useMaterial3: true,
      ),
      darkTheme: ThemeData(
        brightness: Brightness.dark,
        primaryColor: AppColor.backgroundColor,
        textTheme: GoogleFonts.interTextTheme(ThemeData.dark().textTheme),
        useMaterial3: true,
      ),
      home: const LeaveRequestScreen(),
    );
  }
}

class LeaveRequestScreen extends StatefulWidget {
  const LeaveRequestScreen({super.key});

  @override
  State<LeaveRequestScreen> createState() => _LeaveRequestScreenState();
}

class _LeaveRequestScreenState extends State<LeaveRequestScreen> {
  String selectedFilter = 'All';
  DateTime? selectedDate;
  String searchQuery = '';

  List<Map<String, String>> get filteredLeaves {
    return leaveRequests.where((leave) {
      final matchesStatus =
          selectedFilter == 'All' || leave['status'] == selectedFilter;

      final matchesSearch = leave['name']!.toLowerCase().contains(
        searchQuery.toLowerCase(),
      );

      if (selectedDate == null) return matchesStatus && matchesSearch;

      try {
        final leaveDates = leave['date']!.split(' - ');
        DateTime startDate = _parseDate(leaveDates[0]);
        DateTime endDate = leaveDates.length == 2
            ? _parseDate(leaveDates[1])
            : startDate;

        final matchesDate =
            selectedDate!.isAfter(
              startDate.subtract(const Duration(days: 1)),
            ) &&
            selectedDate!.isBefore(endDate.add(const Duration(days: 1)));

        return matchesStatus && matchesSearch && matchesDate;
      } catch (e) {
        return matchesStatus && matchesSearch;
      }
    }).toList();
  }

  DateTime _parseDate(String date) {
    try {
      final parts = date.split('/');
      return DateTime(
        int.parse(parts[2]),
        int.parse(parts[0]),
        int.parse(parts[1]),
      );
    } catch (e) {
      return DateTime.now();
    }
  }

  Future<void> _selectDate(BuildContext context) async {
    final picked = await showDatePicker(
      context: context,
      initialDate: selectedDate ?? DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2100),
    );
    if (picked != null) setState(() => selectedDate = picked);
  }

  void _selectStatus(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final statuses = ['All'.tr, 'Pending'.tr, 'Approved'.tr, 'Denied'.tr];

    showModalBottomSheet(
      backgroundColor: isDark ? AppColor.surfaceColor : Colors.white,
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (_) {
        return Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const SizedBox(height: 10),
            ...statuses.map(
              (status) => ListTile(
                title: Text(
                  status.tr,
                  style: TextStyle(color: isDark ? Colors.white : Colors.black),
                ),
                trailing: selectedFilter == status
                    ? const Icon(Icons.check, color: AppColor.accentGold)
                    : null,
                onTap: () {
                  setState(() => selectedFilter = status);
                  Navigator.pop(context);
                },
              ),
            ),
            const SizedBox(height: 20),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: isDark ? AppColor.backgroundColor : AppColor.background,
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(
            Icons.arrow_back_ios_new,
            color: AppColor.lightGold,
            size: 20,
          ),
          onPressed: () {
            if (Navigator.of(context).canPop()) {
              Navigator.of(context).pop();
            } else {
              Navigator.of(context).pushAndRemoveUntil(
                MaterialPageRoute(
                  builder: (context) => const HomeProfileScreen(),
                ),
                (route) => false,
              );
            }
          },
        ),
        flexibleSpace: Container(
          decoration: const BoxDecoration(gradient: BrandGradient.luxury),
        ),
        elevation: 0,
        title: Text(
          'leave_requests'.tr,
          style: const TextStyle(
            color: AppColor.lightGold,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Column(
          children: [
            const SizedBox(height: 10),
            TextField(
              onChanged: (value) => setState(() => searchQuery = value),
              style: TextStyle(color: isDark ? Colors.white : Colors.black),
              decoration: InputDecoration(
                filled: true,
                fillColor: isDark
                    ? AppColor.surfaceColor
                    : Colors.grey.shade200,
                hintText: 'search_by_name'.tr,
                hintStyle: TextStyle(
                  color: isDark ? Colors.grey[400] : Colors.grey[600],
                ),
                prefixIcon: const Icon(
                  Icons.search,
                  color: AppColor.accentGold,
                ),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(30),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
            const SizedBox(height: 16),
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: [
                  _buildFilterChip(
                    context,
                    selectedDate != null
                        ? "${'date'.tr}: ${selectedDate!.month}/${selectedDate!.day}/${selectedDate!.year}"
                        : "${'date'.tr}: ${'any'.tr}",
                    Icons.calendar_today,
                    onTap: () => _selectDate(context),
                  ),
                  const SizedBox(width: 12),
                  _buildFilterChip(
                    context,
                    "${'status'.tr}: ${selectedFilter.tr}",
                    Icons.arrow_drop_down,
                    onTap: () => _selectStatus(context),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
            Expanded(
              child: filteredLeaves.isEmpty
                  ? Center(
                      child: Text(
                        'no_requests_found'.tr,
                        style: TextStyle(
                          color: isDark ? Colors.grey[400] : Colors.grey[600],
                        ),
                      ),
                    )
                  : ListView.builder(
                      itemCount: filteredLeaves.length,
                      itemBuilder: (context, index) {
                        final leave = filteredLeaves[index];
                        return LeaveCard(
                          name: leave['name']!,
                          type: leave['type']!.tr,
                          date: leave['date']!,
                          status: leave['status']!,
                          avatarUrl: leave['avatarUrl']!,
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: AppColor.primaryColor,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
        child: const Icon(Icons.add, color: Colors.white, size: 30),
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const LeaveRequestForm()),
          );
        },
      ),
    );
  }

  Widget _buildFilterChip(
    BuildContext context,
    String label,
    IconData icon, {
    VoidCallback? onTap,
  }) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
        decoration: BoxDecoration(
          color: isDark ? AppColor.surfaceColor : Colors.grey.shade200,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: isDark ? AppColor.glassBorder : Colors.grey.shade300,
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              label,
              style: TextStyle(
                fontSize: 14,
                color: isDark ? Colors.white : Colors.black,
              ),
            ),
            const SizedBox(width: 4),
            Icon(icon, color: AppColor.accentGold, size: 18),
          ],
        ),
      ),
    );
  }
}

class LeaveCard extends StatelessWidget {
  final String name, type, date, status, avatarUrl;

  const LeaveCard({
    super.key,
    required this.name,
    required this.type,
    required this.date,
    required this.status,
    required this.avatarUrl,
  });

  Color _getStatusTextColor() {
    switch (status) {
      case 'Approved':
        return AppColor.successText;
      case 'Denied':
        return AppColor.errorText;
      case 'Pending':
        return AppColor.warningText;
      default:
        return AppColor.primaryColor;
    }
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: isDark ? AppColor.surfaceColor : Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: isDark ? AppColor.glassBorder : Colors.grey.shade300,
        ),
      ),
      child: Row(
        children: [
          CircleAvatar(radius: 30, backgroundImage: NetworkImage(avatarUrl)),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  name,
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                    color: isDark ? Colors.white : Colors.black,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  '$type · $date',
                  style: TextStyle(
                    fontSize: 13,
                    color: isDark ? Colors.grey[400] : Colors.grey[600],
                  ),
                ),
              ],
            ),
          ),
          Text(
            status.tr,
            style: TextStyle(
              color: _getStatusTextColor(),
              fontWeight: FontWeight.w600,
              fontSize: 12,
            ),
          ),
        ],
      ),
    );
  }
}
