import 'package:flutter/material.dart';
import 'package:calendar/models/training_type.dart';

class TrainingDetailScreen extends StatelessWidget
{
  final DateTime date;
  final TrainingType currentType;
  final void Function(TrainingType) onSaved;
  const TrainingDetailScreen(
      {
    super.key,
    required this.date,
    required this.currentType,
    required this.onSaved,
  });
  @override
  Widget build(BuildContext context)
  {
    return Scaffold(
      appBar: AppBar(
        title: Text('Тренировка на ${_formatDate(date)}'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Назначить тренировку?',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
            ),
            const SizedBox(height: 24),
            DropdownButtonFormField<TrainingType>(
              initialValue: currentType,
              decoration: const InputDecoration(
                labelText: 'Тип тренировки',
                border: OutlineInputBorder(),
              ),
              items: [
                const DropdownMenuItem<TrainingType>(
                  value: TrainingType.none,
                  child: Text('Без тренировки'),
                ),
                ...TrainingType.values
                    .where((type) => type != TrainingType.none)
                    .map((type) {
                  return DropdownMenuItem<TrainingType>(
                    value: type,
                    child: Text(type.name),
                  );
                }).toList(),
              ],
              onChanged: (value) {
                onSaved(value ?? TrainingType.none);
              },
            ),
            const SizedBox(height: 32),
            ElevatedButton(
              onPressed: () => Navigator.pop(context),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.blue,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
                textStyle: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              child: const Text('Готово'),
            ),
          ],
        ),
      ),
    );
  }

  String _formatDate(DateTime date)
  {
    final monthNames = [
      'января', 'февраля', 'марта', 'апреля', 'мая', 'июня',
      'июля', 'августа', 'сентября', 'октября', 'ноября', 'декабря'
    ];
    return '${date.day} ${monthNames[date.month - 1]}';
  }
}