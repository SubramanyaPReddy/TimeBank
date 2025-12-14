import 'package:flutter/material.dart';
import '../models/activity.dart';
import '../services/local_storage.dart';

class AddActivityScreen extends StatefulWidget {
  final String date;
  const AddActivityScreen(this.date, {super.key});

  @override
  State<AddActivityScreen> createState() =>
      _AddActivityScreenState();
}

class _AddActivityScreenState extends State<AddActivityScreen> {
  final nameCtrl = TextEditingController();
  final hoursCtrl = TextEditingController();
  String category = "Sleep";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Add Activity")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(decoration: const InputDecoration(labelText: "Activity Name"), controller: nameCtrl),
            DropdownButton<String>(
              value: category,
              items: ["Sleep", "Work", "Leisure", "Fitness"]
                  .map((e) => DropdownMenuItem(value: e, child: Text(e)))
                  .toList(),
              onChanged: (v) => setState(() => category = v!),
            ),
            TextField(
              decoration: const InputDecoration(labelText: "Hours"),
              controller: hoursCtrl,
              keyboardType: TextInputType.number,
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () async {
                await LocalStorageService.saveActivity(
                  widget.date,
                  Activity(
                    name: nameCtrl.text,
                    category: category,
                    hours: double.parse(hoursCtrl.text),
                  ),
                );
                Navigator.pop(context);
              },
              child: const Text("Save"),
            )
          ],
        ),
      ),
    );
  }
}
