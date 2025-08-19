import 'package:flutter/material.dart';

class ReminderItem {
  final String day;
  final TimeOfDay time;
  final String activity;
  bool hasTriggered;

  ReminderItem({
    required this.day,
    required this.time,
    required this.activity,
    this.hasTriggered = false,
  });

  // Convert to JSON for storage (if needed later)
  Map<String, dynamic> toJson() {
    return {
      'day': day,
      'hour': time.hour,
      'minute': time.minute,
      'activity': activity,
      'hasTriggered': hasTriggered,
    };
  }

  factory ReminderItem.fromJson(Map<String, dynamic> json) {
    return ReminderItem(
      day: json['day'],
      time: TimeOfDay(hour: json['hour'], minute: json['minute']),
      activity: json['activity'],
      hasTriggered: json['hasTriggered'] ?? false,
    );
  }

  @override
  String toString() {
    return 'ReminderItem{day: $day, time: ${time.hour}:${time.minute}, activity: $activity}';
  }
}