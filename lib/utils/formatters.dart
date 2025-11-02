
import 'package:intl/intl.dart';

String currency(double value, {String locale = 'en_US', String symbol = '\$'}) {
  final f = NumberFormat.currency(locale: locale, symbol: symbol);
  return f.format(value);
}

String shortDate(String raw) {
  // For the scaffold, we keep dummy values. Convert or parse physical dates in real projects.
  return raw;
}
