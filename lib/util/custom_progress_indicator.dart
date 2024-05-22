import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';

class CustomProgressIndicator {
  static Widget progressIndicator = SpinKitCircle(color: Color(0xffEA232A), size: 50.0);

  static Widget cardProgressIndicator() {
    return Container(
        height: 90,
        width: 90,
        padding: EdgeInsets.all(8.0),
        child: Card(
            elevation: 9,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
            child: Center(child: progressIndicator)));
  }

  static Future progressBar(BuildContext context) {
    return showDialog(
        barrierDismissible: true,
        context: context,
        builder: (BuildContext context) {
          return AlertDialog(
            title: Row(
              children: [
                progressIndicator,
                SizedBox(
                  width: 20,
                ),
                Text("Please wait...")
              ],
            ),
          );
        });
  }
}
