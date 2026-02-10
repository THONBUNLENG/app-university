import 'package:dio/dio.dart';
import 'package:http_parser/http_parser.dart';
import 'dart:io';

class RepairService {
  static const String _baseUrl =
      "https://69840bc0885008c00dafe9bf.mockapi.io/test";

  static final Dio _dio = Dio(BaseOptions(
    baseUrl: _baseUrl,
    connectTimeout: const Duration(seconds: 20),
    receiveTimeout: const Duration(seconds: 20),
    headers: {
      'Accept': 'application/json',
    },
  ));

  static Future<Map<String, dynamic>> fetchStatus() async {
    try {
      final response = await _dio.get("/status");

      if (response.statusCode == 200 && response.data is Map) {
        return Map<String, dynamic>.from(response.data);
      }

      return {"status": "No active request", "progress": 0.0};
    } catch (e) {
      return {"status": "Offline Mode", "progress": 0.0};
    }
  }

  static Future<Response> submitReport({
    required String category,
    required String location,
    required String description,
    File? imageFile,
  }) async {
    final Map<String, dynamic> dataMap = {
      "category": category,
      "location": location,
      "description": description,
    };

    if (imageFile != null) {
      String fileName = imageFile.path.split('/').last;
      dataMap["image"] = await MultipartFile.fromFile(
        imageFile.path,
        filename: fileName,
        contentType: MediaType("image", "jpeg"),
      );
    }

    final FormData formData = FormData.fromMap(dataMap);

    return await _dio.post(
      "/repairs",
      data: formData,
    );
  }
}
