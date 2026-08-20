import 'package:decimal/decimal.dart';
import 'package:intl/intl.dart';

String formatMoney(Decimal amount, String currencyCode) {
  final formatter = NumberFormat('#,##0.00');
  return '$currencyCode ${formatter.format(amount.toDouble())}';
}