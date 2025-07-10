import 'package:mid_journal/src/constants/pref_keys.dart';

class StringUtils {
  static String getMoodKey({ DateTime? date }) {
    final lDate = date ?? DateTime.now();
    return "${PrefKeys.moods}_${lDate.year}_${lDate.month}_${lDate.day}";
  }
}