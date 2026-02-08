import 'package:intl/intl.dart';

class TomeFormatters {
  static String date(DateTime date) {
    return DateFormat.yMMMd().format(date);
  }

  static String time(DateTime date) {
     return DateFormat.Hm().format(date);
  }
}
