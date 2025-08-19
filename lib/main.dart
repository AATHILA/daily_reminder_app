import 'package:daily_routine_reminder_app/screens/homepage.dart';
import 'package:flutter/material.dart';
void main() {
  runApp(MyApp());
}
double? screenWidth;
double? screenHeight;
class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    screenWidth = MediaQuery.of(context).size.width;
    screenHeight = MediaQuery.of(context).size.height;
    return MaterialApp(
        title: 'Daily Reminder App',
        theme: ThemeData(
          primarySwatch: Colors.blue,
          visualDensity: VisualDensity.adaptivePlatformDensity,
        ),
        home:  HomePage());
        }


    }

