import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:notes/Consts/Colors.dart';
import 'package:notes/Consts/Names.dart';
import 'package:notes/main.dart';

TextStyle chooseFonts = const TextStyle(
  fontSize: 22,
  color: Color(0xff487BE5),
  fontWeight: FontWeight.bold,
);

TextStyle chooseFonts2 = const TextStyle(
  fontSize: 30,
  color: Color(0xffB6D3EF),
  fontWeight: FontWeight.bold,
);
TextStyle titleStyle = const TextStyle(
    fontSize: 20,
    fontFamily: "titleStyle2",
    color: Color.fromARGB(255, 255, 247, 247),
    fontWeight: FontWeight.bold,
    wordSpacing: 10);
TextStyle CaydroTextFieldStyle = TextStyle(
  fontFamily: "normalText",
  fontSize: 40,
  color: !themeHere
      ? CaydroColors().kDarkTitleBack
      : CaydroColors().klightTitleBack,
  fontWeight: FontWeight.w200,
);
TextStyle CaydroTextFieldTitleStyle = TextStyle(
  fontFamily: "normalText",
  fontSize: 20,
  color: !themeHere
      ? CaydroColors().kDarkTitleBack
      : CaydroColors().klightTitleBack,
  fontWeight: FontWeight.w100,
);
TextStyle codeTitle = TextStyle(
    fontFamily: "normalText",
    fontSize: 30,
    color: !themeHere
        ? CaydroColors().kDarkTitleBack
        : CaydroColors().klightTitleBack,
    fontWeight: FontWeight.w500,
    fontStyle: FontStyle.italic);

TextStyle buttonTextStyle = const TextStyle(
    fontFamily: "normalText",
    fontSize: 17,
    color: Colors.white,
    fontWeight: FontWeight.bold,
    fontStyle: FontStyle.italic);
TextStyle customStyle = const TextStyle(
    fontFamily: "normalText",
    fontSize: 25,
    color: Colors.white,
    fontWeight: FontWeight.bold,
    fontStyle: FontStyle.italic);
TextStyle CaydroSnackBarStyle = TextStyle(
  fontFamily: "normalText",
  fontSize: 20,
  color: !themeHere ? Colors.white : CaydroColors().klightTitleBack,
  fontWeight: FontWeight.w100,
);
TextStyle caydroTextField = TextStyle(
  fontFamily: "normalText",
  fontSize: 20,
  color: CaydroColors().klightTitleBack,
  fontWeight: FontWeight.w100,
);
TextStyle CaydroStyleTextFieldLast = TextStyle(
  fontSize: 40,
  fontFamily: "normalText",
  color: CaydroColors().kDarkTitleBack,
  fontWeight: FontWeight.bold,
);
TextStyle Ziadtest = TextStyle(
  fontSize: 16,
  fontFamily: "normalText",
  color: CaydroColors().kDarkTitleBack,
  fontWeight: FontWeight.bold,
);
