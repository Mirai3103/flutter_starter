import 'package:intl/intl.dart';

class CurrencyFormat {
  static String formatVND(double amount) {
    return NumberFormat.currency(locale: 'vi_VN', symbol: '₫').format(amount);
  }
}
