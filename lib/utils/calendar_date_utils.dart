class CalendarDateUtils
{
  static int getDaysInMonth(DateTime date)
  {
    final month = date.month;
    final year = date.year;
    if (month == 2)
    {
      return _isLeapYear(year) ? 29 : 28;
    }
    if ([4, 6, 9, 11].contains(month))
    {
      return 30;
    }
    return 31;
  }
  static bool _isLeapYear(int year)
  {
    return (year % 4 == 0 && year % 100 != 0) || (year % 400 == 0);
  }
}