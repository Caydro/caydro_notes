import 'package:flutter/material.dart';
import 'package:notes/Chat/Consts/Colors.dart';
import 'package:notes/Consts/Colors.dart';

class CustomTextField extends StatefulWidget {
  CustomTextField(
      {this.label, this.hintText, this.controller, this.onSubmitted});
  String? label;
  String? hintText;
  TextEditingController? controller;
  Function(String)? onSubmitted;

  @override
  State<CustomTextField> createState() => _CustomTextFieldState();
}

class _CustomTextFieldState extends State<CustomTextField> {
  @override
  Widget build(BuildContext context) {
    return TextField(
      onSubmitted: widget.onSubmitted,
      textInputAction: TextInputAction.done,
      cursorHeight: 25,
      keyboardAppearance: Brightness.dark,
      keyboardType: TextInputType.text,
      cursorColor: Colors.white70,
      cursorWidth: 3,
      maxLines: 2,
      controller: widget.controller,
      decoration: InputDecoration(
        suffix: Icon(
          Icons.model_training,
          color: CaydroColors().kDarkTitleBack,
          size: 24,
        ),
        label: Text(widget.label!),
        hintText: widget.hintText,
        labelStyle: TextStyle(
            color: CaydroColors().kDarkTitleBack,
            fontSize: 18,
            fontFamily: "mainFont",
            fontStyle: FontStyle.italic),
        hintStyle: TextStyle(
            color: CaydroColors().kDarkTitleBack,
            fontSize: 30,
            letterSpacing: 3,
            fontFamily: "mainFont",
            fontStyle: FontStyle.italic),
        contentPadding: EdgeInsets.symmetric(vertical: 13, horizontal: 20),
        enabledBorder: OutlineInputBorder(
          borderSide:
              BorderSide(color: CaydroColors().kDarkTitleBack, width: 2),
          borderRadius: BorderRadius.all(Radius.circular(10)),
        ),
        focusedBorder: UnderlineInputBorder(
          borderSide:
              BorderSide(color: CaydroColors().kDarkTitleBack, width: 2),
          borderRadius: BorderRadius.all(Radius.circular(20)),
        ),
      ),
    );
  }
}
