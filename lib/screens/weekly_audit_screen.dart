import 'package:flutter/material.dart';
import '../models/time_entry.dart';

class WeeklyReviewScreen extends StatelessWidget {
  final List<TimeEntry> entries;

  const WeeklyReviewScreen(this.entries, {super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Weekly Review")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "Weekly Time Audit",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            ...entries.map((e) => Text("${e.name}: ${e.hours * 7} hours/week")),
            const SizedBox(height: 20),
            const Text(
              "Insight:",
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            const Text(
              "Consistency matters more than perfection. "
              "Your time habits define your outcomes.",
            ),
          ],
        ),
      ),
    );
  }
}
