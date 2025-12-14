import 'package:flutter/material.dart';
import '../models/time_entry.dart';

/// UI widget for one time category
class TimeTile extends StatelessWidget {
  final TimeEntry entry;
  final Function(int) onChanged;

  const TimeTile({
    super.key,
    required this.entry,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        title: Text(entry.name),
        trailing: SizedBox(
          width: 60,
          child: TextField(
            keyboardType: TextInputType.number,
            decoration: const InputDecoration(suffixText: 'h'),
            onChanged: (value) {
              onChanged(int.tryParse(value) ?? 0);
            },
          ),
        ),
      ),
    );
  }
}
