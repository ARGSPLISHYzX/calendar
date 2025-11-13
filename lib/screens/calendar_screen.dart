import 'package:flutter/material.dart';
import 'package:calendar/models/training_type.dart';
import 'package:calendar/widgets/calendar_header.dart';
import 'package:calendar/widgets/calendar_grid.dart';
import 'package:calendar/screens/training_detail_screen.dart';

class CalendarScreen extends StatefulWidget
{
  const CalendarScreen({super.key});
  @override
  State<CalendarScreen> createState() => _CalendarScreenState();
}
class _CalendarScreenState extends State<CalendarScreen>
{
  DateTime _currentDate = DateTime.now();
  final DateTime _today = DateTime.now();
  final Map<DateTime, TrainingType> _trainingSchedule = {};
  void _nextMonth()
  {
    setState(()
    {
      _currentDate = DateTime(_currentDate.year, _currentDate.month + 1, 1);
    });
  }
  void _prevMonth()
  {
    setState(()
    {
      _currentDate = DateTime(_currentDate.year, _currentDate.month - 1, 1);
    });
  }
  void _nextYear()
  {
    setState(()
    {
      _currentDate = DateTime(_currentDate.year + 1, _currentDate.month, 1);
    });
  }
  void _prevYear()
  {
    setState(()
    {
      _currentDate = DateTime(_currentDate.year - 1, _currentDate.month, 1);
    });
  }
  void _backToToday()
  {
    setState(()
    {
      _currentDate = DateTime.now();
    });
  }
  void _setTrainingForDate(DateTime date, TrainingType type)
  {
    setState(()
    {
      if (type == TrainingType.none)
      {
        _trainingSchedule.remove(date);
      }
      else
      {
        _trainingSchedule[date] = type;
      }
    });
  }
  @override
  Widget build(BuildContext context)
  {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Календарь тренировок'),
        centerTitle: true,
      ),
      body: Column(
        children: [
          CalendarHeader(
            currentDate: _currentDate,
            today: _today,
            onPrevMonth: _prevMonth,
            onNextMonth: _nextMonth,
            onPrevYear: _prevYear,
            onNextYear: _nextYear,
            onBackToToday: _backToToday,
          ),
          const SizedBox(height: 8),
          Expanded(
            child: CalendarGrid(
              currentDate: _currentDate,
              today: _today,
              trainingSchedule: _trainingSchedule,
              onDateTapped: (date)
              {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => TrainingDetailScreen(
                      date: date,
                      currentType: _trainingSchedule[date] ?? TrainingType.none,
                      onSaved: (type) => _setTrainingForDate(date, type),
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}