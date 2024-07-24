// ignore_for_file: must_be_immutable

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class CustomTextField {
  static textField(
      {required String title,
      required String hint,
      required TextEditingController controller,
      required TextInputType keyBoard}) {
    return Container(
      margin: EdgeInsets.symmetric(vertical: 4),
      child: TextFormField(
        controller: controller,
        keyboardType: keyBoard,
        decoration: InputDecoration(
          labelText: title,
          hintText: hint,
          border: OutlineInputBorder(),
        ),
      ),
    );
  }

  static numericalTextField({
    required String title,
    required String hint,
    required TextEditingController controller,
    required int maxLength,
  }) {
    return Container(
      margin: EdgeInsets.symmetric(vertical: 4),
      child: TextFormField(
        controller: controller,
        keyboardType: TextInputType.number,
        inputFormatters: [],
        onChanged: (v) {
          print(v);
        },
        decoration: InputDecoration(
            labelText: title, hintText: hint, border: OutlineInputBorder()),
      ),
    );
  }

  static textArea({
    required String title,
    required String hint,
    required TextEditingController controller,
    required int maxLine,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: TextFormField(
        controller: controller,
        maxLines: maxLine,
        decoration: InputDecoration(
          labelText: title,
          hintText: hint,
          border: OutlineInputBorder(),
        ),
      ),
    );
  }

  static titleText({required String title}) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 2),
      child: Text(title,
          style: TextStyle(
            fontWeight: FontWeight.w700,
            color: Colors.black.withOpacity(0.7),
          )),
    );
  }

  static btn(
      {required BuildContext context,
      required String title,
      required VoidCallback onClick}) {
    return SizedBox(
        width: MediaQuery.of(context).size.width,
        child: Row(mainAxisAlignment: MainAxisAlignment.center, children: [
          GestureDetector(
            onTap: onClick,
            child: Container(
              height: 48,
              width: MediaQuery.of(context).size.width * 0.5,
              margin: EdgeInsets.symmetric(vertical: 10),
              decoration: BoxDecoration(
                color: Colors.grey,
                borderRadius: BorderRadius.circular(4),
              ),
              child: Center(
                child: Text(
                  title,
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w500,
                    color: Colors.white,
                  ),
                ),
              ),
            ),
          )
        ]));
  }
}

class CustomFormField extends StatelessWidget {
  String? label;
  String? placeholder_name;
  TextEditingController controller;
  List<TextInputFormatter>? inputFormatters;
  TextInputType? keyboardType;
  int? maxLines = 1;
   bool readOnly; // Add this line

  CustomFormField({
    Key? key,
    this.label,
    this.placeholder_name,
    required this.controller,
    this.inputFormatters,
    this.keyboardType,
    this.maxLines,
     this.readOnly = false,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(vertical: 8),
      // decoration: BoxDecoration(
      //   // color: Color(0xffE4E4E4),
      //   borderRadius: BorderRadius.circular(4),
      // ),
      child: TextFormField(
        controller: controller,
        inputFormatters: inputFormatters,
        keyboardType: keyboardType,
        maxLines: maxLines,
         readOnly: readOnly, // Set readOnly here
        decoration: InputDecoration(
            labelText: label,
            contentPadding: EdgeInsets.only(left: 8, bottom: 8, top: 5.0),
            border: OutlineInputBorder(),
            hintText: placeholder_name),
      ),
    );
  }
}
