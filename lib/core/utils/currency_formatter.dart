import 'package:intl/intl.dart';

class CurrencyFormatter {
  static String formatRupiah(num amount) {
    final format = NumberFormat.currency(
      locale: 'id_ID',
      symbol: 'Rp ',
      decimalDigits: 0,
    );
    return format.format(amount);
  }
}
