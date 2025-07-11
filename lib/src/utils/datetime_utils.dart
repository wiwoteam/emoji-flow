import 'package:intl/intl.dart';

class DatetimeUtils {
  static String formatCustomDate(DateTime date) {
    final now = DateTime.now();
    final yesterday = DateTime(now.year, now.month, now.day - 1);

    final isYesterday = date.year == yesterday.year &&
        date.month == yesterday.month &&
        date.day == yesterday.day;

    final dayLabel = isYesterday
        ? 'Yesterday'
        : DateFormat.EEEE().format(date); // Monday, Tuesday...

    final dateLabel = DateFormat('d MMMM').format(date); // 12 July

    return '$dayLabel, $dateLabel';
  }


  static bool isToday(DateTime thiz, DateTime that) {
    return thiz.year == that.year &&
        thiz.month == that.month &&
        thiz.day == that.day;
  }


  static bool isSameDay(DateTime thiz, DateTime that) {
    return thiz.year == that.year &&
        thiz.month == that.month &&
        thiz.day == that.day;
  }
}
