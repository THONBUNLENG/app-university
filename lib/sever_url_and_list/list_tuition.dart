import 'package:school_app/extension/string_extension.dart';

import '../screen/home/tuition_fees/admissions.dart';
import '../screen/home/tuition_fees/graduate.dart';
import '../screen/home/tuition_fees/hk_macau_taiwan_student.dart';
import '../screen/home/tuition_fees/internatonal_student.dart';
import '../screen/home/tuition_fees/scholarships_grants.dart';
import '../screen/home/tuition_fees/undergraduate.dart';

final List<Map<String, dynamic>> menuItems = [
  {"title": "undergraduate".tr, "page": const UndergraduateFullPage()},
  {"title": "admissions".tr, "page": const AdmissionsPage()},
  {"title": "scholarships".tr, "page": const ScholarshipsPage()},
  {"title": "HK/Macau/Taiwan".tr, "page": const HKMacauTaiwanPage()},
  {"title": "graduate".tr, "page": const GraduateAdmissionsPage()},
  {"title": "international".tr, "page": const InternationalStudentsPage()},
];
