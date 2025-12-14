import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/activity.dart';

class GeminiService {
  static const _apiKey =
      "AIzaSyBXaMPF0v--_-hcVtMH9AZPbt2TNBvqSSw";

  static Future<String> getInsights(List<Activity> activities) async {
    final summary = activities
        .map((a) => "${a.category}: ${a.hours}h")
        .join(", ");

    final prompt = """
Analyze today's time usage: $summary.

Rules:
- If Sleep > 8h → warn oversleeping
- If Work < 6h → warn low productivity
- If Leisure > 3h → suggest reduction

Give 3 short insights in a strict but friendly tone.
""";

    final response = await http.post(
      Uri.parse(
          "https://generativelanguage.googleapis.com/v1beta/models/gemini-2.5-flash:generateContent"),
      headers: {
        "Content-Type": "application/json",
        "x-goog-api-key": _apiKey
      },
      body: jsonEncode({
        "contents": [
          {
            "parts": [
              {"text": prompt}
            ]
          }
        ]
      }),
    );

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      return data["candidates"][0]["content"]["parts"][0]["text"];
    } else {
      return "AI could not generate insights.";
    }
  }
}
