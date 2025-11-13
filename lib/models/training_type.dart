import 'package:flutter/material.dart';
enum TrainingType
{
  none,
  legs,
  back,
  arms,
  chest,
  fullbody,
}
extension TrainingTypeExtension on TrainingType
{
  String get name
  {
    switch (this)
    {
      case TrainingType.legs:
        return 'День ног';
      case TrainingType.back:
        return 'День спины';
      case TrainingType.arms:
        return 'День рук';
      case TrainingType.chest:
        return 'День груди';
      case TrainingType.fullbody:
        return 'Фуллбади';
      default:
        return 'Без тренировки';
    }
  }
  Color get color
  {
    switch (this)
    {
      case TrainingType.legs:
        return Colors.yellow[700] ?? Colors.yellow;
      case TrainingType.back:
        return Colors.green[700] ?? Colors.green;
      case TrainingType.arms:
        return Colors.orange[700] ?? Colors.orange;
      case TrainingType.chest:
        return Colors.red[700] ?? Colors.red;
      case TrainingType.fullbody:
        return Colors.purple[700] ?? Colors.purple;
      default:
        return Colors.transparent;
    }
  }
}