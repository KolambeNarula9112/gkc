import 'package:url_launcher/url_launcher.dart';

class CustomUI {
  static getCallOnNumber(String number) async {
    return launch("tel://$number");
  }
}
