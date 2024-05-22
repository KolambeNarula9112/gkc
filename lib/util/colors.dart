import 'package:flutter/material.dart';

class MyColors {
  static Color colorSecondary = _colorFromHex('#312E2F');
  static Color colorBlack = _colorFromHex('#000000');
  static Color colorGreen = _colorFromHex('#53B44D');
  static Color colorGray = _colorFromHex('#A1A0A2');
  static Color colorPrimary = _colorFromHex('#312E2F');
  static Color colorGrey = _colorFromHex('#CCCCCC');
  static Color colorLightGray = _colorFromHex('#EFEDED');
  static Color colorBackground = _colorFromHex('#F2F1F7');
  static Color colorWhite = _colorFromHex('#FFFFFF');
  static Color colorLightPrimary = _colorFromHex('#EEFBFF');
  static Color mainColor = _colorFromHex('#4E4D4D');
  static int colorBlue = 0xFF000000;

  static Color _colorFromHex(String hexColor) {
    final hexCode = hexColor.replaceAll('#', '');
    return Color(int.parse('FF$hexCode', radix: 16));
  }

  static Color hexToColor(String code) {
    return Color(
        int.parse(code.substring(1, 7), radix: 16) +
            0xFF000000);
  }
}

class MyFonts {
  static String regular = "Poppins-Regular";
  static String bold = "Poppins-Bold";
  static String semiBold = "Poppins-SemiBold";
  static String medium = "Poppins-Medium";
  static String font = "Poppins";
}

const MaterialColor kPrimaryColor = MaterialColor(
  0xFF312E2F,
  <int, Color>{
    50: Color(0xFF312E2F),
    100: Color(0xFF312E2F),
    200: Color(0xFF312E2F),
    300: Color(0xFF312E2F),
    400: Color(0xFF312E2F),
    500: Color(0xFF312E2F),
    600: Color(0xFF312E2F),
    700: Color(0xFF312E2F),
    800: Color(0xFF312E2F),
    900: Color(0xFF312E2F),
  },
);
const MaterialColor kSecondaryColor = MaterialColor(
  0xFFFF8A01,
  <int, Color>{
    50: Color(0xFFFF8A01),
    100: Color(0xFFFF8A01),
    200: Color(0xFFFF8A01),
    300: Color(0xFFFF8A01),
    400: Color(0xFFFF8A01),
    500: Color(0xFFFF8A01),
    600: Color(0xFFFF8A01),
    700: Color(0xFFFF8A01),
    800: Color(0xFFFF8A01),
    900: Color(0xFFFF8A01),
  },
);
