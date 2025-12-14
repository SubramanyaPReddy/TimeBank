import 'package:flutter/material.dart';
import 'package:percent_indicator/circular_percent_indicator.dart';

class TimeWalletRing extends StatelessWidget {
  const TimeWalletRing({super.key});

  @override
  Widget build(BuildContext context) {
    return CircularPercentIndicator(
      radius: 120,
      lineWidth: 14,
      percent: 0.7,
      center: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: const [
          Text("16.8", style: TextStyle(fontSize: 36)),
          Text("Hours Remaining",
              style: TextStyle(color: Colors.grey)),
        ],
      ),
      circularStrokeCap: CircularStrokeCap.round,
      backgroundColor: Colors.grey.shade800,
      linearGradient: const LinearGradient(
        colors: [Colors.cyanAccent, Colors.purpleAccent],
      ),
    );
  }
}
