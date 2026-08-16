import 'package:intl/intl.dart';

class Formatters {
  static final _dateFmt = DateFormat('dd/MM/yyyy');
  static final _currencyFmt = NumberFormat.currency(locale: 'fr_FR', symbol: '', decimalDigits: 0);

  static String date(DateTime date) => _dateFmt.format(date.toLocal());

  static String montant(num montant, {String devise = 'MGA'}) =>
      '${_currencyFmt.format(montant)} $devise';
}
