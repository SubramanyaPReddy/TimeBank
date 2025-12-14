// lib/widgets/activity_tile.dart

import 'package:flutter/material.dart';
import '../models/activity.dart';

/// Displays a single activity entry in the list
class ActivityTile extends StatelessWidget {
  final Activity activity;

  const ActivityTile(this.activity, {super.key});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      child: ListTile(
        title: Text(activity.name),
        subtitle: Text(activity.category),
        trailing: Text(
          "${activity.hours} h",
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
      ),
    );
  }
}
