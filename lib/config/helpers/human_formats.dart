import 'package:intl/intl.dart';

class HumanFormats {
  static String humanReadbleNumber(double number) {
    //Static es para no tener que crear una instancia para poder llamar a sus metodos
    final formatterNumber = NumberFormat.compactCurrency(
      decimalDigits: 0,
      symbol: "",
    ).format(number);
    return formatterNumber;
  }
}
