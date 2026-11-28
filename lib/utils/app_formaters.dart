import 'package:intl/intl.dart';

class AppFormatters {
  static final currency = NumberFormat.currency(locale: 'pt_BR', symbol: 'R\$');

  static final decimal = NumberFormat('#,##0.00', 'pt_BR');

  static final percent = NumberFormat.percentPattern('pt_BR');

  static final date = DateFormat('dd/MM/yyyy', 'pt_BR');

  static final dateTime = DateFormat('dd/MM/yyyy HH:mm', 'pt_BR');

  static final time = DateFormat('HH:mm', 'pt_BR');

  static String formatCurrency(num value) {
    return currency.format(value);
  }

  static String formatDate(DateTime value) {
    return date.format(value);
  }

  static String formatDateTime(DateTime value) {
    return dateTime.format(value);
  }

  static String formatTime(DateTime value) {
    return time.format(value);
  }

  static String formatPercent(num value) {
    return percent.format(value);
  }
}
