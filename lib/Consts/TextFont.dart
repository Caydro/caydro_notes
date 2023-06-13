import 'package:flutter/material.dart';
import 'package:notes/Consts/Colors.dart';
import 'package:notes/Consts/Names.dart';

TextStyle chooseFonts = TextStyle(
    fontSize: 22,
    color: Color(0xff6463ED),
    fontWeight: FontWeight.bold,
    fontStyle: FontStyle.italic);
TextStyle titleStyle = TextStyle(
    fontSize: 30,
    fontFamily: "titleStyle",
    color: Color.fromARGB(255, 255, 247, 247),
    fontWeight: FontWeight.bold,
    fontStyle: FontStyle.italic);
TextStyle CaydroTextFieldStyle = TextStyle(
    fontFamily: "normalText",
    fontSize: 40,
    color: !themeHere
        ? CaydroColors().kDarkTitleBack
        : CaydroColors().klightTitleBack,
    fontWeight: FontWeight.w100,
    fontStyle: FontStyle.italic);
TextStyle CaydroTextFieldTitleStyle = TextStyle(
    fontFamily: "normalText",
    fontSize: 20,
    color: !themeHere
        ? CaydroColors().kDarkTitleBack
        : CaydroColors().klightTitleBack,
    fontWeight: FontWeight.w100,
    fontStyle: FontStyle.italic);
TextStyle codeTitle = TextStyle(
    fontFamily: "normalText",
    fontSize: 30,
    color: !themeHere
        ? CaydroColors().kDarkTitleBack
        : CaydroColors().klightTitleBack,
    fontWeight: FontWeight.w500,
    fontStyle: FontStyle.italic);
TextStyle buttonTextStyle = TextStyle(
    fontFamily: "normalText",
    fontSize: 17,
    color: Colors.white,
    fontWeight: FontWeight.bold,
    fontStyle: FontStyle.italic);
TextStyle customStyle = TextStyle(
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
TextStyle CaydroStyleTextFieldLast = TextStyle(
  fontSize: 40,
  fontFamily: "normalText",
  color: CaydroColors().kDarkTitleBack,
  fontWeight: FontWeight.bold,
);
