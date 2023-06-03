import 'package:flutter/material.dart';
import 'package:notes/Consts/Colors.dart';
import 'package:notes/Consts/Names.dart';
import 'package:notes/Consts/TextFont.dart';
import 'package:awesome_dialog/awesome_dialog.dart';

class CaydroTextField extends StatelessWidget {
  CaydroTextField(
      {super.key,
      required this.title,
      required this.padding,
      required this.controller,
      this.icon});
  String? title;
  double? padding;
  Icon? icon;
  TextEditingController controller;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      keyboardType: TextInputType.multiline,
      validator: (value) {
        if (value!.length <= 4) {
          return "$value is too short, Can't be less that 5 characters";
        }
      },
      scrollPadding: EdgeInsets.all(100),
      textAlignVertical: TextAlignVertical.center,
      textAlign: TextAlign.start,
      textDirection: TextDirection.ltr,
      cursorHeight: 30,
      cursorWidth: 8,
      maxLines: 5,
      cursorColor: !themeHere
          ? CaydroColors().kDarkTitleBack
          : CaydroColors().klightTitleBack,
      decoration: InputDecoration(
          icon: icon,
          floatingLabelAlignment: FloatingLabelAlignment.center,
          contentPadding: EdgeInsets.only(bottom: padding!, left: 20),
          floatingLabelBehavior: FloatingLabelBehavior.always,
          label: Text(
            title!,
            textAlign: TextAlign.center,
          ),
          labelStyle: CaydroTextFieldStyle,
          focusedBorder: OutlineInputBorder(
            borderSide: BorderSide(
                color: !themeHere
                    ? CaydroColors().kDarkTitleBack
                    : CaydroColors().klightTitleBack),
            borderRadius: BorderRadius.circular(10),
          ),
          enabledBorder: OutlineInputBorder(
            borderSide: BorderSide(
                color: !themeHere
                    ? CaydroColors().kDarkTitleBack
                    : CaydroColors().klightTitleBack),
            borderRadius: BorderRadius.circular(10),
          )),
    );
  }
}
