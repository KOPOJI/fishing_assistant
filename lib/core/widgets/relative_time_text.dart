import 'dart:async';
import 'package:material_ui/material_ui.dart';
import '../utils/date_formatter.dart';

class RelativeTimeText extends StatefulWidget {
  final DateTime dateTime;
  final TextStyle? style;
  final Duration refreshInterval;

  const RelativeTimeText({
    super.key,
    required this.dateTime,
    this.style,
    this.refreshInterval = const Duration(seconds: 30),
  });

  @override
  State<RelativeTimeText> createState() => _RelativeTimeTextState();
}

class _RelativeTimeTextState extends State<RelativeTimeText> {
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _startTimerIfNeeded();
  }

  @override
  void didUpdateWidget(covariant RelativeTimeText oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.dateTime != widget.dateTime) {
      _timer?.cancel();
      _startTimerIfNeeded();
    }
  }

  void _startTimerIfNeeded() {
    // Запускаем таймер только для свежих записей (младше 6 часов),
    // так как "вчера, в 17:10" или "14 мая" уже не меняются каждую минуту
    final age = DateTime.now().difference(widget.dateTime);
    if (age.inHours >= 6) return;

    _timer = Timer.periodic(widget.refreshInterval, (_) {
      if (mounted) {
        setState(() {});
      }
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final locale = Localizations.localeOf(context).languageCode;
    return Text(
      RelativeDateFormatter.format(widget.dateTime, locale: locale),
      maxLines: 1,
      overflow: TextOverflow.ellipsis,
      style: widget.style,
    );
  }
}
