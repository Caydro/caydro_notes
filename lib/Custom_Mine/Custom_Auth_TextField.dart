import 'package:flutter/material.dart';
import 'package:notes/Consts/Names.dart';
import 'package:notes/Consts/TextFont.dart';

import '../Consts/Colors.dart';

// ignore: must_be_immutable
class CustomAuthTextField extends StatelessWidget {
  CustomAuthTextField({
    super.key,
    required this.title,
    required this.controller,
    this.padding,
    required this.obtscure,
    this.icon,
    this.isBorder,
  });
  String? title;
  TextEditingController? controller;
  bool? isBorder;
  double? padding;
  Icon? icon;
  bool obtscure;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      autovalidateMode: AutovalidateMode.onUserInteraction,
      keyboardType: TextInputType.multiline,
      validator: (value) {
        if (value!.length <= 4) {
          return "$value is too short, Can't be less that 5 characters";
        }
        return null;
      },
      obscureText: obtscure,
      scrollPadding: const EdgeInsets.all(100),
      textAlignVertical: TextAlignVertical.center,
      textAlign: TextAlign.start,
      textDirection: TextDirection.ltr,
      mouseCursor: MouseCursor.defer,
      cursorHeight: 24,
      cursorWidth: 3,
      showCursor: true,
      cursorColor: !themeHere
          ? CaydroColors().kDarkTitleBack
          : CaydroColors().klightTitleBack,
      decoration: InputDecoration(
          labelText: title,
          icon: icon,
          floatingLabelAlignment: FloatingLabelAlignment.center,
          contentPadding: EdgeInsets.only(bottom: padding!, left: 20),
          floatingLabelBehavior: FloatingLabelBehavior.always,
          labelStyle: CaydroStyleTextFieldLast,
          focusedBorder: UnderlineInputBorder(
            borderSide: BorderSide(
                color: !themeHere
                    ? CaydroColors().kDarkTitleBack
                    : CaydroColors().klightTitleBack),
            borderRadius: BorderRadius.circular(10),
          ),
          enabledBorder: UnderlineInputBorder(
            borderSide: BorderSide(
                color: !themeHere
                    ? CaydroColors().kDarkTitleBack
                    : CaydroColors().klightTitleBack),
            borderRadius: BorderRadius.circular(10),
          )),
    );
  }
}
