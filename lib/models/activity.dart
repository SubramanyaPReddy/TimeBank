// lib/models/activity.dart

/// Represents one activity logged by the user
/// Example: Sleep - 7.5 hours
class Activity {
  final String name;
  final String category;
  final double hours;

  Activity({
    required this.name,
    required this.category,
    required this.hours,
  });

  /// Convert Activity to JSON (for local storage)
  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'category': category,
      'hours': hours,
    };
  }

  /// Create Activity from JSON
  factory Activity.fromJson(Map<String, dynamic> json) {
    return Activity(
      name: json['name'],
      category: json['category'],
      hours: (json['hours'] as num).toDouble(),
    );
  }
}
