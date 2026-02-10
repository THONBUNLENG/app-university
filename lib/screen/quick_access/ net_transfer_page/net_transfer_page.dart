import 'package:flutter/material.dart';
import 'package:school_app/config/app_color.dart';
import 'package:school_app/extension/string_extension.dart';

class NetTransfersPage extends StatelessWidget {
  const NetTransfersPage({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: isDark
          ? AppColor.backgroundColor
          : const Color(0xFFFBFBFB),
      appBar: AppBar(

        flexibleSpace: Container(
          decoration: const BoxDecoration(gradient: BrandGradient.luxury),
        ),
        toolbarHeight: 70,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(
            Icons.arrow_back_ios_new,
            color: AppColor.lightGold,
            size: 20,
          ),
          onPressed: () => Navigator.pop(context),
        ),
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Nanjing University",
              style: theme.textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.bold,
                color: AppColor.lightGold,
                letterSpacing: 0.5,
              ),
            ),
            Text(
              "${"Transfer Statistics".tr} • 2026",
              style: theme.textTheme.bodySmall?.copyWith(color: Colors.white70),
            ),
          ],
        ),
        actions: const [
          Icon(Icons.bar_chart_rounded, color: AppColor.lightGold),
          SizedBox(width: 16),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Text(
            "Net Transfers Analysis".tr,
            style: theme.textTheme.titleLarge?.copyWith(
              fontWeight: FontWeight.w900,
              color: isDark ? Colors.white : AppColor.primaryColor,
              fontSize: 24,
            ),
          ),
          const SizedBox(height: 15),

          _buildStatisticsChart(isDark),

          const SizedBox(height: 25),

          Text(
            "Detailed Records".tr,
            style: theme.textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.bold,
              color: isDark ? AppColor.lightGold : Colors.black87,
            ),
          ),
          const SizedBox(height: 12),
          Card(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(15),
              side: BorderSide(color: AppColor.glassBorder, width: 1),
            ),
            clipBehavior: Clip.antiAlias,
            color: isDark ? AppColor.surfaceColor : Colors.white,
            elevation: 4,
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: DataTable(
                headingRowColor: WidgetStateProperty.all(
                  AppColor.primaryColor.withValues(
                    alpha: isDark ? 0.3 : 0.05,
                  ),
                ),
                columnSpacing: 35,
                headingTextStyle: TextStyle(
                  color: isDark ? AppColor.lightGold : AppColor.primaryColor,
                  fontWeight: FontWeight.bold,
                ),
                columns: [
                  DataColumn(label: Text("Category".tr)),
                  DataColumn(label: Text("Weight".tr)),
                  DataColumn(label: Text("Total".tr)),
                  DataColumn(label: Text("Year".tr)),
                ],
                rows: _buildDataRows(isDark),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatisticsChart(bool isDark) {
    return Container(
      height: 220,
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: isDark ? AppColor.surfaceColor : Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppColor.glassBorder),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: isDark ? 0.2 : 0.05),
            blurRadius: 15,
            offset: const Offset(0, 5),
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
                "Monthly Trend".tr,
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 15,
                  color: isDark ? Colors.white : Colors.black87,
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: AppColor.brandOrange.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Icon(Icons.trending_up, color: AppColor.brandOrange, size: 16),
              ),
            ],
          ),
          const Expanded(
            child: Padding(
              padding: EdgeInsets.only(top: 15, bottom: 5),
              child: SimpleLineChart(),
            ),
          ),
        ],
      ),
    );
  }

  List<DataRow> _buildDataRows(bool isDark) {
    final List<Map<String, String>> data = [
      {
        "name": "Nanjing Admission",
        "weight": "17 Million".tr,
        "total": "1.51 Billion".tr,
        "year": "2025",
      },
      {
        "name": "Transfer Students",
        "weight": "182k",
        "total": "109 Cr",
        "year": "2024",
      },
      {
        "name": "Honors Program",
        "weight": "209k",
        "total": "101 Units".tr,
        "year": "2023",
      },
    ];

    return data.map((item) => DataRow(
      cells: [
        DataCell(Text(item['name']!.tr, style: const TextStyle(fontWeight: FontWeight.w600))),
        DataCell(Text(item['weight']!)),
        DataCell(Text(item['total']!)),
        DataCell(Text(item['year']!, style: TextStyle(color: isDark ? Colors.white38 : Colors.grey))),
      ],
    )).toList();
  }
}
class SimpleLineChart extends StatelessWidget {
  const SimpleLineChart({super.key});

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      size: const Size(double.infinity, 100),
      painter: ChartPainter(),
    );
  }
}

class ChartPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = AppColor.accentGold
      ..style = PaintingStyle.stroke
      ..strokeWidth = 3.0
      ..strokeCap = StrokeCap.round;

    final path = Path();
    path.moveTo(0, size.height * 0.8);
    path.quadraticBezierTo(
      size.width * 0.2,
      size.height * 0.2,
      size.width * 0.4,
      size.height * 0.5,
    );
    path.quadraticBezierTo(
      size.width * 0.6,
      size.height * 0.9,
      size.width * 0.8,
      size.height * 0.3,
    );
    path.lineTo(size.width, size.height * 0.1);

    final shadowPath = Path.from(path);
    shadowPath.lineTo(size.width, size.height);
    shadowPath.lineTo(0, size.height);
    shadowPath.close();

    final shadowPaint = Paint()
      ..shader = LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        colors: [
          AppColor.accentGold.withValues(alpha: 0.3),
          Colors.transparent,
        ],
      ).createShader(Rect.fromLTWH(0, 0, size.width, size.height));

    canvas.drawPath(shadowPath, shadowPaint);
    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
