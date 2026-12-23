String formatMoney(double amount) {
  final cents = (amount * 100).round();
  final dollars = cents.abs() ~/ 100;
  final remainingCents = (cents.abs() % 100).toString().padLeft(2, '0');
  final sign = cents < 0 ? '-' : '';
  return '\$$sign$dollars.$remainingCents';
}

String formatDateTime(DateTime d) {
  List<String> months = [
    'Jan',
    'Feb',
    'Mar',
    'Apr',
    'May',
    'Jun',
    'Jul',
    'Aug',
    'Sep',
    'Oct',
    'Nov',
    'Dec',
  ];
  int hour = d.hour % 12;
  if (hour == 0) {
    hour = 12;
  }
  String minute = d.minute.toString().padLeft(2, '0');
  String period = d.hour >= 12 ? 'PM' : 'AM';
  return '${months[d.month - 1]} ${d.day}, ${d.year} · $hour:$minute $period';
}
