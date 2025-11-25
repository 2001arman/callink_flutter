import 'package:intl/intl.dart';

class DateFormatter {
  static String format(DateTime date) {
    final now = DateTime.now();

    // Normalize to ignore time part
    final today = DateTime(now.year, now.month, now.day);
    final checkDate = DateTime(date.year, date.month, date.day);

    final difference = today.difference(checkDate).inDays;

    if (difference == 0) {
      // Today → show time
      return DateFormat('HH:mm').format(date);
    } else if (difference == 1) {
      // Yesterday
      return "Yesterday";
    } else if (difference < 7) {
      // Within this week
      return DateFormat('EEEE').format(date); // Monday, Tuesday
    } else {
      // Older
      return DateFormat('dd MMM yyyy').format(date);
    }
  }
}
