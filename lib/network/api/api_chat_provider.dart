import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import '../../sever_url_and_list/list_text_ai.dart';

class ChatProvider extends ChangeNotifier {
  final List<Map<String, String>> _messages = [];
  bool _isLoading = false;

  List<Map<String, String>> get messages => _messages;

  bool get isLoading => _isLoading;

  final String _apiKey = "YOUR_API_KEY_HERE";

  Future<void> sendMessage(String text) async {
    if (text.trim().isEmpty) return;
    final userText = text.trim();
    final lowerUserText = userText.toLowerCase();
    _messages.add({"role": "user", "content": userText});
    _isLoading = true;
    notifyListeners();
    String? localMatch;
    int highestScore = 0;
    for (var entry in schoolInfo.values) {
      final List<String> keywords = (entry["keywords"] as List)
          .map((e) => e.toString().toLowerCase())
          .toList();
      int currentScore = 0;
      for (var key in keywords) {
        if (lowerUserText.contains(key)) {
          currentScore++;
        }
      }
      if (currentScore > highestScore) {
        highestScore = currentScore;

        bool isChinese = RegExp(r'[\u4e00-\u9fa5]').hasMatch(userText);
        bool isKhmer = RegExp(r'[\u1780-\u17FF]').hasMatch(userText);

        if (isKhmer && entry.containsKey("kh")) {
          localMatch = entry["kh"];
        } else if (isChinese && entry.containsKey("cn")) {
          localMatch = entry["cn"];
        } else {
          localMatch = entry["en"];
        }
      }
    }
    if (localMatch != null && highestScore > 0) {
      await Future.delayed(const Duration(milliseconds: 500));
      _messages.add({"role": "assistant", "content": localMatch});
      _isLoading = false;
      notifyListeners();
      return;
    }

    final url = Uri.parse(
      'https://generativelanguage.googleapis.com/v1beta/models/gemini-2.0-flash:generateContent?key=$_apiKey',
    );

    try {
      final response = await http.post(
        url,
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({
          "contents": [
            {
              "role": "user",
              "parts": [
                {"text": userText},
              ],
            },
          ],
        }),
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(utf8.decode(response.bodyBytes));
        String reply =
            data['candidates']?[0]?['content']?['parts']?[0]?['text'] ??
            "No response.";
        _messages.add({"role": "assistant", "content": reply});
      } else {
        _messages.add({
          "role": "assistant",
          "content": "Error ${response.statusCode}: AI service unavailable.",
        });
      }
    } catch (e) {
      _messages.add({
        "role": "assistant",
        "content": "Connection error. Please check your internet.",
      });
    }
    _isLoading = false;
    notifyListeners();
  }

  void clearChat() {
    _messages.clear();
    notifyListeners();
  }
}
