import 'package:intl/intl.dart';

abstract final class RelativeDateFormatter {
  static String format(DateTime date, {String locale = 'ru'}) {
    final now = DateTime.now();
    final diff = now.difference(date);
    final isRu = locale == 'ru';

    // 1. Меньше минуты
    if (diff.inSeconds < 60 && !diff.isNegative) {
      return isRu ? 'только что' : 'just now';
    }

    // 2. Меньше часа -> "15 минут назад"
    if (diff.inMinutes < 60 && !diff.isNegative) {
      final m = diff.inMinutes;
      if (isRu) {
        return '$m ${_pluralRu(m, 'минуту', 'минуты', 'минут')} назад';
      }
      return '$m ${m == 1 ? 'minute' : 'minutes'} ago';
    }

    // 3. Меньше 6 часов -> "3 часа назад"
    if (diff.inHours < 6 && !diff.isNegative) {
      final h = diff.inHours;
      if (isRu) {
        return '$h ${_pluralRu(h, 'час', 'часа', 'часов')} назад';
      }
      return '$h ${h == 1 ? 'hour' : 'hours'} ago';
    }

    final timeStr = DateFormat.Hm().format(date); // например, "17:10"
    final today = DateTime(now.year, now.month, now.day);
    final targetDay = DateTime(date.year, date.month, date.day);
    final daysDiff = today.difference(targetDay).inDays;

    // 4. Сегодня (более 6 часов назад) -> "сегодня, в 06:42"
    if (daysDiff == 0) {
      return isRu ? 'сегодня, в $timeStr' : 'today at $timeStr';
    }

    // 5. Вчера -> "вчера, в 17:10"
    if (daysDiff == 1) {
      return isRu ? 'вчера, в $timeStr' : 'yesterday at $timeStr';
    }

    // 6. В этом году -> "14 мая, 17:10"
    if (date.year == now.year) {
      final dateStr = DateFormat('d MMM', locale).format(date);
      return '$dateStr, $timeStr';
    }

    // 7. Прошлые годы -> "14.05.2025"
    return DateFormat('dd.MM.yyyy').format(date);
  }

  static String _pluralRu(int n, String form1, String form2, String form5) {
    final mod100 = n % 100;
    if (mod100 >= 11 && mod100 <= 19) return form5;
    return switch (n % 10) {
      1 => form1,
      2 || 3 || 4 => form2,
      _ => form5,
    };
  }
}

