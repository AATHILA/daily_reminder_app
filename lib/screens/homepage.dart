import 'package:flutter/material.dart';
import 'dart:async';
import '../main.dart';
import '../models/reminder_item.dart';
import '../utils/constants.dart';
import '../services/notification_service.dart';

class HomePage extends StatefulWidget {
  @override
  _HomePageState createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  String? selectedDay;
  TimeOfDay? selectedTime;
  String? selectedActivity;
  List<ReminderItem> reminders = [];
  Timer? _timer;
  final NotificationService _notificationService = NotificationService();

  @override
  void initState() {
    super.initState();
    _startTimer();
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  void _startTimer() {
    _timer = Timer.periodic(Duration(seconds: 1), (timer) {
      _checkReminders();
    });
  }

  void _checkReminders() {
    final now = DateTime.now();
    final currentDay = _getCurrentDay(now.weekday);
    final currentTime = TimeOfDay(hour: now.hour, minute: now.minute);

    for (var reminder in reminders) {
      if (reminder.day == currentDay &&
          reminder.time.hour == currentTime.hour &&
          reminder.time.minute == currentTime.minute &&
          !reminder.hasTriggered) {
        reminder.hasTriggered = true;
        _showReminderAlert(reminder);
        _notificationService.playSound();
      }
    }
  }

  String _getCurrentDay(int weekday) {
    switch (weekday) {
      case 1: return 'Monday';
      case 2: return 'Tuesday';
      case 3: return 'Wednesday';
      case 4: return 'Thursday';
      case 5: return 'Friday';
      case 6: return 'Saturday';
      case 7: return 'Sunday';
      default: return 'Monday';
    }
  }

  void _showReminderAlert(ReminderItem reminder) {
    showDialog(

      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text('Reminder Alert!',style: TextStyle(fontWeight:FontWeight.bold),),
          backgroundColor: Colors.cyan.shade50,
          content: Text(
            'Time for : ${reminder.activity}\n'
                'Day : ${reminder.day}\n'
                'Time : ${reminder.time.format(context)}',
            textAlign: TextAlign.justify,
           style:  TextStyle(fontSize: screenWidth! * 0.038),
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
              },
              child: Text('OK'),
            ),
          ],
        );
      },
    );
  }

  Future<void> _selectTime(BuildContext context) async {
    final TimeOfDay? picked = await showTimePicker(
      context: context,
      initialTime: selectedTime ?? TimeOfDay.now(),
    );
    if (picked != null && picked != selectedTime) {
      setState(() {
        selectedTime = picked;
      });
    }
  }

  void _addReminder() {
    if (selectedDay != null && selectedTime != null && selectedActivity != null) {
      setState(() {
        reminders.add(ReminderItem(
          day: selectedDay!,
          time: selectedTime!,
          activity: selectedActivity!,
        ));

        selectedDay = null;
        selectedTime = null;
        selectedActivity = null;
      });

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Reminder added successfully!')),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Please select day, time, and activity')),
      );
    }
  }

  void _deleteReminder(int index) {
    setState(() {
      reminders.removeAt(index);
    });
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(
        title: Center(child: Text('Daily Reminder App')),
        backgroundColor: Colors.blue[900],
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: EdgeInsets.all(screenWidth! * 0.04),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Card(
              elevation: 4,
              child: Padding(
                padding: EdgeInsets.all(screenWidth! * 0.04),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Text(
                      'Add New Reminder',
                      style: Theme.of(context).textTheme.headlineSmall,
                    ),
                    SizedBox(height: screenHeight! * 0.02),


                    DropdownButtonFormField<String>(
                      decoration: InputDecoration(
                        labelText: 'Select Day',
                        border: OutlineInputBorder(),
                      ),
                      value: selectedDay,
                      items: AppConstants.daysOfWeek.map((String day) {
                        return DropdownMenuItem<String>(
                          value: day,
                          child: Text(day),
                        );
                      }).toList(),
                      onChanged: (String? newValue) {
                        setState(() {
                          selectedDay = newValue;
                        });
                      },
                    ),
                    SizedBox(height: screenHeight! * 0.02),


                    InkWell(
                      onTap: () => _selectTime(context),
                      child: InputDecorator(
                        decoration: InputDecoration(
                          labelText: 'Select Time',
                          border: OutlineInputBorder(),
                        ),
                        child: Text(
                          selectedTime != null
                              ? selectedTime!.format(context)
                              : 'Tap to select time',
                          style: TextStyle(
                            fontSize: 16,
                            color: selectedTime != null ? Colors.black : Colors.grey[600],
                          ),
                        ),
                      ),
                    ),
                    SizedBox(height: screenHeight! * 0.02),


                    DropdownButtonFormField<String>(
                      decoration: InputDecoration(
                        labelText: 'Select Activity',
                        border: OutlineInputBorder(),
                      ),
                      value: selectedActivity,
                      items: AppConstants.activities.map((String activity) {
                        return DropdownMenuItem<String>(
                          value: activity,
                          child: Text(activity),
                        );
                      }).toList(),
                      onChanged: (String? newValue) {
                        setState(() {
                          selectedActivity = newValue;
                        });
                      },
                    ),
                    SizedBox(height: screenHeight! * 0.025),

                    ElevatedButton(
                      onPressed: _addReminder,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.blue[900],
                        foregroundColor: Colors.white,
                        padding: EdgeInsets.symmetric(vertical: screenHeight! * 0.015),
                      ),
                      child: Text('Add Reminder'),
                    ),
                  ],
                ),
              ),

            ),
            SizedBox(height: screenHeight! * 0.025),

            Text(
              'Active Reminders',
              style: Theme.of(context).textTheme.headlineSmall,
            ),
            SizedBox(height: screenHeight! * 0.012),

            Expanded(
              child: reminders.isEmpty
                  ? Center(
                child: Text(
                  'No reminders added yet',
                  style: TextStyle(
                    fontSize: 16,
                    color: Colors.grey[600],
                  ),
                ),
              )
                  : ListView.builder(
                itemCount: reminders.length,
                itemBuilder: (context, index) {
                  final reminder = reminders[index];
                  return Card(
                    margin: EdgeInsets.symmetric(vertical: screenHeight! * 0.005),
                    child: ListTile(
                      leading: Icon(
                        Icons.notifications_active,
                        color: Colors.blue[900],
                      ),
                      title: Text(reminder.activity),
                      subtitle: Text(
                        '${reminder.day} at ${reminder.time.format(context)}',
                      ),
                      trailing: IconButton(
                        icon: Icon(Icons.delete, color: Colors.red),
                        onPressed: () => _deleteReminder(index),
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}