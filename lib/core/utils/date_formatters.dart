// Centralized date/time formatting helpers used throughout the app.
// Avoids repetitive inline date logic and ensures consistent display.
class DateFormatters {
  // Index 0 is empty so month numbers (1-12) map directly.
  static const List<String> _fullMonths = [
    '', 'January', 'February', 'March', 'April', 'May', 'June',
    'July', 'August', 'September', 'October', 'November', 'December',
  ];

  static const List<String> _shortMonths = [
    '', 'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun',
    'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec',
  ];

  // DateTime.weekday is 1 (Mon) .. 7 (Sun) — subtract 1 for index.
  static const List<String> _days = [
    'Monday', 'Tuesday', 'Wednesday', 'Thursday', 'Friday', 'Saturday', 'Sunday',
  ];

  static const List<String> _shortDays = [
    'Sun', 'Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat',
  ];

  // "Monday, January 1, 2026"
  static String formatFullDate(DateTime dt) {
    return '${_days[dt.weekday - 1]}, ${_fullMonths[dt.month]} ${dt.day}, ${dt.year}';
  }

  // "Jan 1, 2026"
  static String formatShortDate(DateTime dt) {
    return '${_shortMonths[dt.month]} ${dt.day}, ${dt.year}';
  }

  // Converts 24h DateTime to 12h string with AM/PM.
  static String formatTime12h(DateTime dt) {
    final hour = dt.hour == 0 ? 12 : (dt.hour > 12 ? dt.hour - 12 : dt.hour);
    final ampm = dt.hour >= 12 ? 'PM' : 'AM';
    return '$hour:${dt.minute.toString().padLeft(2, '0')} $ampm';
  }

  static String formatTime24h(DateTime dt) {
    return '${dt.hour.toString().padLeft(2, '0')}:${dt.minute.toString().padLeft(2, '0')}';
  }

  // Human-readable duration — e.g., 90 → "1h 30min".
  static String formatDuration(int minutes) {
    if (minutes < 60) return '${minutes}min';
    final hours = minutes ~/ 60;
    final remaining = minutes % 60;
    if (remaining == 0) return '${hours}h';
    return '${hours}h ${remaining}min';
  }

  static String getShortDayName(int weekday) {
    return _shortDays[weekday % 7];
  }

  static String getFullMonthName(int month) {
    return _fullMonths[month];
  }

  static String getShortMonthName(int month) {
    return _shortMonths[month];
  }
}
