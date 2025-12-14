import 'package:flutter/material.dart';

class AdvisorCard extends StatelessWidget {
  final String title;
  final String message;
  final Color color;

  const AdvisorCard({
    super.key,
    required this.title,
    required this.message,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      shape: RoundedRectangleBorder(
        side: BorderSide(color: color),
        borderRadius: BorderRadius.circular(12),
      ),
      margin: const EdgeInsets.only(bottom: 16),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title,
                style: TextStyle(color: color, fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            Text(message),
            const SizedBox(height: 8),
            ElevatedButton(
              onPressed: () {},
              child: const Text("Apply"),
            ),
          ],
        ),
      ),
    );
  }
}
