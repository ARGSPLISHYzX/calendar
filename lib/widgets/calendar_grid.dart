import 'package:flutter/material.dart';
import 'package:calendar/utils/calendar_date_utils.dart';
import 'package:calendar/models/training_type.dart';
class CalendarGrid extends StatelessWidget
{
  final DateTime currentDate;
  final DateTime today;
  final Map<DateTime, TrainingType> trainingSchedule;
  final void Function(DateTime) onDateTapped;
  const CalendarGrid({
    super.key,
    required this.currentDate,
    required this.today,
    required this.trainingSchedule,
    required this.onDateTapped,
  });
  @override
  Widget build(BuildContext context)
  {
    final daysInMonth = CalendarDateUtils.getDaysInMonth(currentDate);
    final firstDayOfMonth = DateTime(currentDate.year, currentDate.month, 1);
    final startingWeekday = firstDayOfMonth.weekday % 7;
    final List<Widget> cells = [];
    for (int i = 0; i < startingWeekday; i++)
    {
      cells.add(const CalendarCell(text: '', isOtherMonth: true));
    }
    for (int day = 1; day <= daysInMonth; day++)
    {
      final date = DateTime(currentDate.year, currentDate.month, day);
      final isToday = date.year == today.year && date.month == today.month && date.day == today.day;
      final trainingType = trainingSchedule[date];
      cells.add(CalendarCell(
        text: '$day',
        isToday: isToday,
        trainingType: trainingType,
        onTap: () => onDateTapped(date),
      ));
    }
    while (cells.length < 42)
    {
      cells.add(const CalendarCell(text: '', isOtherMonth: true));
    }
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              for (final day in ['Пн', 'Вт', 'Ср', 'Чт', 'Пт', 'Сб', 'Вс'])
                Text(
                  day,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                    color: Colors.grey,
                  ),
                ),
            ],
          ),
        ),
        const SizedBox(height: 8),
        Expanded(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 7,
                childAspectRatio: 1.5,
              ),
              itemCount: cells.length,
              itemBuilder: (context, index) => cells[index],
            ),
          ),
        ),
      ],
    );
  }
}
class CalendarCell extends StatelessWidget
{
  final String text;
  final bool isToday;
  final TrainingType? trainingType;
  final bool isOtherMonth;
  final VoidCallback? onTap;
  const CalendarCell({
    super.key,
    required this.text,
    this.isToday = false,
    this.trainingType,
    this.isOtherMonth = false,
    this.onTap,
  });
  @override
  Widget build(BuildContext context)
  {
    final textColor = isOtherMonth
        ? Colors.grey[400]
        : (isToday ? Colors.white : Theme.of(context).colorScheme.onSurface);
    final bgColor = isToday
        ? Theme.of(context).colorScheme.primary
        : (trainingType != null && trainingType != TrainingType.none
        ? trainingType!.color
        : Colors.transparent);
    return GestureDetector(
      onTap: onTap,
      child: Container(
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: bgColor,
          shape: BoxShape.circle,
        ),
        child: Text(
          text,
          style: TextStyle(
            color: textColor,
            fontWeight: FontWeight.bold,
            fontSize: 18,
          ),
        ),
      ),
    );
  }
}