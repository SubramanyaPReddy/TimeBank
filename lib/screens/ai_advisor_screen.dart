import 'package:flutter/material.dart';
import '../widgets/advisor_card.dart';

class AIAdvisorScreen extends StatelessWidget {
  const AIAdvisorScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("AI Advisor")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: const [
            AdvisorCard(
              title: "Your Netflix expense is… concerning.",
              message: "You exceeded your allocated budget by 7 hours.",
              color: Colors.redAccent,
            ),
            AdvisorCard(
              title: "Balance Recommendation: Prioritize Sleep!",
              message: "Sleep underspent by 1.5h/night.",
              color: Colors.greenAccent,
            ),
            AdvisorCard(
              title: "Goal-Based Shift: Marathon Training",
              message: "Move 1.5h/day from Social to Fitness.",
              color: Colors.cyanAccent,
            ),
          ],
        ),
      ),
    );
  }
}
