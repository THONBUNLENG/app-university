import 'package:school_app/extension/string_extension.dart';

class News {
  final String title, date, image, category, content;

  News({
    required this.title,
    required this.date,
    required this.image,
    required this.category,
    this.content = "Detailed information about this event will be shown here...",
  });
}

final List<News> newsList = [
  News(
    title: "Nanjing University Welcome New Students for 2026".tr,
    date: "2026-01-20",
    image: "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcR_nSzqNmu0tkVovcacDlzCAlSoVi_8Xvnmcw&s",
    category: "Education".tr,
  ),
  News(
    title: "New Achievement in AI Research at NJU".tr,
    date: "2026-01-18",
    image: "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRwsaww8yA-fHeFUsnNutA5kGuQtXwHw16ZCg&s",
    category: "Technology".tr,
  ),
  News(
    title: "Nanjing University - Chinese Government Scholarship".tr,
    date: "Deadline: Nov 1, 2025 – Jan 20, 2026".tr,
    image: "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQNKn0zR-Ntnt_mNu4hWdxaJaGF_vfMF82S2w&s",
    category: "Scholarship".tr,
  ),
];

final List<Map<String, dynamic>> announcementData = [
  {
    "text": "Nanjing University\nExchange Programme".tr,
    "important": true,
    "image": "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcT-LePEqVAkMMPFtKiI3CXFyHLXmpR0LCfr-A&s",
  },
  {
    "text": "System Update\nMaintenance".tr,
    "important": true,
    "image": "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcR5rs9OVovo6zQRGv4EMtXvkpPkDcas3k0wqg&s",
  },
  {
    "text": "Library Hours\nExtended".tr,
    "important": false,
    "image": "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRDwRmOmjQBGBtDWouYb-mxIaeKDLi3HD5bqg&s",
  },
];