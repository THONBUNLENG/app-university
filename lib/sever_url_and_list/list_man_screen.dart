
import 'package:flutter/material.dart';
import '../screen/home_profile/edit_profile.dart';
import '../screen/quick_access/ net_transfer_page/net_transfer_page.dart';
import '../screen/quick_access/campus_bus/man_bus.dart';
import '../screen/quick_access/campus_code/campus_code_page.dart';
import '../screen/quick_access/electricity/electricity_page.dart';
import '../screen/quick_access/empty_rooms/empty_rooms.dart';
import '../screen/quick_access/gpa_grades/gpa_grades.dart';
import '../screen/quick_access/leave_request/leave_request_page.dart';
import '../screen/quick_access/repair_hub/main_navigation.dart';
import '../screen/quick_access/topup/net_topup_page.dart';
import '../screen/quick_access/wallet/wallet_add_card.dart';

final List<Map<String, dynamic>> itemsList = [
  {
    "icon": Icons.swap_horiz,
    "label": "Net Transfer",
    "color": Colors.blue,
    "page": NetTransfersPage(),
  },
  {
    "icon": Icons.account_balance_wallet,
    "label": "Net Balance",
    "color": Colors.orange,
    "page": WalletScreen(title: ''),
  },
  {
    "icon": Icons.add_circle,
    "label": "Net Top-up",
    "color": Colors.green,
    "page": TopUpWallet(),
  },
  {
    "icon": Icons.email,
    "label": "Email Edit",
    "color": Colors.purple,
    "page": EditProfileStudent(),
  },
  {
    "icon": Icons.qr_code_scanner,
    "label": "Campus Code",
    "color": Colors.red,
    "page": QrScannerScreen(),
  },
  {
    "icon": Icons.event_available,
    "label": "Empty Rooms",
    "color": Colors.teal,
    "page": EmptyRoomsPage(
      url: 'https://stuex.nju.edu.cn/en_/wousing/list.htm',
    ),
  },
  {
    "icon": Icons.electric_bolt,
    "label": "Electricity",
    "color": Colors.amber,
    "page": ElectricityPage(),
  },
  {
    "icon": Icons.assignment,
    "label": "GPA/Grades",
    "color": Colors.indigo,
    "page": GradesScreen(),
  },
  {
    "icon": Icons.support_agent,
    "label": "Repair Hub",
    "color": Colors.pink,
    "page": MainNavigation(),
  },
  {
    "icon": Icons.directions_bus,
    "label": "Campus Bus",
    "color": Colors.cyan,
    "page": BusScreen(),
  },
  {
    "icon": Icons.request_page,
    "label": "Leave Request",
    "color": Colors.pink,
    "page": LeaveRequestApp(),
  },
];