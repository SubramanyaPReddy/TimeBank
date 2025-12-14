import 'package:flutter/material.dart';
import '../services/local_storage.dart';
import '../services/gemini_service.dart';

class AIInsightsScreen extends StatefulWidget {
  final String date;
  const AIInsightsScreen(this.date, {super.key});

  @override
  State<AIInsightsScreen> createState() => _AIInsightsScreenState();
}

class _AIInsightsScreenState extends State<AIInsightsScreen> {
  String insights = "Analyzing...";

  @override
  void initState() {
    super.initState();
    _analyze();
  }

  void _analyze() async {
    final activities =
        await LocalStorageService.getActivities(widget.date);
    insights = await GeminiService.getInsights(activities);
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("AI Insights")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Text(insights),
      ),
    );
  }
}
