final List<Map<String, dynamic>> routePoints = const [
  {"name": "Xianlin Campus North Gate", "isPassed": true, "hasBus": false},
  {"name": "Library & Information Center", "isPassed": true, "hasBus": true},
  {"name": "Teaching Building No. 2", "isPassed": false, "hasBus": false},
  {"name": "Student Dormitory Area", "isPassed": false, "hasBus": false},
  {"name": "Athletic Center", "isPassed": false, "hasBus": false},
];
final List<Map<String, dynamic>> schedules = const [
  {"time": "08:00", "route": "Xianlin ➔ Gulou", "status": "Departed", "seats": 0, "type": "Morning"},
  {"time": "08:30", "route": "Xianlin ➔ Gulou", "status": "On Time", "seats": 12, "type": "Morning"},
  {"time": "09:00", "route": "Xianlin ➔ Pukou", "status": "On Time", "seats": 5, "type": "Morning"},
  {"time": "14:30", "route": "Gulou ➔ Xianlin", "status": "On Time", "seats": 20, "type": "Evening"},
  {"time": "17:00", "route": "Pukou ➔ Xianlin", "status": "Delayed", "seats": 8, "type": "Evening"},
];