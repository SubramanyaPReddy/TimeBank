import 'package:flutter/material.dart';
import '../models/time_entry.dart';
import '../widgets/time_tile.dart';
import '../services/gemini_service.dart';
import 'weekly_audit_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  List<TimeEntry> entries = [
    TimeEntry(name: 'Sleep', hours: 8),
    TimeEntry(name: 'Work', hours: 8),
    TimeEntry(name: 'Study', hours: 2),
    TimeEntry(name: 'Netflix', hours: 2),
    TimeEntry(name: 'Exercise', hours: 1),
    TimeEntry(name: 'Other', hours: 3),
  ];

  String aiFeedback = "";

  int get totalHours =>
      entries.fold(0, (sum, e) => sum + e.hours);

  void getAIAdvice() async {
    final prompt =
        "My daily time usage is: ${entries.map((e) => "${e.name}: ${e.hours}h").join(', ')}. "
        "Give productivity advice in a humorous way.";

    final result = await GeminiService.getSuggestion(prompt);

    setState(() {
      aiFeedback = result;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('TimeBank')),
      body: Column(
        children: [
          Expanded(
            child: ListView(
              children: entries.map((entry) {
                return TimeTile(
                  entry: entry,
                  onChanged: (val) {
                    setState(() => entry.hours = val);
                  },
                );
              }).toList(),
            ),
          ),
          Text("Total: $totalHours / 24 hours"),
          ElevatedButton(
            onPressed: getAIAdvice,
            child: const Text("Ask AI for Advice"),
          ),
          if (aiFeedback.isNotEmpty)
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Text(aiFeedback),
            ),
          TextButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => WeeklyReviewScreen(entries),
                ),
              );
            },
            child: const Text("Weekly Review"),
          ),
        ],
      ),
    );
  }
}
