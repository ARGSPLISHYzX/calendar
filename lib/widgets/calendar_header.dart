import 'package:flutter/material.dart';

class CalendarHeader extends StatelessWidget
{
  final DateTime currentDate;
  final DateTime today;
  final VoidCallback onPrevMonth;
  final VoidCallback onNextMonth;
  final VoidCallback onPrevYear;
  final VoidCallback onNextYear;
  final VoidCallback onBackToToday;
  const CalendarHeader(
      {
    super.key,
    required this.currentDate,
    required this.today,
    required this.onPrevMonth,
    required this.onNextMonth,
    required this.onPrevYear,
    required this.onNextYear,
    required this.onBackToToday,
  });
  @override
  Widget build(BuildContext context)
  {
    final monthNames = [
      'Янв', 'Фев', 'Мар', 'Апр', 'Май', 'Июн',
      'Июл', 'Авг', 'Сен', 'Окт', 'Ноя', 'Дек'
    ];
    final isCurrentMonth = currentDate.month == today.month &&
        currentDate.year == today.year;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              IconButton(onPressed: onPrevYear, icon: const Icon(Icons.arrow_back_ios)),
              Text('${currentDate.year}', style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              IconButton(onPressed: onNextYear, icon: const Icon(Icons.arrow_forward_ios)),
            ],
          ),
          Row(
            children: [
              IconButton(onPressed: onPrevMonth, icon: const Icon(Icons.arrow_back_ios)),
              Text(
                monthNames[currentDate.month - 1],
                style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),
              IconButton(onPressed: onNextMonth, icon: const Icon(Icons.arrow_forward_ios)),
            ],
          ),
          if (!isCurrentMonth)
            TextButton(
              onPressed: onBackToToday,
              child: const Text('Сегодня', style: TextStyle(color: Colors.blue, fontSize: 16)),
            )
          else
            const SizedBox(width: 70),
        ],
      ),
    );
  }
}