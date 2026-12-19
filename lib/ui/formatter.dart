String formatMoney(double amount) {
  return '\$${amount.toStringAsFixed(2)}';
}

String formatDateTime(DateTime d) {
  List<String> months = [
    'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun',
    'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'
  ];
  int hour = d.hour % 12;
  if (hour == 0) {
    hour = 12;
  }
  String minute = d.minute.toString().padLeft(2, '0');
  String period = d.hour >= 12 ? 'PM' : 'AM';
  return '${months[d.month - 1]} ${d.day}, ${d.year} · $hour:$minute $period';
}