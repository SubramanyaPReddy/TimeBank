import 'package:flutter/material.dart';
import 'package:percent_indicator/linear_percent_indicator.dart';

class AllocationBar extends StatelessWidget {
  final String title;
  final double percent;
  final Color color;

  const AllocationBar(this.title, this.percent, this.color, {super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title),
        const SizedBox(height: 6),
        LinearPercentIndicator(
          lineHeight: 10,
          percent: percent,
          progressColor: color,
          backgroundColor: Colors.grey.shade800,
          barRadius: const Radius.circular(20),
        ),
        const SizedBox(height: 12),
      ],
    );
  }
}
