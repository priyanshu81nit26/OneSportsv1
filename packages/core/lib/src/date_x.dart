import 'package:intl/intl.dart';

/// Formatting helpers shared by event cards, calendars, and receipts.
extension DateFormatting on DateTime {
  String toShortDate() => DateFormat('d MMM yyyy').format(this);

  String toShortDateTime() => DateFormat('d MMM, h:mm a').format(this);

  String toTimeOnly() => DateFormat('h:mm a').format(this);

  bool isSameDay(DateTime other) =>
      year == other.year && month == other.month && day == other.day;
}
