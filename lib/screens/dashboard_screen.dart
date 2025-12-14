import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../models/activity.dart';
import '../services/local_storage.dart';
import '../widgets/activity_tile.dart';
import 'add_activity_screen.dart';
import 'ai_insights_screen.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  late String today;
  List<Activity> activities = [];

  @override
  void initState() {
    super.initState();
    today = DateFormat('yyyy-MM-dd').format(DateTime.now());
    _load();
  }

  void _load() async {
    activities = await LocalStorageService.getActivities(today);
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Time Wallet – $today")),
      body: Column(
        children: [
          Expanded(
            child: ListView(
              children: activities
                  .map((a) => ActivityTile(a))
                  .toList(),
            ),
          ),
          Row(
            children: [
              Expanded(
                child: ElevatedButton(
                  child: const Text("Add Activity"),
                  onPressed: () async {
                    await Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => AddActivityScreen(today),
                      ),
                    );
                    _load();
                  },
                ),
              ),
              Expanded(
                child: ElevatedButton(
                  child: const Text("AI Insights"),
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) =>
                            AIInsightsScreen(today),
                      ),
                    );
                  },
                ),
              ),
            ],
          )
        ],
      ),
    );
  }
}
