import 'package:flutter/material.dart';
import 'screens/calendar_screen.dart';

void main()
{
  runApp(const CalendarApp());
}

class CalendarApp extends StatelessWidget
{
  const CalendarApp({super.key});

  @override
  Widget build(BuildContext context)
  {
    return MaterialApp(
      title: 'Calendar',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
      ),
      home: const CalendarScreen(),
    );
  }
}